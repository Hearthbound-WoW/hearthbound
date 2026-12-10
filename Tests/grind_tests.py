# Grind spots: the dungeon hint when the grind to your next level would take over
# an hour - in the fake WoW (wowmock.lua).
# Run: python Tests/grind_tests.py
import os
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


L = LuaRuntime(unpack_returned_tuples=True)
L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
L.execute("""
UnitLevel = function() return 20 end
BAR = {}  -- slot -> spell ID on the action bars
SPELLS = { [1] = "Heroic Strike", [2] = "Rend", [3] = "Charge", [4] = "Thunder Clap" }
GetActionInfo = function(slot) if BAR[slot] then return "spell", BAR[slot] end end
C_Spell = { GetSpellName = function(id) return SPELLS[id] end, GetSpellTexture = function() return 1 end }
IsPlayerSpell = function() return false end
""")
G = L.globals()
ns = L.table()
load = L.eval("""function(src, name, ns)
    local fn, err = load(src, "@" .. name)
    if not fn then return false, err end
    local ok, e = pcall(fn, "Hearthbound", ns)
    return ok, e
end""")
for f in [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]:
    ok, err = load(open(os.path.join(ADDON, f), encoding="utf-8").read(), f, ns)
    if not ok:
        print("load", f, err)
fire = L.eval("""function(event, ...)
    local args = { ... }
    for _, f in ipairs(MOCK.frames) do
        local fn = rawget(f, "_scripts") and f._scripts.OnEvent
        local ev = rawget(f, "_events")
        if type(ev) ~= "table" then ev = nil end
        if fn and (not ev or ev[event]) then pcall(fn, f, event, table.unpack(args)) end
    end
end""")
fire("ADDON_LOADED", "Hearthbound")
fire("PLAYER_LOGIN")

L.globals().HB = ns
# --- a long grind: a dungeon instead -------------------------------------------
L.execute("""
local ns = HB
ns.DungeonSuggestions = function() return {
    { dungeon = { key = "a", name = "Dungeon A", min = 18, max = 24, zone = "Somewhere" } },
    { dungeon = { key = "b", name = "Dungeon B", min = 19, max = 25, zone = "Elsewhere" } },
} end
QUESTS = {
    a = { { title = "A1", id = 1, level = 20 }, { title = "A2", id = 2, level = 21 } },
    b = { { title = "B1", id = 3, level = 21, reward = "A sword" }, { title = "B2", id = 4, level = 22 },
          { title = "B3", id = 5, level = 10 } },
}
ns.DungeonQuestList = function(key) return QUESTS[key], false end
ns.QuestieXP = function(id) return ({ 1000, 1000, 1500, 1500, 9000 })[id] end
DONE = {}
ns.QuestDone = function(id) return DONE[id] end
""")
pick = ns.DungeonInsteadOfGrind(20)
check("the dungeon whose quests give most: B (3000 xp; its level 10 quest is too low)",
      pick and pick.dungeon.key == "b" and pick.xp == 3000 and len(pick.quests) == 2, pick and (pick.dungeon.key, pick.xp))
L.execute("DONE[3] = true")
pick = ns.DungeonInsteadOfGrind(20)
check("a quest you've done doesn't count: now A", pick and pick.dungeon.key == "a", pick and pick.dungeon.key)
L.execute("DONE = { [1] = true, [2] = true, [3] = true, [4] = true }")
check("every quest done: nothing to suggest", ns.DungeonInsteadOfGrind(20) is None)
L.execute("DONE = {}")

# the grind spots section: one mob that gives 100 xp
L.execute("""
local ns = HB
C_Map = { GetBestMapForUnit = function() return 1 end, GetMapInfo = function() return { mapType = 3, name = "Zone" } end }
Enum = { UIMapType = { Zone = 3 } }
ns.AreaForMap = function() return 10 end
ns.QuestieMobsInArea = function() return { { id = 1, min = 20, max = 20, count = 30 } } end
ns.QuestieGet = function() return "Boar" end
ns.PlayerWorldPos = function() return nil end
ns.db.collapsedSections["grind spots"] = false
ns.ShowDungeon = function(key) SHOWN = key end
TOLEVEL = 100000
UnitXPMax = function() return TOLEVEL + 100 end
""")
section = L.eval("""function(ns)
    local out = {}
    local add = setmetatable({
        header = function(t) out[#out + 1] = { text = "H:" .. t } end,
        note = function(t, _, click, tip) out[#out + 1] = { text = t, click = click, tip = tip } end,
    }, { __index = function() return function() end end })
    for _, s in ipairs(ns.sections) do if s.order == 26 then s.build(add, 20) end end
    return out
end""")
out = section(ns)
texts = [str(out[i].text) for i in range(1, len(out) + 1)]
for t in texts:
    print("   ", t)
hint = [out[i] for i in range(1, len(out) + 1) if "Quicker" in str(out[i].text)]
check("a 690-kill grind suggests the dungeon", len(hint) == 1 and "Dungeon B" in hint[0].text, texts)
check("...with its quests and rewards in the tooltip", hint and "B1" in hint[0].tip and "A sword" in hint[0].tip,
      hint and hint[0].tip)
if hint:
    hint[0].click()
check("...and a click opens it in the journal", G.SHOWN == "b")
L.execute("TOLEVEL = 2000")
L.execute("HB.QuestieMobsInArea = function() return { { id = 2, min = 20, max = 20, count = 30 } } end")
out = section(ns)
check("a short grind (about 14 kills): no hint", not any("Quicker" in str(out[i].text) for i in range(1, len(out) + 1)))
L.execute("TOLEVEL = 100000; HB.QuestieMobsInArea = function() return { { id = 3, min = 20, max = 20, count = 30 } } end")
ns.db.showDungeons = False
out = section(ns)
check("dungeon suggestions switched off: no hint", not any("Quicker" in str(out[i].text) for i in range(1, len(out) + 1)))
ns.db.showDungeons = True

errors = list(L.eval("MOCK.errors").values())
check("no errors in the fake game", not errors, errors)

print()
print("FAILED: %d" % len(fails) if fails else "ALL PASS")
sys.exit(1 if fails else 0)
