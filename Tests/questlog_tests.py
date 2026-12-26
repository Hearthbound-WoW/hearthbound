# The Completed section in the game's quest log (QuestLogReady.lua), in the fake WoW
# (wowmock.lua) with the whole addon loaded and a stand-in for the game's quest list:
# it lays out what's in it by layoutIndex, as the game's does.
#  1. after the game's own rows: "Completed" and the quests in your log ready to hand
#     in, with who takes them, under the continent they're handed in on (yours first,
#     each in the log's order); not the ones still to do
#  2. hover, click and right-click a quest
#  3. folded and unfolded, remembered
#  4. the log's search box narrows it
#  5. nothing ready, off in the settings, a fight
#  6. a quest finished joins it
# Run: python Tests/questlog_tests.py
import os
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
fails = []
FILES = [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


# the game's quest list (three rows of its own, then Layout() of everything with a
# layoutIndex) and its quest log: Durotar with two done and one not, Mulgore with one done
GAME = """
QuestScrollFrame = CreateFrame("ScrollFrame", "QuestScrollFrame", UIParent)
QuestScrollFrame.Contents = CreateFrame("Frame", nil, QuestScrollFrame)
QuestScrollFrame.SearchBox = CreateFrame("EditBox", nil, QuestScrollFrame)
GAME_ROWS = {}
for i = 1, 3 do
    local f = CreateFrame("Button", nil, QuestScrollFrame.Contents)
    f.game = "row " .. i
    GAME_ROWS[i] = f
end
LAID = {}
function QuestScrollFrame.Contents:Layout()
    local out = {}
    for _, c in ipairs(self._children) do
        if c.layoutIndex and c:IsShown() then out[#out + 1] = c end
    end
    table.sort(out, function(a, b) return a.layoutIndex < b.layoutIndex end)
    LAID = out
end
function QuestLogQuests_Update()
    for i, f in ipairs(GAME_ROWS) do f.layoutIndex = i end
    QuestScrollFrame.Contents:Layout()
end
OPENED = nil
function QuestMapFrame_ShowQuestDetails(id) OPENED = id end
COMBAT = false
InCombatLockdown = function() return COMBAT end

LOG = {
    { isHeader = true, title = "Durotar" },
    { questID = 788, title = "Cutting Teeth", level = 2 },
    { questID = 790, title = "Sarkoth", level = 4 },
    { questID = 791, title = "Back to the Den", level = 4 },
    { isHeader = true, title = "Tirisfal Glades" },
    { questID = 363, title = "Rude Awakening", level = 1 },
    { isHeader = true, title = "Mulgore" },
    { questID = 747, title = "The Hunt Begins", level = 2 },
}
DONE = { [788] = true, [790] = true, [747] = true, [363] = true }
-- the game's maps: zones on their continents (you're in Durotar)
MAPS = {
    [1411] = { name = "Durotar", mapType = 3, parentMapID = 1414 },
    [1412] = { name = "Mulgore", mapType = 3, parentMapID = 1414 },
    [1413] = { name = "The Barrens", mapType = 3, parentMapID = 1414 },
    [1420] = { name = "Tirisfal Glades", mapType = 3, parentMapID = 1415 },
    [1414] = { name = "Kalimdor", mapType = 2, parentMapID = 947 },
    [1415] = { name = "Eastern Kingdoms", mapType = 2, parentMapID = 947 },
    [947] = { name = "Azeroth", mapType = 1, parentMapID = 946 },
}
C_Map.GetMapInfo = function(id) return MAPS[id] end
C_Map.GetBestMapForUnit = function() return HERE or 1411 end
C_QuestLog.GetNumQuestLogEntries = function() return #LOG end
C_QuestLog.GetInfo = function(i) return LOG[i] end
C_QuestLog.ReadyForTurnIn = function(id) return DONE[id] == true end
C_QuestLog.IsComplete = function(id) return DONE[id] == true end
C_QuestLog.GetQuestObjectives = function() return { {} } end
"""


def login():
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
    L.execute(GAME)
    G = L.globals()
    ns = L.table()
    load = L.eval("""function(src, name, ns)
        local fn, err = load(src, "@" .. name)
        if not fn then return false, err end
        local ok, e = pcall(fn, "Hearthbound", ns)
        return ok, e
    end""")
    for f in FILES:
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
    fire("PLAYER_ENTERING_WORLD", True, False)
    L.execute("MOCK.RunTimers()")
    return L, G, ns, fire


def update(L):
    """the game rebuilds its list (the log opened, a quest changed)"""
    L.execute("QuestLogQuests_Update()")


def text_of(f):
    if f.text is not None:
        return str(f.text._text)
    t = str(f.ButtonText._text)
    return t[2:] if t[:2] in ("+ ", "- ") else t  # (the stand-in has no templates: "+ "/"- " shows it folded)


def text_any(f):
    return str(f.label._text) if f.label is not None else text_of(f)


def laid(L):
    return [("game", f.game) if f.game else ("row" if f.q is not None else "label" if f.label is not None else "header", text_any(f))
            for f in L.globals().LAID.values()]


def ours(L):
    return [t for k, t in laid(L) if k != "game"]


def row(L, starts):
    return next((f for f in L.globals().LAID.values() if not f.game and f.q is not None and text_of(f).startswith(starts)), None)


def header(L):
    return next((f for f in L.globals().LAID.values() if not f.game and f.q is None and f.label is None), None)


def plain(t):
    """a row's text without its colour codes"""
    import re
    return re.sub(r"\|c\w{8}|\|r", "", t)


# 1. the section
L, G, ns, fire = login()
update(L)
rows = laid(L)
check("the game's own rows come first", rows[:3] == [("game", "row 1"), ("game", "row 2"), ("game", "row 3")], rows)
names = [plain(t) for t in ours(L)]
check("then Completed: the quests ready to hand in by continent, yours first, each in the log's order; not the one still to do",
      [n.split("  ")[0] for n in names] == ["Completed (4)", "Kalimdor", "[2] Cutting Teeth", "[4] Sarkoth", "[2] The Hunt Begins",
                                            "Eastern Kingdoms", "[1] Rude Awakening"], names)
check("...each with who takes it", names[2].endswith("Gornek") and names[6].endswith("Sarvis"), names)
L.execute("HERE = 1420")
update(L)
check("on the Eastern Kingdoms, theirs come first", [plain(t) for t in ours(L)][1:2] == ["Eastern Kingdoms"], ours(L))
L.execute("HERE = nil")
update(L)

# 2. hover, click, right-click
r = row(L, "[4] Sarkoth")
r._scripts.OnEnter(r)
check("hovering one shows it, ready to hand in", G.GameTooltip._text == "Sarkoth", G.GameTooltip._text)
r._scripts.OnClick(r, "LeftButton")
check("clicking one opens it in the quest log", G.OPENED == 790, G.OPENED)
marked = []
ns.SetWaypoint = lambda m, x, y, title: marked.append((m, title))
r._scripts.OnClick(r, "RightButton")
check("right-clicking marks where it's handed in", len(marked) == 1 and marked[0][1].endswith("(hand in)"), marked)

# 3. folded
h = header(L)
h._scripts.OnClick(h, "LeftButton")
check("the header folds it", ours(L) == ["Completed (4)"], ours(L))
update(L)
check("...and it stays folded", ours(L) == ["Completed (4)"], ours(L))
h._scripts.OnClick(h, "LeftButton")
check("clicked again, it opens", len(ours(L)) == 7, ours(L))

# 4. search
G.QuestScrollFrame.SearchBox._text = "sark"
update(L)
check("the log's search narrows it", [plain(t).split("  ")[0] for t in ours(L)] == ["Completed (1)", "Kalimdor", "[4] Sarkoth"], ours(L))
G.QuestScrollFrame.SearchBox._text = "zzz"
update(L)
check("nothing found: no section", ours(L) == [], ours(L))
G.QuestScrollFrame.SearchBox._text = ""

# 5. nothing ready, off, a fight
L.execute("DONE = {}")
update(L)
check("nothing ready to hand in: no section", ours(L) == [] and len(laid(L)) == 3, laid(L))
L.execute("DONE = { [788] = true, [790] = true, [747] = true, [363] = true }")
ns.db.questLogDone = False
ns.RefreshAll()
L.execute("MOCK.RunTimers()")
check("turned off in the settings: gone", ours(L) == [], ours(L))
ns.db.questLogDone = True
ns.RefreshAll()
L.execute("MOCK.RunTimers()")
check("turned on again: back", len(ours(L)) == 7, ours(L))
fire("PLAYER_REGEN_DISABLED")
check("a fight starts: out of the list", ours(L) == [], ours(L))
L.execute("COMBAT = true")
update(L)
check("...and stays out while it lasts", ours(L) == [], laid(L))
L.execute("COMBAT = false")
fire("PLAYER_REGEN_ENABLED")
L.execute("MOCK.RunTimers()")
check("the fight over: back", len(ours(L)) == 7, ours(L))

# 6. a quest finished
L.execute("DONE[791] = true")
update(L)
check("a quest finished joins it, in its place in the log",
      [plain(t).split("  ")[0] for t in ours(L)][2:5] == ["[2] Cutting Teeth", "[4] Sarkoth", "[4] Back to the Den"], ours(L))
L.execute("DONE = { [999] = true }; LOG[#LOG + 1] = { questID = 999, title = 'Somewhere Unknown', level = 9 }")
update(L)
check("handed in somewhere Hearthbound doesn't know: under Elsewhere", [plain(t).split("  ")[0] for t in ours(L)] == ["Completed (1)", "Elsewhere", "[9] Somewhere Unknown"], ours(L))

errors = [str(e) for e in G.MOCK.errors.values()]
check("no Lua errors", not errors, errors[:3])

print("ALL PASS" if not fails else "FAILED: %d" % len(fails))
sys.exit(1 if fails else 0)
