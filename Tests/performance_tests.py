# Things that keep a long session light, in the fake WoW (wowmock.lua): a quest scan
# that can't run or hits a bad quest doesn't pile up work for the rest of the session,
# and what the panel now reuses each second behaves like new.
# Run: python Tests/performance_tests.py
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


def addon(setup="", real_db=False):
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
    L.execute(setup)
    ns = L.table()
    fake_db = setup and not real_db
    if fake_db:
        # a stand-in quest database instead of the real one
        ns.QuestDB = L.globals().LibQuestieDB
    load = L.eval("""function(src, name, ns)
        local fn, err = load(src, "@" .. name)
        if not fn then return false, err end
        local ok, e = pcall(fn, "Hearthbound", ns)
        return ok, e
    end""")
    for f in [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]:
        if fake_db and f in ("QuestDBData.lua", "QuestDB.lua"):
            continue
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
    ns.db.xp = True  # the levelling panel is off by default: measured with it on
    ns.RefreshAll()
    return L, ns


QUESTIE = """
debugprofilestop = function() return os.clock() * 1000 end
FAKE = { allIdsCalls = 0, broken = true, names = { [1] = "First Quest", [2] = "Second Quest", [3] = "Third Quest" } }
local function Type(data)
    return { Get = function(id, field) local r = data[id] return r and r[field] end }
end
LibQuestieDB = {
    RequireContract = function() return true end,
    Quest = {
        Get = function(id, field)
            if field == "name" then return FAKE.names[id] end
            if field == "startedBy" then return { { 100 } } end
        end,
        GetAllIds = function()
            FAKE.allIdsCalls = FAKE.allIdsCalls + 1
            if FAKE.broken then error("no quests yet") end
            return { 1, 2, 3 }
        end,
    },
    Npc = Type({ [100] = { name = "Giver", spawns = { [14] = { { 50, 50 } } } } }),
    Object = Type({}), Item = Type({}),
}
-- how many are waiting on the scan (a local of QuestieLink.lua)
function FAKE.Waiters(ns)
    local function Up(fn, want)
        local i = 1
        while true do
            local name, v = debug.getupvalue(fn, i)
            if not name then return nil end
            if name == want then return v end
            i = i + 1
        end
    end
    return #Up(Up(ns.QuestieQuestGivers, "ScanQuests"), "scanWaiters")
end
"""

# 1. a scan that can't start: no pile of work, and not asked for every time
L, ns = addon(QUESTIE)
fake = L.globals().FAKE
L.eval("""function(ns)
    for i = 1, 5000 do ns.QuestieQuestGivers(function() end) end
end""")(ns)
check("5000 requests for a scan that can't run: the waiting list stays small", fake.Waiters(ns) <= 32, fake.Waiters(ns))
check("...and the scan is only tried once in that moment", fake.allIdsCalls == 1, fake.allIdsCalls)

# 2. it comes right later: the scan runs, and everyone waiting hears, once each
L, ns = addon(QUESTIE)
fake = L.globals().FAKE
heard = L.eval("""function(ns)
    FAKE.heard = 0
    FAKE.once = function() FAKE.heard = FAKE.heard + 1 end
    for i = 1, 100 do ns.QuestieQuestGivers(FAKE.once) end
    FAKE.broken = false
    for round = 1, 8 do
        MOCK.time = MOCK.time + 11
        ns.QuestieQuestGivers(FAKE.once)
        MOCK.RunTimers()
    end
    return FAKE.heard
end""")(ns)
check("once the database works, the scan finishes", fake.Waiters(ns) == 0, fake.Waiters(ns))
check("the same callback asked 100 times runs once, not 100 times (plus any after the scan)", 1 <= heard <= 9, heard)

# 3. one bad quest doesn't stop the scan for the rest of the session
L, ns = addon(QUESTIE)
fake = L.globals().FAKE
L.eval("""function(ns)
    FAKE.broken = false
    FAKE.names[2] = 12345 -- not a title: errors inside the scan
    for round = 1, 8 do
        MOCK.time = MOCK.time + 11
        ns.QuestieQuestGivers(function() end)
        MOCK.RunTimers()
    end
end""")(ns)
check("a quest that breaks the scan: it still finishes", ns.QuestieQuestGivers() is not None, "still scanning")
check("...nothing left waiting", fake.Waiters(ns) == 0, fake.Waiters(ns))
check("...and the bad quest is counted", ns.questieScanStats.failed == 1 if ns.questieScanStats else False)

# 4. the panel's one writer: each heading still folds its own section
L, ns = addon()
L.globals().MOCK.RunTimers()
ns.db.compactPanel = False
toggles = L.eval("""function(ns)
    ns.UpdatePanel()
    local seen, out = {}, {}
    for _, f in ipairs(MOCK.frames) do
        local fn = rawget(f, "onClick")
        if type(fn) == "function" and not seen[fn] then
            seen[fn] = true
            local before = {}
            for k in pairs(ns.db.collapsedSections) do before[k] = true end
            pcall(fn, "LeftButton")
            for k, v in pairs(ns.db.collapsedSections) do
                if v and not before[k] then
                    out[#out + 1] = { fn = fn, key = k }
                    ns.db.collapsedSections[k] = nil
                end
            end
        end
    end
    ns.UpdatePanel()
    return out
end""")(ns)
heads = [toggles[i] for i in range(1, len(toggles) + 1)]
check("the panel has headings to fold", len(heads) >= 3, len(heads))
keys = [h.key for h in heads]
check("each heading folds a section of its own", len(set(keys)) == len(keys), keys)
ok = True
for h in heads:
    h.fn("LeftButton")
    ok = ok and ns.db.collapsedSections[h.key] is True
    h.fn("LeftButton")
    ok = ok and ns.db.collapsedSections[h.key] is None
check("after later redraws, each still folds and unfolds its own section", ok)

# 5. the line tables are reused: nothing carries over from a line's last use
view = L.eval("""function(ns)
    local v = ns.CreateLineView(UIParent, 0, 200)
    v.add.note("clickable", nil, function() end, "a tooltip")
    v.add.header("Heading", { collapsed = true, onClick = function() end, icon = "x" })
    local first = v.lines[1]
    v:Begin()
    v.add.row("left", "right")
    v.add.note("plain")
    return v, v.lines[1] == first
end""")(ns)
v, same = view
check("a reused line takes the new kind", v.lines[1].kind == "row" and v.lines[1].left == "left")
check("...and the old one's text, click and tooltip are gone", v.lines[1].text is None and v.lines[1].onClick is None and v.lines[1].tooltip is None)
check("the next one's old click and icon are gone too", v.lines[2].onClick is None and v.lines[2].icon is None and v.lines[2].collapsed is None)
check("the table really is reused", same)
check("lines from before the redraw don't linger", v.lines[3] is None)

# 6. a long session's garbage: what the game asks for again and again is kept,
# not made anew each time. A full quest log in Durotar, walking about.
LOG = r"""
do -- one stub per unknown game global, as the game's own would be (not new on every read)
    local mt = getmetatable(_G)
    local made, orig = {}, mt.__index
    mt.__index = function(t, k)
        local v = made[k]
        if v == nil then v = orig(t, k) made[k] = v end
        return v
    end
end
MOCK.qlog, MOCK.asked = {}, { objectives = 0 }
for i, id in ipairs({ 4641, 788, 789, 790, 792, 794, 805, 2383, 3087, 1485, 784, 791, 830, 818, 837, 806, 815, 825, 826, 831 }) do
    MOCK.qlog[i] = { title = "Quest " .. id, questID = id, level = 5, isHeader = false, isComplete = (i % 4 == 0) and 1 or nil }
end
C_QuestLog.GetNumQuestLogEntries = function() return #MOCK.qlog end
C_QuestLog.GetInfo = function(i) return MOCK.qlog[i] end
C_QuestLog.IsOnQuest = function(q) for _, e in ipairs(MOCK.qlog) do if e.questID == q then return true end end return false end
C_QuestLog.GetQuestObjectives = function(q)
    if q == 788 then MOCK.asked.objectives = MOCK.asked.objectives + 1 end
    return { { text = "Thing slain: 2/8", type = "monster", finished = false, numFulfilled = 2, numRequired = 8 } }
end
function GetNumQuestLogEntries() return #MOCK.qlog, #MOCK.qlog end
function GetQuestLogTitle(i) local e = MOCK.qlog[i] if e then return e.title, e.level, nil, false, nil, e.isComplete, nil, e.questID end end
MOCK.px, MOCK.py = 0.52, 0.68
C_Map.GetPlayerMapPosition = function() return { x = MOCK.px, y = MOCK.py, GetXY = function(s) return s.x, s.y end } end
"""
L, ns = addon(LOG, real_db=True)
G = L.globals()
L.execute(r"""
function FIRE(event, ...)
    for _, f in ipairs(MOCK.frames) do
        local fn = rawget(f, "_scripts") and f._scripts.OnEvent
        local ev = rawget(f, "_events")
        if type(ev) ~= "table" then ev = nil end
        if fn and (not ev or ev[event]) then pcall(fn, f, event, ...) end
    end
end
function SETTLE() for _ = 1, 4000 do if #MOCK.timers == 0 then return end MOCK.time = MOCK.time + 0.05 MOCK.RunTimers() end end
function GARBAGE(fn, n)
    collectgarbage() collectgarbage() collectgarbage("stop")
    local a = collectgarbage("count")
    for i = 1, n do fn(i) end
    local b = collectgarbage("count")
    collectgarbage("restart")
    return (b - a) / n
end
""")
L.execute('FIRE("QUEST_LOG_UPDATE") SETTLE()')
asked = L.eval("""function(ns)
    MOCK.time = MOCK.time + 11 -- nothing kept from before
    MOCK.asked.objectives = 0
    local first = ns.LogObjectives(788)
    local same = true
    for i = 1, 50 do same = same and ns.LogObjectives(788) == first end
    local once = MOCK.asked.objectives
    FIRE("QUEST_LOG_UPDATE")
    local fresh = ns.LogObjectives(788) ~= first
    local afterEvent = MOCK.asked.objectives
    local kept = ns.LogObjectives(788)
    MOCK.time = MOCK.time + 0.01 -- the next frame
    local stale = ns.LogObjectives(788) ~= kept
    return once, same, fresh, afterEvent, stale, MOCK.asked.objectives
end""")(ns)
check("a quest's objectives asked for 51 times: the game is asked once", asked[0] == 1, asked)
check("...and the same table comes back each time", asked[1])
check("a quest log update: asked again", asked[2] and asked[3] == 2, asked)
check("...and the next frame, asked again even without one: never out of date", asked[4] and asked[5] == 3, asked)

reads = L.eval("""function(ns)
    local db, n = ns.QuestDB.Quest, 0
    local get = db.Get
    db.Get = function(...) n = n + 1 return get(...) end
    ns.QuestieFitsYou(788)
    local first = n
    for i = 1, 20 do ns.QuestieFitsYou(788) end
    db.Get = get
    return first, n
end""")(ns)
check("for your race and class: worked out once a quest, then kept", reads[0] >= 1 and reads[1] == reads[0], reads)
why = L.eval("""function(ns)
    local hard
    for _, id in ipairs(ns.QuestDB.Quest.GetAllIds()) do
        local need = ns.QuestDB.Quest.Get(id, "requiredLevel")
        if need and need > UnitLevel("player") + 5 then hard = id break end
    end
    return ns.QuestieWhyNot(hard), select(2, ns.QuestieIsDoable(hard))
end""")(ns)
check("a quest above your level: the reason is still given when asked", isinstance(why[0], str) and "level" in why[0], why)
check("...and not written out when it isn't", why[1] is None, why)

L.globals().NS_DB = ns.QuestDB.Quest
row_garbage = L.eval("""function()
    local db = NS_DB
    local ids, others = {}, {}
    for _, id in ipairs(db.GetAllIds()) do
        if #ids < 150 then ids[#ids + 1] = id elseif #others < 500 then others[#others + 1] = id end
    end
    collectgarbage("stop")
    for _, id in ipairs(ids) do db.Get(id, "requiredLevel") end
    for _, id in ipairs(others) do db.Get(id, "requiredLevel") end -- (past the rows kept)
    for _, id in ipairs(ids) do db.Get(id, "requiredLevel") end -- still used: kept again
    collectgarbage("restart")
    collectgarbage() collectgarbage() collectgarbage("stop")
    local a = collectgarbage("count")
    for _, id in ipairs(ids) do db.Get(id, "requiredLevel") end
    local b = collectgarbage("count")
    collectgarbage("restart")
    return b - a
end""")()
check("150 quests read (and still read after 500 others), a clean-up, then read again: not taken apart again", row_garbage < 2, "%.1f KB" % row_garbage)

# the start-up work first (the name index, built a slice a frame), as in game
L.execute("for _ = 1, 400 do MOCK.time = MOCK.time + 0.01 MOCK.RunTickers() end SETTLE()")
second = G.GARBAGE(L.eval("""function()
    return function(i)
        MOCK.px = 0.52 + 0.01 * math.sin(i) MOCK.time = MOCK.time + 1
        MOCK.RunTickers()
    end
end""")(), 30)
update = G.GARBAGE(L.eval("""function()
    return function() MOCK.time = MOCK.time + 0.2 FIRE("QUEST_LOG_UPDATE") MOCK.RunTimers() end
end""")(), 20)
check("a second of the guide's, targets' and panel's checks: under 80 KB of garbage", second < 80, "%.1f KB" % second)
check("a quest log update (they come many times a minute): under 110 KB", update < 110, "%.1f KB" % update)
print("   (a second: %.1f KB, a quest log update: %.1f KB)" % (second, update))

print()
print("FAILED:" if fails else "ALL PASSED", fails)
sys.exit(1 if fails else 0)
