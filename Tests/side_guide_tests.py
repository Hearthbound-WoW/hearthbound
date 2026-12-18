# Side guides (GuideSideData.lua) in the levelling guide, outside the game (harness.lua):
#  1. a dungeon with a guide of its own is one stop in the route; reaching it
#     switches to the dungeon's guide, and finishing that brings you back to the
#     route, past the stop
#  2. going back early: the route at the stop, not switched over again
#  3. opening a guide yourself (the picker): back to exactly where you were
#  4. the real GuideSideData.lua: every guide loads, every step is sound
# Run: python Tests/side_guide_tests.py
import json
import os
import re
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__)).replace(os.sep, "/") + "/"
ADDON = HERE + "../"
fails = []
DB = json.load(open(HERE + "questiedb.json"))["Quest"]
QL = {int(k): v["questLevel"] for k, v in DB.items() if v.get("questLevel")}
RL = {int(k): v["requiredLevel"] for k, v in DB.items() if v.get("requiredLevel")}


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


# a made-up guide for Wailing Caverns (harness maps: area IDs, 17 = The Barrens) and a key
FAKE = """
local B = 17
HARNESS_NS.SideGuides = {
    ["dungeon:wc"] = { kind = "dungeon", dungeon = "wc", name = "Wailing Caverns", min = 17, max = 24, level = 18,
        questIds = { 990001, 990002 },
        steps = {
            { t = "A", q = 990001, name = "Deviate Hides", mapID = B, x = 46, y = 35.7, section = "Pick up the quests" },
            { t = "A", q = 990002, name = "Trouble at the Docks", mapID = B, x = 63.1, y = 37.6, section = "Pick up the quests" },
            { t = "D", dungeonName = "Wailing Caverns", text = "go in", mapID = B, x = 46, y = 36.5, section = "In Wailing Caverns" },
            { t = "C", q = 990001, name = "Deviate Hides", mapID = B, x = 46, y = 36.5, section = "In Wailing Caverns" },
            { t = "C", q = 990002, name = "Trouble at the Docks", mapID = B, x = 46, y = 36.5, section = "In Wailing Caverns" },
            { t = "T", q = 990001, name = "Deviate Hides", mapID = B, x = 46, y = 35.7, section = "Hand them in" },
            { t = "T", q = 990002, name = "Trouble at the Docks", mapID = B, x = 63.1, y = 37.6, section = "Hand them in" },
        } },
    ["attune:test"] = { kind = "attune", name = "Test Key", desc = "A key", level = 50, questIds = { 990010 },
        steps = {
            { t = "A", q = 990010, name = "The Key", mapID = B, x = 50, y = 50, section = "Test Key" },
            { t = "T", q = 990010, name = "The Key", mapID = B, x = 50, y = 50, section = "Test Key" },
        } },
}
HARNESS_NS.DUNGEONS = { { key = "wc", name = "Wailing Caverns", min = 17, max = 24, zone = "The Barrens" },
                        { key = "dm", name = "The Deadmines", min = 17, max = 26, zone = "Westfall", faction = "A" } }
HARNESS_NS.PlayerFaction = function() return "H" end
HARNESS_NS.DungeonInfo = function(key) for _, d in ipairs(HARNESS_NS.DUNGEONS) do if d.key == key then return d end end end
HARNESS_NS.QuestieEntrance = function(key) if key == "wc" then return { mapID = B, x = 46, y = 36.5 } end end
HARNESS_NS.QuestieDungeonQuestIds = function() return {} end
W.instance = nil
HARNESS_G.IsInInstance = function() if W.instance then return true, "party" end return false end
HARNESS_G.GetInstanceInfo = function() return W.instance end
"""


def fresh(level=18, setup=FAKE, side_file=None):
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(HERE + "harness.lua", encoding="utf-8").read())
    W = L.globals().W
    W.race, W.raceFile, W.raceId, W.classFile, W.classId, W.level = "Orc", "Orc", 2, "WARRIOR", 1, level
    W.questLevels = L.table_from(QL)
    W.requiredLevels = L.table_from(RL)
    ns = L.globals().HARNESS_NS
    ns.db.guideEdition = "horde"
    L.execute(setup)
    W.load(ADDON + "GuideData.lua")
    if side_file:
        W.load(ADDON + side_file)
    W.load(ADDON + "Guide.lua")
    for fn in ns.inits.values():
        fn()
    W.fire("PLAYER_LOGIN")
    W.runTimers()
    W.fire("QUEST_LOG_UPDATE")
    W.runTimers()
    W.tick()
    return L, W, ns


def find(lst, **want):
    return next((k for k in range(1, len(lst) + 1) if all(getattr(lst[k], f) == v for f, v in want.items())), None)


def cur(ns):
    s, j, n = ns.GuideCurrent()
    return (s.t, s.q) if s else None


def side(ns):
    v = ns.GuideSide()
    return v[0] if isinstance(v, tuple) else v


def settle(W, ns):
    for _ in range(3):
        W.tick()
        ns._dbg.evaluate()
        W.runTimers()


def hand_in(W, ns, q):
    W.log[q] = None
    W.completed[q] = True
    W.fire("QUEST_TURNED_IN", q)
    settle(W, ns)


# ---------------------------------------------------------------- 1. a dungeon stop
L, W, ns = fresh()
lst = ns._dbg.list()
stop = find(lst, t="D", dungeon="wc")
r = lst[stop] if stop else None
check("the dungeon is one stop in the route", r is not None and r.side == "dungeon:wc", r and r.side)
check("...and its quests aren't woven into the route", not any(lst[k].dungeonRun for k in range(1, len(lst) + 1)))
lvl = ns._dbg.routeLevel(stop) if stop else None
check("...at about the dungeon's level", lvl is not None and 15 <= lvl <= 21, lvl)
check("...titled with the dungeon and its quest count", "Wailing Caverns" in ns.GuideStepTitle(r) and "2 quests" in ns.GuideStepTitle(r),
      ns.GuideStepTitle(r))
check("the other faction's dungeon has no stop", find(lst, dungeon="dm") is None)

# reaching it
ns.GuideSyncGo(stop)
settle(W, ns)
key = side(ns)
check("reaching the stop switches to the dungeon's guide", key == "dungeon:wc", key)
check("...on its first step", cur(ns) == ("A", 990001), cur(ns))
check("the route's place stays on the stop", ns.cdb.guide.horde.pos == r.i, ns.cdb.guide.horde.pos)
check("the dungeon's guide keeps its own place", ns.cdb.guide["dungeon:wc"] is not None)

# following it through
W.log[990001] = "open"
W.fire("QUEST_ACCEPTED", 1, 990001)
settle(W, ns)
check("picking up the first quest: on to the next pick-up", cur(ns) == ("A", 990002), cur(ns))
W.log[990002] = "open"
W.fire("QUEST_ACCEPTED", 2, 990002)
settle(W, ns)
check("both picked up: go in", cur(ns) and cur(ns)[0] == "D", cur(ns))
W.instance = "Wailing Caverns"
settle(W, ns)
check("inside: do the quests", cur(ns) == ("C", 990001), cur(ns))
W.log[990001] = "complete"
W.log[990002] = "complete"
W.instance = None
settle(W, ns)
check("done and out: hand them in", cur(ns) == ("T", 990001), cur(ns))
hand_in(W, ns, 990001)
check("...one, then the other", cur(ns) == ("T", 990002), cur(ns))
check("still in the dungeon's guide", side(ns) == "dungeon:wc")
hand_in(W, ns, 990002)
check("all handed in: back to the levelling route", side(ns) is None, side(ns))
st = ns._dbg.state()
check("...the dungeon stop is done", st.done[r.i] is True)
s, j, n = ns.GuideCurrent()
check("...and the route carries on after it", j > stop, (j, stop))
check("...the side guide is no longer saved as open", ns.cdb.side is None)

# ---------------------------------------------------------------- 2. going back early
L, W, ns = fresh()
lst = ns._dbg.list()
stop = find(lst, t="D", dungeon="wc")
r = lst[stop]
ns.GuideSyncGo(stop)
settle(W, ns)
check("switched over at the stop", side(ns) == "dungeon:wc")
ns.GuideCloseSide(False)
settle(W, ns)
s, j, n = ns.GuideCurrent()
check("back early: on the route at the stop", side(ns) is None and j == stop, (side(ns), j, stop))
check("...not switched over again", side(ns) is None)
check("...the stop isn't done", not ns._dbg.state().done[r.i])
ns.GuideNext()
settle(W, ns)
s, j, n = ns.GuideCurrent()
check("> passes the stop by", j > stop and side(ns) is None, (j, stop))

# its own place is kept for next time
L, W, ns = fresh()
lst = ns._dbg.list()
stop = find(lst, t="D", dungeon="wc")
ns.GuideSyncGo(stop)
settle(W, ns)
W.log[990001] = "open"
W.fire("QUEST_ACCEPTED", 1, 990001)
settle(W, ns)
ns._dbg.reload()
settle(W, ns)
check("after a reload you're still in the dungeon's guide, where you were",
      side(ns) == "dungeon:wc" and cur(ns) == ("A", 990002), (side(ns), cur(ns)))

# ---------------------------------------------------------------- 3. opening one yourself
L, W, ns = fresh(level=12)
lst = ns._dbg.list()
s0, j0, n0 = ns.GuideCurrent()
pos0 = ns.cdb.guide.horde.pos
ns.GuideOpenSide("attune:test")
settle(W, ns)
check("open a key's guide from the list", side(ns) == "attune:test" and cur(ns) == ("A", 990010), cur(ns))
check("the route's place is untouched", ns.cdb.guide.horde.pos == pos0)
ns.GuideOpenSide("dungeon:wc")
settle(W, ns)
check("switch to another guide", side(ns) == "dungeon:wc")
ns.GuideCloseSide(False)
settle(W, ns)
s, j, n = ns.GuideCurrent()
check("back to the route: the step you left it on", side(ns) is None and j == j0, (j, j0))
names = [g.key for g in ns.GuideSideList().values()]
check("the list: dungeons first, then attunements and keys", names == ["dungeon:wc", "attune:test"], names)

# all dungeons off in Settings: no stop
L, W, ns = fresh(setup=FAKE + "\nHARNESS_NS.db.guideSkipDungeons = true\n")
check("all dungeons off: no stop", find(ns._dbg.list(), t="D", dungeon="wc") is None)

# switching off the automatic switch
L, W, ns = fresh(setup=FAKE + "\nHARNESS_NS.db.guideDungeonSwitch = false\n")
stop = find(ns._dbg.list(), t="D", dungeon="wc")
ns.GuideSyncGo(stop)
settle(W, ns)
check("with the switch off, the stop doesn't open the guide by itself", side(ns) is None)

# ---------------------------------------------------------------- 4. the real data
L, W, ns = fresh(setup="HARNESS_NS.DUNGEONS = {}", side_file="GuideSideData.lua")
guides = ns.SideGuides
keys = list(guides.keys())
check("the real side guides load", len(keys) >= 25, len(keys))
dd = open(ADDON + "DungeonData.lua", encoding="utf-8").read()
horde_dungeons = [k for k, line in re.findall(r'key = "([^"]+)"(.*)', dd) if 'faction = "A"' not in line]
missing = [k for k in horde_dungeons if "dungeon:" + k not in keys and k not in ("lbrs", "ubrs", "shapers", "kroldok")]
check("every Horde dungeon has a guide", not missing, missing)
# (no Molten Core: Forever doesn't offer Attunement to the Core yet, so the database leaves it out)
for k in ("attune:onyxia", "attune:bwl", "attune:ubrs", "attune:scholo", "attune:brd"):
    check("attunement: " + k, k in keys)
bad = []
for k in keys:
    g = guides[k]
    st = g.steps
    for n in range(1, len(st) + 1):
        s = st[n]
        if s.t not in ("A", "C", "T", "D", "G", "N"):
            bad.append((k, n, "kind"))
        if s.t in ("A", "C", "T") and not s.q:
            bad.append((k, n, "no quest"))
        if s.x is not None and not (0 <= s.x <= 100 and 0 <= s.y <= 100):
            bad.append((k, n, "off the map"))
    if g.kind == "dungeon" and not any(st[n].t == "D" for n in range(1, len(st) + 1)):
        bad.append((k, 0, "no way in"))
check("every step is sound (a kind, a quest, on its map) and each dungeon has its way in", not bad, bad[:10])
placed = sum(1 for k in keys for n in range(1, len(guides[k].steps) + 1) if guides[k].steps[n].mapID)
total = sum(len(guides[k].steps) for k in keys)
check("nearly every step has a place to go (%d of %d)" % (placed, total), placed >= total * 0.95)
ns.GuideOpenSide("dungeon:rfc")
settle(W, ns)
check("a real guide opens", side(ns) == "dungeon:rfc" and cur(ns) is not None, cur(ns))

print()
print("FAILED: %d" % len(fails) if fails else "ALL PASS")
sys.exit(1 if fails else 0)
