# The Alliance route (GuideDataAlliance.lua) and its dungeon guides
# (GuideSideDataAlliance.lua): an Alliance character gets their own faction's
# route, each race starts in its own zone, a character who does what the guide
# shows gets from level 1 to the end without the guide getting stuck, and in
# game only your own faction's route and dungeon guides are built.
# Run: python Tests/alliance_route_tests.py
import json
import os
import re
import sys
import time
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__)).replace(os.sep, "/") + "/"
ADDON = HERE + "../"
fails = []
DB = json.load(open(HERE + "questiedb.json"))["Quest"]
QL = {int(k): v["questLevel"] for k, v in DB.items() if v.get("questLevel")}
RL = {int(k): v["requiredLevel"] for k, v in DB.items() if v.get("requiredLevel")}
PRE = {int(k): v["preQuestSingle"] for k, v in DB.items() if v.get("preQuestSingle")}


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


def fresh(race="Human", raceId=1, cls="WARRIOR", classId=1, level=1, faction="Alliance", both=False):
    """the guide (harness.lua) for a character; both: with the Horde's route loaded too"""
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(HERE + "harness.lua", encoding="utf-8").read())
    W = L.globals().W
    W.race, W.raceFile, W.raceId, W.classFile, W.classId, W.level = race, race, raceId, cls, classId, level
    W.faction = faction
    W.questLevels = L.table_from(QL)
    W.requiredLevels = L.table_from(RL)
    W.prereqs = L.table_from({q: L.table_from(dict(enumerate(v, 1))) for q, v in PRE.items()})
    W.objs = L.table()
    L.execute("""HARNESS_G.C_QuestLog.GetQuestObjectives = function(q)
        local o = W.objs[q]
        if not o then return nil end
        local out = {}
        for i = 1, 6 do out[i] = { finished = o[i] == true } end
        return out
    end""")
    ns = L.globals().HARNESS_NS
    if both or faction == "Horde":
        W.load(ADDON + "GuideData.lua")
    if both or faction == "Alliance":
        W.load(ADDON + "GuideDataAlliance.lua")
    W.load(ADDON + "GuideExtras.lua")
    W.load(ADDON + "Guide.lua")
    for fn in ns.inits.values():
        fn()
    W.fire("PLAYER_LOGIN")
    W.runTimers()
    W.fire("QUEST_LOG_UPDATE")
    W.runTimers()
    W.tick()
    return L, W, ns


def cur(ns):
    s, j, n = ns.GuideCurrent()
    return (s.t, s.q, s.name or s.text, s.section) if s else None


def accept(W, q):
    W.log[q] = "open"
    W.fire("QUEST_ACCEPTED", 1, q)


def turnin(W, q):
    W.log[q] = None
    W.completed[q] = True
    W.fire("QUEST_TURNED_IN", q)


RACES = (("Human", 1, "Elwynn Forest"), ("Dwarf", 3, "Dun Morogh"), ("Gnome", 7, "Dun Morogh"),
         ("NightElf", 4, "Teldrassil"), ("Skyborne", 96, "Zephras Isle"))

# 1. your own faction's route, with both loaded (as before the game says which yours is)
L, W, ns = fresh(both=True)
check("an Alliance character follows the Alliance route", ns.GuideEdition() == "alliance", ns.GuideEdition())
check("...from the start of it", cur(ns) and "Elwynn" in (cur(ns)[3] or ""), cur(ns))
L, W, ns = fresh(race="Orc", raceId=2, faction="Horde", both=True)
check("a Horde character follows the Horde route", ns.GuideEdition() == "horde", ns.GuideEdition())
check("...from the start of it", cur(ns) and "Durotar" in (cur(ns)[3] or ""), cur(ns))
L, W, ns = fresh()
check("the guide command no longer turns the Alliance away",
      not any("Horde route" in str(m) for m in list(ns.printed.values())), list(ns.printed.values())[-3:])

# 2. each race starts in its own zone
for race, rid, want in RACES:
    L, W, ns = fresh(race=race, raceId=rid)
    c = cur(ns)
    check(f"{race} starts in {want}", c and (c[3] or "").startswith(want), c)

# 3. what the import has to get right
data = open(ADDON + "GuideDataAlliance.lua", encoding="utf-8").read()
check("every quest has its real name", 'name="Quest ' not in data)
check("the route says which upstream it's adapted from, and its licence",
      re.search(r"polestar v[\d.]+ \(guides/forever\), GPL-3\.0-only", data) is not None)
horde_races = {r for m in re.findall(r'races=\{([^}]*)\}', data) for r in re.findall(r'"(\w+)"', m)} \
    & {"orc", "troll", "tauren", "undead"}
check("no step is for a Horde race", not horde_races, horde_races)
check("Dun Morogh's quest givers have their places (zone 1 in the export)",
      re.search(r't="A", q=179, [^\n]*z=1, x=', data) is not None)
guide = open(ADDON + "Guide.lua", encoding="utf-8").read()
block = guide[guide.index("local ZONE_MAPS = {"):]
maps = {int(a) for a in re.findall(r"\[(\d+)\] =", block[:block.index("}")])}
zones = {int(z) for z in re.findall(r"\bz=(\d+)", data)}
check("every zone the route goes to has its map (for the arrow)", zones <= maps, sorted(zones - maps))
side = open(ADDON + "GuideSideDataAlliance.lua", encoding="utf-8").read()
check("the Alliance's dungeon guides have the Alliance's dungeons", '["dungeon:dm"]' in side and '["dungeon:stocks"]' in side)
check("...and not the Horde's", '["dungeon:rfc"]' not in side)
check("...and the Alliance's own attunement quests", "questIds={6502}" in side and "questIds={5505}" in side)


# 4. in game: only your own faction's route and dungeon guides are built
def whole_addon(faction, race, race_id):
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(HERE + "wowmock.lua", encoding="utf-8").read())
    said = f'"{faction}", "{faction}"' if faction else "nil"
    L.execute(f'function UnitFactionGroup() return {said} end '
              f'function UnitRace() return "{race}", "{race}", {race_id} end')
    ns = L.table()
    load = L.eval("""function(src, name, ns)
        local fn, err = load(src, "@" .. name)
        if not fn then return false, err end
        local ok, e = pcall(fn, "Hearthbound", ns)
        return ok, e
    end""")
    errors = []
    for f in [l.strip() for l in open(ADDON + "Hearthbound.toc", encoding="utf-8") if l.strip() and not l.startswith("#")]:
        ok, err = load(open(ADDON + f, encoding="utf-8").read(), f, ns)
        if not ok:
            errors.append((f, err))
    return L, ns, errors


L, ns, errors = whole_addon("Alliance", "Human", 1)
check("the whole addon loads for an Alliance character", not errors, errors[:3])
check("...with the Alliance route built", ns.HordeGuides.alliance is not None and len(ns.HordeGuides.alliance) > 5000)
check("...and not the Horde's", ns.HordeGuides.horde is None)
check("...the Alliance's dungeon guides", ns.SideGuides["dungeon:dm"] is not None and ns.SideGuides["dungeon:rfc"] is None)
L, ns, errors = whole_addon("Horde", "Orc", 2)
check("for a Horde character: the Horde route and not the Alliance's",
      ns.HordeGuides.horde is not None and ns.HordeGuides.alliance is None, errors[:3])
check("...and the Horde's dungeon guides", ns.SideGuides["dungeon:rfc"] is not None and ns.SideGuides["dungeon:dm"] is None)
L, ns, errors = whole_addon(None, "Human", 1)
check("the game not saying your faction yet: both routes are built",
      ns.HordeGuides.horde is not None and ns.HordeGuides.alliance is not None, errors[:3])


# 5. walk the route: do whatever the guide shows, see that it never gets stuck
def walk(race, rid, cls="WARRIOR", cid=1, limit=12000):
    L, W, ns = fresh(race=race, raceId=rid, cls=cls, classId=cid)
    lst = ns._dbg.list()
    total = len(lst)
    last, stuck, did = None, 0, {"A": 0, "T": 0, "C": 0, "other": 0}
    seen_sections = []
    t0 = time.time()
    n = 0
    for n in range(limit):
        s, j, _ = ns.GuideCurrent()
        if not s:
            break
        if not seen_sections or seen_sections[-1] != s.section:
            seen_sections.append(s.section)
        if j == last:
            stuck += 1
            if stuck > 4:
                return False, f"stuck at {j}/{total}: {(s.t, s.q, s.name or s.text, s.section)}", did, seen_sections, n
        else:
            stuck = 0
        last = j
        q = s.q
        if s.t == "A":
            W.level = max(W.level, RL.get(q, 1))
            accept(W, q)
            did["A"] += 1
        elif s.t == "C":
            if s.obj:
                o = W.objs[q] or L.table()
                o[s.obj] = True
                W.objs[q] = o
            else:
                W.log[q] = "complete"
            did["C"] += 1
        elif s.t == "T":
            if W.log[q] is None and not W.completed[q]:
                accept(W, q)  # (a pick-up the guide let you pass by - you'd have it from earlier)
            turnin(W, q)
            W.level = min(60, max(W.level, QL.get(q, 1)))
            did["T"] += 1
        else:
            ns.GuideSkipStep(s, True)  # arrived, flew, trained...
            did["other"] += 1
        W.time = W.time + 1
        W.tick()
        s2, j2, _ = ns.GuideCurrent()
        if j2 == total and (s2.t not in ("A", "C", "T") or ns._dbg.passed(j2)):
            break
    return True, f"{time.time() - t0:.1f}s", did, seen_sections, n


for (race, rid, start), (cls, cid) in zip(RACES, (("PALADIN", 2), ("HUNTER", 3), ("WARLOCK", 9), ("DRUID", 11),
                                                   ("PRIEST", 5))):
    ok, info, did, secs, n = walk(race, rid, cls, cid)
    print(f"   {race} {cls}: {info}, {n} actions, did {did}")
    print(f"   zones: {' > '.join(s.split(' (')[0] for s in secs[:12])} ...")
    check(f"{race} {cls}: the route plays through without the guide getting stuck", ok, info)
    check(f"{race} {cls}: most of the route's hand-ins get done", did["T"] > 600, did)
    check(f"{race} {cls}: it reaches Silithus", any(s.startswith("Silithus") for s in secs), secs[-3:])

print()
print("FAILED:" if fails else "ALL PASSED", fails)
sys.exit(1 if fails else 0)
