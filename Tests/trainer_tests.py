# The training plan beside the class trainer, and the dungeon hint when the
# grind to your next level would take over an hour - in the fake WoW (wowmock.lua).
# Run: python Tests/trainer_tests.py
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

# what the trainer told us: Heroic Strike and Rend have ranks; Charge one
setup = L.eval("""function(ns)
    local function S(name, level, cost) return { name = name, level = level, cost = cost } end
    local skills = {
        S("Heroic Strike", 1, 0), S("Rend", 4, 100), S("Charge", 4, 100), S("Thunder Clap", 6, 200),
        S("Heroic Strike", 8, 300), S("Rend", 10, 400),
        S("Heroic Strike", 20, 2000), S("Rend", 20, 2000), S("Retaliation", 20, 2000),
        S("Thunder Clap", 22, 3000), S("Heroic Strike", 24, 4000), S("Execute", 24, 4000),
    }
    ns.db.trainer.WARRIOR = { skills = skills, complete = true }
    ns.cdb.trainerVisit = { level = 20, available = { skills[7], skills[8], skills[9] } }
    ns.cdb.trainerChoice = {}
    BAR = { [1] = 1, [2] = 3, [3] = 4 } -- Heroic Strike, Charge, Thunder Clap: no Rend
end""")
setup(ns)

def names(t):
    return [t[i]["name"] for i in range(1, len(t) + 1)]

plan = ns.TrainerPlan(20, 100000)
check("buy now: Heroic Strike's new rank (on your bars) and Retaliation (a new spell)",
      names(plan.buy) == ["Heroic Strike", "Retaliation"], names(plan.buy))
check("can wait: Rend's new rank, which isn't on your bars",
      [plan.wait[i].skill.name for i in range(1, len(plan.wait) + 1)] == ["Rend"])
check("this visit costs 40s", plan.cost == 4000 and plan.costKnown, plan.cost)
check("not short", plan.short == 0)
v = plan.visits
check("next visits: 22 and 24", [v[i].level for i in range(1, len(v) + 1)] == [22, 24])
check("level 24: Heroic Strike and Execute, 80s", v[2].cost == 8000 and len(v[2].skills) == 2, v[2].cost)
check("gold covers it all: nothing to save", plan.saveFor is None)

# click Rend: buy it after all; click Retaliation: leave it
ns.cdb.trainerChoice["Rend||20"] = "buy"
ns.cdb.trainerChoice["Retaliation||20"] = "skip"
plan = ns.TrainerPlan(20, 100000)
check("your choices win: Rend to buy, Retaliation to wait",
      names(plan.buy) == ["Heroic Strike", "Rend"] and plan.wait[1].skill.name == "Retaliation", names(plan.buy))
ns.cdb.trainerChoice = L.table()

# short of gold now, and for the next visit
plan = ns.TrainerPlan(20, 3000)
check("3s short for this visit", plan.short == 1000, plan.short)
check("save for level 22 (30s on top of nothing left)", plan.saveFor and plan.saveFor.level == 22
      and plan.saveFor.amount == 3000, plan.saveFor and (plan.saveFor.level, plan.saveFor.amount))
plan = ns.TrainerPlan(20, 8000)
check("after this visit 40s is left: level 22 is covered, save 70s for 24",
      plan.saveFor and plan.saveFor.level == 24 and plan.saveFor.amount == 7000,
      plan.saveFor and (plan.saveFor.level, plan.saveFor.amount))

# bars that can't be read: nothing is judged by them
L.execute("BAR = {}")
plan = ns.TrainerPlan(20, 100000)
check("no bars read: every new rank is to buy", len(plan.buy) == 3 and len(plan.wait) == 0, names(plan.buy))
L.execute("BAR = { [1] = 1, [2] = 3, [3] = 4 }")

# a macro on the bars counts its spell
L.execute("""BAR[4] = nil
GetActionInfo = function(slot)
    if slot == 4 then return "macro", 7 end
    if BAR[slot] then return "spell", BAR[slot] end
end
GetMacroSpell = function(i) if i == 7 then return 2 end end""")
plan = ns.TrainerPlan(20, 100000)
check("Rend in a macro on your bars: buy its new rank", "Rend" in names(plan.buy), names(plan.buy))
L.execute("GetActionInfo = function(slot) if BAR[slot] then return 'spell', BAR[slot] end end")

# the lines and the window
lines = ns.TrainerPlanLines(ns.TrainerPlan(20, 8000))
text = [str(lines[i].left) for i in range(1, len(lines) + 1)]
for t in text:
    print("   ", t)
check("lines: title, buy now, can wait, next visits", any("Training plan" in t for t in text)
      and any("Buy now" in t for t in text) and any("Can wait" in t for t in text) and any("Next visits" in t for t in text))
check("lines: the save warning", any("Save" in t and "level 24" in t for t in text), text)
clickable = [lines[i] for i in range(1, len(lines) + 1) if lines[i].key]
check("each skill row can be clicked", len(clickable) == 3, len(clickable))

ns.ShowTrainerPlan()
frame = G.HearthboundTrainerPlan
check("the plan window opens", frame is not None and frame.IsShown(frame))
rows = list(L.eval("""function(frame)
    local t = {}
    for _, f in ipairs(MOCK.frames) do
        if f._parent == frame and f._kind == "Button" and f._shown then t[#t + 1] = f end
    end
    return t
end""")(frame).values())
check("one row per line", len(rows) == len(list(ns.TrainerPlanLines(ns.TrainerPlan()).values())), len(rows))
waiting = [r for r in rows if r.waiting]
waiting[0]._scripts.OnClick(waiting[0])
check("clicking a waiting skill moves it to buy", ns.cdb.trainerChoice["Rend||20"] == "buy")
fire("TRAINER_CLOSED")
check("closing the trainer closes the plan", not frame.IsShown(frame))
ns.db.trainerPlan = False
ns.ShowTrainerPlan()
check("switched off: it stays closed", not frame.IsShown(frame))
ns.db.trainerPlan = True

# --- a long grind: a dungeon instead -------------------------------------------
L.globals().HB = ns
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
