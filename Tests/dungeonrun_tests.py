# The dungeon run window (DungeonRun.lua), in the fake WoW (wowmock.lua) with the whole
# addon loaded: going into a dungeon opens it with the run's time, the XP from your kills
# and the gold you've made, and the dungeon's bosses as portraits, crossed off as they die
# (from the game's boss events, or the XP for the kill); rares met inside get a row; leaving
# prints the summary; coming back soon carries on; the setting turns it off.
# Run: python Tests/dungeonrun_tests.py
import os
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
FILES = [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


L = LuaRuntime(unpack_returned_tuples=True)
L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
L.execute("""
W = { inside = false, money = 10000, now = 100000 }
IsInInstance = function() return W.inside, W.inside and "party" or "none" end
GetInstanceInfo = function() if W.inside then return W.dungeon or "Wailing Caverns", "party" end return "Kalimdor", "none" end
GetMoney = function() return W.money end
time = function() return W.now end
""")
G = L.globals()
ns = L.table()
load = L.eval("""function(src, name, ns)
    local fn, err = load(src, "@" .. name)
    if not fn then return false, err end
    local ok, e = pcall(fn, "Hearthbound", ns)
    return ok, tostring(e)
end""")
errors = []
for f in FILES:
    ok, err = load(open(os.path.join(ADDON, f), encoding="utf-8").read(), f, ns)
    if not ok:
        errors.append(f"{f}: {err}")
check("the addon loads", not errors, errors)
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
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
# the boss list the journal gives (made up; Kresh a rare spawn, by QuestieDB's rank), the
# Adventure Guide's look for one of them, and where the rares are
L.execute("""
EJ_GetEncounterInfoByIndex = function(i, instance)
    if instance == 240 and i == 1 then return "Lady Anacondra", "", 475 end
end
EJ_GetCreatureInfo = function(j, encounter)
    if encounter == 475 and j == 1 then return 1, "Lady Anacondra", "", 4060, "ej-anacondra" end
end
SetPortraitTexture = function(tex, unit) tex._portraitOf = unit end
-- (the game's flat portrait of a creature: it has none for display 999)
SetPortraitTextureFromCreatureDisplayID = function(tex, d) if d ~= 999 then tex:SetTexture("portrait" .. d) end end
-- every frame made, by kind: the run window must never make a 3D model
MADE = {}
do
    local real = CreateFrame
    CreateFrame = function(kind, ...) MADE[#MADE + 1] = kind return real(kind, ...) end
end
""")
L.eval("""function(ns)
    ns.RealDungeonBosses, ns.RealBossLooks = ns.DungeonBosses, ns.BOSS_LOOKS
    ns.BOSS_LOOKS = {} -- (the faces Hearthbound ships: tried further down)
    ns.DungeonBosses = function(key) return { "Lady Anacondra", "Lord Cobrahn", "Mutanus the Devourer", "Kresh" } end
    ns.QuestieIdsByName = function(kind, name)
        if name == "Lord Cobrahn" then return { 3669 } end
        if name == "Kresh" then return { 3653 } end
    end
    ns.QuestieGet = function(kind, id, field) if field == "rank" then return id == 3653 and 2 or 1 end end
    W.rares = {}
    ns.RaresNearby = function() return W.rares end
end""")(ns)
check("outside a dungeon: no run window", G.HearthboundDungeonRun is None or not G.HearthboundDungeonRun._shown)

# in
L.execute("W.inside = true")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
win = G.HearthboundDungeonRun
run = ns.DungeonRunState()
check("going into a dungeon opens the run window", win is not None and win._shown, win and win._shown)
check("...on that dungeon, with its bosses", run.name == "Wailing Caverns" and len(run.bosses) == 4, (run.name, len(run.bosses)))
check("...its name at the top", "Wailing Caverns" in str(win.title._text), win.title._text)

# a few minutes in: kills, gold
L.execute("W.now = W.now + 125 W.money = W.money + 1299")
L.eval("function(ns) ns.AddXPSource('kill', 300) ns.AddXPSource('kill', 900) ns.AddXPSource('quest', 5000) end")(ns)
ns.RefreshDungeonRun()
check("the time in the dungeon", str(win.time._text) == "2:05", win.time._text)
check("the XP from your kills (not quests)", str(win.xp._text) == "1,200", win.xp._text)
check("the gold you've made", "12" in str(win.gold._text) and "99" in str(win.gold._text), win.gold._text)

# portraits
ps = [c for c in win._children.values() if c.entry is not None and c._shown]
check("a portrait for each boss", len(ps) == 4, len(ps))
kresh = next((p for p in ps if p.entry.name == "Kresh"), None)
check("a boss that's a rare spawn: in the rares' row, as it isn't always there",
      kresh is not None and kresh.rare and win.rareLabel._shown and "not always there" in str(win.rareLabel._text))
check("...the others in the bosses' row", all(not p.rare for p in ps if p.entry.name != "Kresh"))
ana = next((p for p in ps if p.entry.name == "Lady Anacondra"), None)
check("a boss in the Adventure Guide: the game's flat portrait of it", ana is not None and ana.face == "portrait"
      and ana.icon._texture == "portrait4060" and "Adventure Guide" in ana.source, ana and (ana.face, ana.icon._texture, ana.source))
cob = next((p for p in ps if p.entry.name == "Lord Cobrahn"), None)
check("one that isn't: a skull", cob is not None and cob.face == "skull" and "Skull" in str(cob.icon._texture))
check("no 3D models in the window: live ones could hang the loading screen on the way out",
      not [k for k in G.MADE.values() if "Model" in str(k)] and all(p.model is None for p in ps), list(G.MADE.values()))
mut = next(p for p in ps if p.entry.name == "Mutanus the Devourer")
check("one with nothing to go on: a skull", mut.icon._shown and "Skull" in str(mut.icon._texture))
L.execute("""
W.units = { nameplate1 = { name = "Mutanus the Devourer", dead = false, hostile = true } }
UnitName = function(u) local x = W.units[u] return x and x.name end
UnitIsDead = function(u) local x = W.units[u] if x then return x.dead end end
UnitCanAttack = function(_, u) local x = W.units[u] return x and x.hostile or false end
""")
fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
check("...until you see it: its portrait",
      mut.icon._portraitOf == "nameplate1" and mut.source == "seen now", (mut.icon._portraitOf, mut.source))
ns.RefreshDungeonRun()
check("...which stays", mut.face == "portrait" and mut.source == "seen now", (mut.face, mut.source))
fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
L.execute("W.units = {}")
before = len(G.MOCK.printed)
L.eval("function(ns) SlashCmdList.HEARTHBOUND('run faces') end")(ns)
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("/hb run faces says where each face comes from", any("Lady Anacondra" in m and "Adventure Guide" in m for m in said)
      and any("Kresh (rare)" in m for m in said), said)
check("...none crossed off yet", not any(p.cross._shown for p in ps))
macro = str(cob.GetAttribute(cob, "macrotext1"))
check("clicking a portrait targets that boss when it's near, and marks it with a skull",
      "/targetexact Lord Cobrahn" in macro and "/tm [exists,harm,nodead] 8" in macro and macro.startswith("/cleartarget"), macro)

# in a fight: the click buttons stay put, but a kill still crosses its portrait off
L.execute("InCombatLockdown = function() return W.combat == true end W.combat = true")
fire("ENCOUNTER_END", 1, "Mutanus the Devourer", 1, 5, 1)
mut = next(p for p in ps if p.entry.name == "Mutanus the Devourer")
check("in a fight: a boss down is still crossed off", mut.cross._shown)
L.execute("W.rares = { { name = 'Mad Magglish', id = 3655 } }")
L.eval("function() for _, fn in ipairs(MOCK.tickers) do pcall(fn) end end")()
ns.RefreshDungeonRun()
shown = [c for c in win._children.values() if c.entry is not None and c._shown]
check("...a rare met in a fight waits to be laid out", not any(c.entry.name == "Mad Magglish" for c in shown))
L.execute("W.combat = false")
fire("PLAYER_REGEN_ENABLED")
shown = [c for c in win._children.values() if c.entry is not None and c._shown]
check("...and is, once the fight's over", any(c.entry.name == "Mad Magglish" for c in shown))
L.execute("W.rares = {}")
L.eval("function(ns) local r = ns.DungeonRunState() for i = #r.rares, 1, -1 do table.remove(r.rares, i) end r.bosses[3].killedAt = nil ns.RefreshDungeonRun() end")(ns)

# kills
fire("ENCOUNTER_END", 1, "Lady Anacondra", 1, 5, 1)
check("a boss the game says is down: crossed off", ana.cross._shown, ana.cross._shown)
L.eval("function(ns) ns.RecordKillType('Lord Cobrahn') end")(ns)
check("...or one whose kill gave XP", cob.cross._shown)
check("...the others not", not mut.cross._shown)
fire("BOSS_KILL", 1, "Verdan the Everliving")
check("a boss the list didn't have joins it, crossed off", len(run.bosses) == 5 and run.bosses[5].killedAt is not None,
      len(run.bosses))

# a rare met inside
L.execute("W.rares = { { name = 'Deviate Faerie Dragon', id = 5912 } }")
G.MOCK.RunTimers()
L.eval("function() for _, fn in ipairs(MOCK.tickers) do pcall(fn) end end")()  # (the ticks: rares spotted)
ns.RefreshDungeonRun()
check("a rare met inside gets a row of its own", len(run.rares) == 1 and win.rareLabel._shown, len(run.rares))
L.eval("function(ns) ns.RecordKillType('Deviate Faerie Dragon') end")(ns)
check("...crossed off when it dies", run.rares[1].killedAt is not None)

# out: the summary; back soon: the same run
before = len(G.MOCK.printed)
L.execute("W.inside = false W.now = W.now + 10")
fire("ZONE_CHANGED_NEW_AREA")
G.MOCK.RunTimers()
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("leaving prints the run's summary (a rare spawn not counted against you)",
      any("Wailing Caverns" in m and "1,200" in m and "bosses 3/4" in m and "1 rare" in m for m in said), said)
check("...and the window goes", not win._shown)
L.execute("W.inside = true W.now = W.now + 300")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("back in soon: the same run carries on (its time too)", ns.DungeonRunState().xp == 1200 and str(win.time._text).startswith("2:"),
      (ns.DungeonRunState().xp, win.time._text))
L.execute("W.inside = false")
fire("ZONE_CHANGED_NEW_AREA")
G.MOCK.RunTimers()
L.execute("W.inside = true W.now = W.now + 3600")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("back an hour later: a new run", ns.DungeonRunState().xp == 0, ns.DungeonRunState().xp)

# leaving (walking out, a portal, a hearthstone): put away once you're out, and back with you
L.execute("W.inside = false")
fire("PLAYER_LEAVING_WORLD")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("out of the dungeon: the window's put away", not win._shown)
L.execute("W.inside = true W.now = W.now + 30")
fire("PLAYER_LEAVING_WORLD")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("back in: the window again, with its faces", win._shown and all(p.icon._texture is not None for p in ps if p._shown))
check("...still not one 3D model made", not [k for k in G.MADE.values() if "Model" in str(k)])

# a boss seen dead is crossed off: no XP for a kill at the top level, and not all have an event
L.execute("W.units = { party2target = { name = 'Lord Cobrahn', dead = true, hostile = true } }")
tick = L.eval("function() for _, fn in ipairs(MOCK.tickers) do pcall(fn) end end")
state = ns.DungeonRunState
down = lambda n: next(b for b in state().bosses.values() if b.name == n).killedAt is not None
tick()
check("a boss seen dead (a party member's target): crossed off", down("Lord Cobrahn") and not down("Lady Anacondra"))
L.execute("W.units = { nameplate3 = { name = 'Lady Anacondra', dead = true, hostile = true } }")
fire("NAME_PLATE_UNIT_REMOVED", "nameplate3")
check("...or as its nameplate goes", down("Lady Anacondra"))
L.eval("function(ns) ns.AddXPSource('kill', 77) end")(ns)
L.execute("W.now = W.now + 60 W.units = { target = { name = 'Lady Anacondra', dead = false, hostile = true } }")
fire("PLAYER_TARGET_CHANGED")
check("...up again soon after (raised in the fight): not crossed off, and the same run goes on",
      not down("Lady Anacondra") and down("Lord Cobrahn") and state().xp == 77, state().xp)
L.execute("W.units.target.dead = true")
fire("PLAYER_TARGET_CHANGED")
L.execute("W.now = W.now + 600 W.units.target.dead = false")
fire("PLAYER_TARGET_CHANGED")
check("...alive much later: the dungeon was reset, a new run", not down("Lord Cobrahn") and state().xp == 0, state().xp)
L.execute("W.units.target.dead = true")
fire("PLAYER_TARGET_CHANGED")
fire("ENCOUNTER_END", 1, "Lady Anacondra", 1, 5, 1)
L.execute("W.units.target.dead = false")
fire("PLAYER_TARGET_CHANGED")
check("...and one the game said was killed, alive: a new run straight away", not down("Lady Anacondra"))
L.execute("W.units = { target = { name = 'Lord Cobrahn', dead = true, hostile = true } } UnitIsPlayer = function() return true end")
fire("PLAYER_TARGET_CHANGED")
check("a dead player with a boss's name: not a kill", not down("Lord Cobrahn"))
L.execute("W.units = {} UnitIsPlayer = function() return false end")

# a reset: the game's message, then back in soon - a new run, its bosses not killed
L.eval("function(ns) ns.AddXPSource('kill', 50) end")(ns)
fire("ENCOUNTER_END", 1, "Lady Anacondra", 1, 5, 1)
L.execute("W.inside = false W.now = W.now + 20")
fire("ZONE_CHANGED_NEW_AREA")
G.MOCK.RunTimers()
fire("CHAT_MSG_SYSTEM", "Wailing Caverns has been reset.")
L.execute("W.inside = true W.now = W.now + 60")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
run = ns.DungeonRunState()
check("reset, then back in soon: a new run, no boss killed", run.xp == 0 and not any(b.killedAt for b in run.bosses.values()),
      (run.xp, [b.name for b in run.bosses.values() if b.killedAt]))
check("...and not crossed off on the window", not any(c.cross._shown for c in win._children.values() if c.entry is not None and c._shown))
# a reset the message didn't tell us about: a boss you'd killed, alive again
fire("ENCOUNTER_END", 1, "Lady Anacondra", 1, 5, 1)
L.execute("""
W.units = { target = { name = "Lady Anacondra", dead = false, hostile = true } }
UnitName = function(u) local x = W.units[u] return x and x.name end
UnitIsDead = function(u) local x = W.units[u] if x then return x.dead end end
UnitCanAttack = function(_, u) local x = W.units[u] return x and x.hostile or false end
""")
before = len(G.MOCK.printed)
fire("PLAYER_TARGET_CHANGED")
run = ns.DungeonRunState()
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("a boss you'd killed, seen alive: the dungeon was reset - a new run", not any(b.killedAt for b in run.bosses.values())
      and any("alive again" in m for m in said), said)
L.execute("W.units = {}")

# ending the run: its numbers stop, and its line goes to your party
L.execute("""
W.group, W.sent = "party", {}
IsInGroup = function(kind) if kind == LE_PARTY_CATEGORY_INSTANCE then return W.group == "instance" end return W.group == "party" end
LE_PARTY_CATEGORY_HOME, LE_PARTY_CATEGORY_INSTANCE = 1, 2
C_ChatInfo = { SendChatMessage = function(msg, channel) table.insert(W.sent, { msg = msg, channel = channel }) end }
""")
L.eval("function(ns) ns.AddXPSource('kill', 400) end")(ns)
L.execute("W.now = W.now + 65 W.money = W.money + 12345")
fire("ENCOUNTER_END", 1, "Lady Anacondra", 1, 5, 1)
ns.RefreshDungeonRun()
check("the window has an End run button", win.endRun._shown and "End run" in str(win.endRun.text._text), win.endRun.text._text)
win.endRun._scripts.OnClick(win.endRun)
sent = list(G.W.sent.values())
line = str(sent[0].msg) if sent else ""
check("End run posts the run to your party", len(sent) == 1 and sent[0].channel == "PARTY", len(sent))
check("...its time, XP, kills, gold and bosses",
      line.startswith("[Hearthbound] Wailing Caverns run: 1:05, 400 XP from 1 kill, 1g 23s 45c gold, bosses 1/3"), line)
check("...in plain text (chat won't take colours)", "|" not in line, line)
run = ns.DungeonRunState()
L.eval("function(ns) ns.AddXPSource('kill', 999) end")(ns)
L.execute("W.now = W.now + 300 W.money = W.money + 99999")
fire("ENCOUNTER_END", 1, "Lord Cobrahn", 1, 5, 1)
ns.RefreshDungeonRun()
check("ended: the clock, XP, gold and bosses stop where they were",
      run.xp == 400 and str(win.time._text) == "1:05" and "23" in str(win.gold._text)
      and not any(b.killedAt for b in run.bosses.values() if b.name == "Lord Cobrahn"), (run.xp, win.time._text, win.gold._text))
check("...the window says so, and the button posts it again",
      "(ended)" in str(win.title._text) and "again" in str(win.endRun.text._text), (win.title._text, win.endRun.text._text))
fire("PLAYER_ENTERING_WORLD")  # (a /reload, still inside)
G.MOCK.RunTimers()
check("...a /reload inside keeps it ended", ns.DungeonRunState().ended is not None and ns.DungeonRunState().xp == 400)
# again: in a fight, it waits; in a dungeon finder group, the instance channel; on your own, just to you
L.execute("W.combat = true W.group = 'instance'")
win.endRun._scripts.OnClick(win.endRun)
check("posting in a fight waits for it to end", len(G.W.sent) == 1)
L.execute("W.combat = false")
fire("PLAYER_REGEN_ENABLED")
check("...then posts, to a dungeon finder group's channel", len(G.W.sent) == 2 and G.W.sent[2].channel == "INSTANCE_CHAT")
L.execute("W.group = nil")
before = len(G.MOCK.printed)
win.endRun._scripts.OnClick(win.endRun)
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("on your own: the stats just for you", len(G.W.sent) == 2 and any("just for you" in m for m in said), said)
# out and straight back in: a new run (an ended run doesn't carry on)
L.execute("W.inside = false W.now = W.now + 10")
fire("ZONE_CHANGED_NEW_AREA")
G.MOCK.RunTimers()
L.execute("W.inside = true W.now = W.now + 60")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("after ending it, going back in is a new run", ns.DungeonRunState().ended is None and ns.DungeonRunState().xp == 0)

# the faces Hearthbound ships: every classic dungeon boss's look, from the start
looks = ns.RealBossLooks
count = L.eval("function(t) local n = 0 for _ in pairs(t or {}) do n = n + 1 end return n end")(looks)
check("Hearthbound ships the bosses' faces", count >= 200 and looks["rethilgore"] == 524, count)
L.eval("function(ns) ns.BOSS_LOOKS = ns.RealBossLooks end")(ns)
for c in win._children.values():
    if c.entry is not None:
        c.faceOf = None  # (the faces looked up again, now there's a list)
ns.DungeonRunCommand('new')
shown = [c for c in win._children.values() if c.entry is not None and c._shown]
ana = next(c for c in shown if c.entry.name == "Lady Anacondra")
check("...a boss you've never met: the game's portrait of it, from the start", ana.display == looks["lady anacondra"]
      and ana.source == "Hearthbound's list" and ana.icon._texture == "portrait%d" % ana.display,
      (ana.display, ana.source, ana.icon._texture))
L.execute("REAL_DRAW = SetPortraitTextureFromCreatureDisplayID SetPortraitTextureFromCreatureDisplayID = nil")
ana.faceOf = None
ns.RefreshDungeonRun()
check("...the picture Hearthbound ships, when the game can't draw one", ana.face == "picture"
      and str(ana.icon._texture).endswith("Bosses\\" + str(ana.display)), ana.icon._texture)
L.execute("SetPortraitTextureFromCreatureDisplayID = REAL_DRAW")
ana.faceOf = None
ns.RefreshDungeonRun()
cobrahn, kresh_look = looks["lord cobrahn"], looks["kresh"]
# a look an earlier version learnt: only for a boss the list doesn't have (some were learnt wrong)
L.eval("function(ns) ns.db.bossLooks = { ['lady anacondra'] = 4242, ['lord cobrahn'] = 555, kresh = 999 } ns.BOSS_LOOKS['lord cobrahn'], ns.BOSS_LOOKS.kresh = nil, nil end")(ns)
for c in shown:
    c.faceOf = None
ns.RefreshDungeonRun()
cob = next(c for c in shown if c.entry.name == "Lord Cobrahn")
kre = next(c for c in shown if c.entry.name == "Kresh")
check("a look learnt before: the list's own comes first", ana.display == looks["lady anacondra"], ana.display)
check("...used for a boss the list doesn't have", cob.icon._texture == "portrait555" and cob.source == "seen before",
      (cob.icon._texture, cob.source))
check("...a skull when the game has no portrait of it", kre.face == "skull" and "Skull" in str(kre.icon._texture), kre.face)
L.eval("function(ns, a, b) ns.BOSS_LOOKS['lord cobrahn'], ns.BOSS_LOOKS.kresh, ns.db.bossLooks = a, b, nil end")(ns, cobrahn, kresh_look)
pics = L.eval("function(ns) local t = {} for d in pairs(ns.BOSS_PICTURES or {}) do t[#t + 1] = d end return t end")(ns)
pics = list(pics.values())
gone = [d for d in pics if not os.path.exists(os.path.join(ADDON, "Media", "Bosses", "%d.tga" % d))]
check("every picture the list names is there", len(pics) >= 190 and not gone, (len(pics), gone[:5]))
covered = L.eval("""function(ns) local n, all = 0, 0
    for _, d in pairs(ns.BOSS_LOOKS) do all = all + 1 if ns.BOSS_PICTURES[d] then n = n + 1 end end
    return n, all end""")(ns)
check("...a picture for nearly every boss with a known look", covered[0] >= covered[1] - 20, covered)
before = len(G.MOCK.printed)
ns.DungeonRunCommand("faces")
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("/hb run faces says the list is loaded", any("list of faces: " in m for m in said), said[-1:])

# the bosses' names as the game has them: no wing in front, no trash, shared loot split up
real = ns.RealDungeonBosses
names, wings = real("sm")
names = list(names.values())
wings = [wings[i] if wings[i] is not None else None for i in range(1, len(names) + 1)]
check("a dungeon's bosses by their own names, not the loot table's (\"Graveyard: Ironspine\")",
      "Ironspine" in names and not any(":" in n for n in names) and not any("Trash" in n for n in names), names)
check("...each with its wing", wings[names.index("Ironspine")] == "Graveyard" and wings[names.index("Herod")] == "Armory",
      list(zip(names, wings))[:4])
st = list(real("st")[0].values())
check("...one loot entry shared by several bosses: each of them", all(n in st for n in ("Dreamscythe", "Weaver", "Hazzas", "Morphaz")), st)
strat, swings = real("strat")
strat = list(strat.values())
check("...and \"Stratholme - Balzaphon\" is Balzaphon, with no wing", "Balzaphon" in strat
      and swings[strat.index("Balzaphon") + 1] is None and "Plans" not in strat, strat)
missing = [n for k in ("rfc", "wc", "dm", "sfk", "bfd", "stocks", "gnomer", "rfk", "sm", "rfd", "ulda", "zf", "mara", "st",
                       "brd", "lbrs", "diremaul", "scholo", "strat")
           for n in real(k)[0].values() if n.lower() not in looks]
check("every classic dungeon's bosses have a face but a very few", len(missing) <= 3, missing)

# a dungeon with wings: all its bosses at first, then just the wing you're in
L.eval("function(ns) ns.DungeonBosses = ns.RealDungeonBosses end")(ns)
L.execute("W.dungeon = 'Scarlet Monastery'")
ns.DungeonRunCommand('new')
def showing():
    return sorted(str(c.entry.name) for c in win._children.values() if c.entry is not None and c._shown)
first = showing()
check("Scarlet Monastery: every wing's bosses until it's clear which wing", "Ironspine" in first and "Herod" in first
      and "High Inquisitor Whitemane" in first, first)
fire("ENCOUNTER_END", 1, "Interrogator Vishas", 1, 5, 1)
ns.RefreshDungeonRun()
now = showing()
check("...a Graveyard boss down: just the Graveyard's", "Ironspine" in now and "Herod" not in now and len(now) < len(first), now)
check("...and its tally counts just those", "bosses 1/" + str(len(now)) in L.eval("function(ns) return ns.DungeonRunChatLine(ns.DungeonRunState()) end")(ns),
      L.eval("function(ns) return ns.DungeonRunChatLine(ns.DungeonRunState()) end")(ns))
L.execute("W.dungeon = nil")

# a run begun before the bosses had their own names, carried on (a restart inside): tidied
L.execute("W.dungeon = 'Blackrock Spire'")
L.eval("""function(ns)
    ns.cdb.runWindow = nil -- (an older version's run, saved where the dungeon timer keeps its own)
    ns.cdb.dungeonRun = { name = "Blackrock Spire", key = "lbrs", started = W.now - 600, elapsed = 0, enteredAt = W.now - 600,
        money = W.money, xp = 0, kills = 0, rares = {},
        bosses = { { name = "Lower - Burning Felguard" }, { name = "Lower - Highlord Omokk", killedAt = 300 },
                   { name = "Lower - Trash" }, { name = "Upper - General Drakkisath" } } }
end""")(ns)
ns.DungeonRunState()  # (logging in: the run window looks first, and moves it)
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
run = ns.DungeonRunState()
names = [str(b.name) for b in run.bosses.values()]
check("an older run's bosses get their own names (no \"Lower - \", no trash)", "Highlord Omokk" in names
      and not any(" - " in n or n == "Trash" for n in names), names[:5])
omokk = next(b for b in run.bosses.values() if b.name == "Highlord Omokk")
check("...what you'd killed still crossed off", omokk.killedAt == 300, omokk.killedAt)
ps = [c for c in win._children.values() if c.entry is not None and c._shown]
om = next((c for c in ps if c.entry.name == "Highlord Omokk"), None)
check("...and its bosses' pictures show", om is not None and om.face == "portrait", om and om.face)
check("...moved to the run window's own place, away from the dungeon timer's", ns.cdb.runWindow is not None
      and (ns.cdb.dungeonRun is None or ns.cdb.dungeonRun.bosses is None))
# the dungeon timer (Tracking.lua) and the run window side by side: neither trips the other up
L.execute("W.inside = false")
fire("ZONE_CHANGED_NEW_AREA")
G.MOCK.RunTimers()
L.execute("W.inside = true W.dungeon = 'Wailing Caverns' W.now = W.now + 7200")
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()
check("going into another dungeon: the run window has a new run", ns.DungeonRunState().name == "Wailing Caverns"
      and ns.DungeonRunState().bosses is not None, ns.DungeonRunState().name)
check("...and the dungeon timer has its own", ns.cdb.dungeonRun is not None and ns.cdb.dungeonRun.key == "wc"
      and ns.cdb.dungeonRun.bosses is None)
reported = [str(e)[:200] for e in G.MOCK.errors.values() if "reported" in str(e)]
check("...with no errors on the way", not reported, reported[:2])
L.execute("W.dungeon = nil")

# closing it, /hb run, and the setting
L.execute("W.combat = true")
L.eval("function(ns) local run = ns.DungeonRunState() run.hidden = true ns.RefreshDungeonRun() end")(ns)
check("closed in a fight: it waits for the fight to end", win._shown)
L.execute("W.combat = false")
fire("PLAYER_REGEN_ENABLED")
check("closed: hidden for the run", not win._shown)
L.eval("function(ns) SlashCmdList.HEARTHBOUND('run') end")(ns)
check("/hb run brings it back", win._shown)
ns.db.dungeonRun = False
ns.RefreshAll()
check("the setting off: no window", not win._shown)
# Settings: grouped by feature, the run window's switch on a Dungeons page of its own
import re
L.eval("function(ns) ns.ShellOpen('settings') end")(ns)
menu = ns.SettingsMenu()
items = [(bool(menu[k].header), str(menu[k].label)) for k in range(1, len(menu) + 1)]
heads = [label for head, label in items if head]
check("settings grouped by feature: General, Levelling, Combat & dungeons, Extras, Account",
      heads == ["General", "Levelling", "Combat & dungeons", "Extras", "Account"], heads)
pages = [label for head, label in items if not head]
check("...with Enemy nameplates and Dungeons pages of their own", "Enemy nameplates" in pages and "Dungeons" in pages, pages)
opts = open(os.path.join(ADDON, "Options.lua"), encoding="utf-8").read()
dpage = opts[opts.index('col = In("dungeons")'):opts.index("col = In(", opts.index('col = In("dungeons")') + 5)]
check("the Dungeons page has the switch for the dungeon run window", '"dungeonRun"' in dpage, dpage[:200])
keys = set(re.findall(r'\{ key = "([a-z]+)", label', opts))
links = set(re.findall(r'settings = "([a-z]+)"', open(os.path.join(ADDON, "WhatsNew.lua"), encoding="utf-8").read()))
check("every What's new link opens a settings page that exists", links <= keys, links - keys)
errs = [str(e)[:200] for e in list(G.MOCK.errors.values())]
check("no errors", not errs, errs[:3])

print()
print("ALL PASS" if not fails else f"{len(fails)} FAILED: {fails}")
sys.exit(1 if fails else 0)
