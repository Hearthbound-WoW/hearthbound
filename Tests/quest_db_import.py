# Builds QuestDBData.lua: Hearthbound's own quest database - every quest's
# givers, hand-ins, levels, prerequisites and objectives, and where each NPC
# and object stands - so nothing needs another addon's database at runtime.
#
# Quests, NPCs, objects, items and spawn points come from forever-db, the open
# World of Warcraft: Forever database (GPL-3.0 tables), read from its folder.
# Where forever-db doesn't know who gives or takes a quest, which quests rule
# each other out, or where an NPC stands, the offline quest export the route
# import uses fills in (Tests/questiedb.json).
#
# The rows are read by QuestDB.lua, which gives them the field names the rest
# of the addon asks for (QuestieLink.lua's Get).
#
# Run: python Tests/quest_db_import.py <forever-db folder> [--write]
import json
import os
import re
import sys
from collections import Counter, defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
sys.path.insert(0, HERE)
import forever_maps  # noqa: E402
from forever_maps import ZONE_NAMES, to_map  # noqa: E402

args = [a for a in sys.argv[1:] if not a.startswith("--")]
WRITE = "--write" in sys.argv
if not args:
    sys.exit("usage: quest_db_import.py <forever-db folder> [--write]")
DB = os.path.join(args[0], "data") if os.path.isdir(os.path.join(args[0], "data")) else args[0]
OUT = os.path.join(ADDON, "QuestDBData.lua")

HORDE_MASK = 2 | 16 | 32 | 128 | (1 << 33)
ALLIANCE_MASK = 1 | 4 | 8 | 64 | (1 << 32)
JUNK = re.compile(r"^(DND|\[DEPRECATED\]|zzOLD|<NYI>|<TXT>|\[PH\]|REUSE|UNUSED|\[UNUSED\])|\(Only GM", re.I)
JUNK_CASED = re.compile(r"^(TEST|Test Quest)\b")  # (not "Test of Faith")


def junk(name):
    return bool(JUNK.search(name) or JUNK_CASED.search(name))


def rows(table):
    with open(os.path.join(DB, table + ".jsonl"), encoding="utf-8") as f:
        return [json.loads(line) for line in f if line.strip()]


print("reading", DB)
EXPORT = {}
_export = os.path.join(HERE, "questiedb.json")
if os.path.exists(_export):
    EXPORT = json.load(open(_export, encoding="utf-8"))
forever_maps.load(rows)
Q = {}
export_objectives = {}
for r in rows("quest"):
    if not r.get("title"):
        # a quest Forever has whose details forever-db is still missing: the export's
        e = (EXPORT.get("Quest") or {}).get(str(r["id"])) or {}
        if not e.get("name"):
            continue
        r = dict(r, title=e["name"], level=e.get("questLevel"), min_level=e.get("requiredLevel"),
                 races=e.get("requiredRaces") or 0, classes=e.get("requiredClasses") or 0,
                 zone_area=e.get("zoneOrSort"), from_export=True)
        o = e.get("objectives") or {}
        if isinstance(o, list):
            o = {str(k + 1): v for k, v in enumerate(o)}
        export_objectives[r["id"]] = [[x[0] for x in (o.get(str(k)) or []) if x and x[0]] for k in (1, 2, 3)]
    Q[r["id"]] = r
NPC = {r["id"]: r for r in rows("npc") if r.get("name")}
OBJ = {r["id"]: r for r in rows("object") if r.get("name")}
ITEM = {r["id"]: r for r in rows("item") if r.get("name")}
starts, ends, objs, pres = defaultdict(list), defaultdict(list), defaultdict(list), defaultdict(list)
for r in rows("quest_start"):
    starts[r["quest"]].append((r["kind"], r["id"]))
for r in rows("quest_end"):
    ends[r["quest"]].append((r["kind"], r["id"]))
for r in rows("quest_objective"):
    objs[r["quest"]].append(r)
for r in rows("quest_prereq"):
    pres[r["quest"]].append(r)
rewards = defaultdict(list)
for r in rows("quest_reward"):
    if r["kind"] in ("item", "choice"):
        rewards[r["quest"]].append(r["id"])
spawns = defaultdict(list)
for r in rows("spawn"):
    spawns[(r["kind"], r["id"])].append((r["map"], r["x"], r["y"]))
drops = defaultdict(list)
for r in rows("item_source"):
    drops[r["item"]].append((r["kind"], r["id"]))

_guide = open(os.path.join(ADDON, "Guide.lua"), encoding="utf-8").read()
_zm = _guide[_guide.index("local ZONE_MAPS = {"):]
AREA_MAPS = {int(a): int(m) for a, m in re.findall(r"\[(\d+)\] = (\d+)", _zm[:_zm.index("}")])}


def export_row(kind, ident):
    return EXPORT.get(kind, {}).get(str(ident)) or {}


def export_who(q, field):
    """([npcs], [objects], [items]) from the export's startedBy / finishedBy"""
    v = export_row("Quest", q).get(field)
    if isinstance(v, dict):
        v = [v.get("1"), v.get("2"), v.get("3")]
    v = list(v or [])
    while len(v) < 3:
        v.append(None)
    return [list(x or []) for x in v[:3]]


stats = Counter()

# ---------------------------------------------------------------------------
# Spawns: { uiMap: [(x, y)] } on Forever's zone maps (0-100, one decimal)
# ---------------------------------------------------------------------------


def spots_for(kind, ident):
    out = defaultdict(list)
    for s in spawns.get((kind, ident), []):
        m = to_map(s)
        if m and (m[1], m[2]) not in out[m[0]]:
            out[m[0]].append((m[1], m[2]))
    if not spawns.get((kind, ident)):
        # forever-db has no spawn: the export's, on the zone's map
        for area, coords in (export_row("Npc" if kind == "npc" else "Object", ident).get("spawns") or {}).items():
            ui = AREA_MAPS.get(int(area))
            for c in coords or []:
                if ui and c and c[0] is not None and c[0] >= 0:
                    p = (round(c[0], 1), round(c[1], 1))
                    if p not in out[ui]:
                        out[ui].append(p)
                        stats["export spawns"] += 1
    return out


def encode_spots(spots):
    """"1411:05030402..." - per map, each spot as x*10 and y*10 in four digits"""
    parts = []
    for ui in sorted(spots):
        pts = "".join("%04d%04d" % (round(x * 10), round(y * 10)) for x, y in spots[ui])
        parts.append("%d:%s" % (ui, pts))
    return ";".join(parts)


# ---------------------------------------------------------------------------
# Quests
# ---------------------------------------------------------------------------
quest_rows = {}
used = {"npc": set(), "object": set(), "item": set()}
breadcrumb_for = {}
for q, r in pres.items():
    for p in r:
        if p.get("breadcrumb"):
            breadcrumb_for.setdefault(p["pre"], q)


def faction_of(qr):
    races = qr.get("races") or 0
    side = qr.get("side")
    if side == 2 or (races and races & HORDE_MASK and not races & ALLIANCE_MASK):
        return "H"
    if side == 1 or (races and races & ALLIANCE_MASK and not races & HORDE_MASK):
        return "A"
    return None


for q, r in sorted(Q.items()):
    if junk(r["title"]):
        stats["junk quests"] += 1
        continue
    who = {"start": [[], [], []], "end": [[], [], []]}
    for kind, ident in starts.get(q, []):
        who["start"][("npc", "object", "item").index(kind)].append(ident)
    for kind, ident in ends.get(q, []):
        if kind in ("npc", "object"):
            who["end"][("npc", "object").index(kind)].append(ident)
    for which, field in (("start", "startedBy"), ("end", "finishedBy")):
        if not any(who[which]):
            who[which] = export_who(q, field)
            if any(who[which]):
                stats["export " + which] += 1
    single, group = [], []
    for p in pres.get(q, []):
        if p.get("breadcrumb") or p["pre"] not in Q:
            continue
        (single if p["mode"] == "any" else group).append(p["pre"])
    kills, objects, items, event = [], [], [], False
    if r.get("from_export"):
        e = export_row("Quest", q)
        single = [x for x in e.get("preQuestSingle") or [] if x in Q]
        group = [x for x in e.get("preQuestGroup") or [] if x in Q]
        kills, objects, items = export_objectives[q]
        stats["export quests"] += 1
    for o in sorted(objs.get(q, []), key=lambda o: o.get("n", 0)):
        t = o.get("target")
        if o["kind"] == "kill" and t:
            kills.append(t)
        elif o["kind"] == "object" and t:
            objects.append(t)
        elif o["kind"] == "item" and t:
            items.append(t)
        elif o["kind"] == "event":
            event = True
    exclusive = [x for x in export_row("Quest", q).get("exclusiveTo") or [] if x in Q]
    crumb = breadcrumb_for.get(q) or export_row("Quest", q).get("breadcrumbForQuestId")
    for i in who["start"][0] + who["end"][0] + kills:
        used["npc"].add(i)
    for i in who["start"][1] + who["end"][1] + objects:
        used["object"].add(i)
    for i in who["start"][2] + items + rewards.get(q, []):
        used["item"].add(i)
    quest_rows[q] = {
        "name": r["title"], "level": r.get("level"), "min": r.get("min_level"),
        "races": r.get("races") or 0, "classes": r.get("classes") or 0,
        "start": who["start"], "end": who["end"][:2], "single": single, "group": group,
        "objectives": [kills, objects, items], "event": event, "exclusive": exclusive,
        "crumb": crumb if crumb in Q else None, "zone": r.get("zone_area"), "xp": r.get("xp"),
        "faction": faction_of(r),
    }

# items: what the quests need, start from or give, and what drops them
item_rows = {}
for i in sorted(used["item"]):
    name = (ITEM.get(i) or {}).get("name") or export_row("Item", i).get("name")
    if not name:
        continue
    npcs = sorted({x for k, x in drops.get(i, []) if k == "npc"})
    objects = sorted({x for k, x in drops.get(i, []) if k == "object"})
    if not npcs and not objects:
        e = export_row("Item", i)
        npcs, objects = list(e.get("npcDrops") or []), list(e.get("objectDrops") or [])
        if npcs or objects:
            stats["export drops"] += 1
    used["npc"].update(npcs)
    used["object"].update(objects)
    item_rows[i] = {"name": name, "npcs": npcs, "objects": objects}

# ---------------------------------------------------------------------------
# Who's friendly to whom: a faction template is the Horde's when its NPCs give
# the Horde's quests, the Alliance's when they give the Alliance's, and both
# sides' when they give both (forever-db has the template, not the faction)
# ---------------------------------------------------------------------------
npc_sides = defaultdict(set)
for q, row in quest_rows.items():
    if row["faction"]:
        for i in row["start"][0] + row["end"][0]:
            npc_sides[i].add(row["faction"])
votes = defaultdict(Counter)
for i, sides in npc_sides.items():
    t = (NPC.get(i) or {}).get("faction_template")
    if t is not None:
        votes[t]["".join(sorted(sides))] += 1
template_faction = {}
for t, c in votes.items():
    total = sum(c.values())
    h, a, both = c["H"], c["A"], c["AH"]
    if both or (h and a and min(h, a) * 5 >= total):
        template_faction[t] = "AH"
    elif h > a:
        template_faction[t] = "H"
    elif a > h:
        template_faction[t] = "A"
def friendly(i):
    r = NPC.get(i) or {}
    t = r.get("faction_template")
    if t in template_faction:
        return template_faction[t]
    sides = npc_sides.get(i)
    return "".join(sorted(sides)) if sides else None


# a dungeon's own area IDs (the zone its quests are filed under) and its entrance
DUNGEON_AREAS = {
    "Ragefire Chasm": ([2437], (1454, 52.6, 49.0)), "Wailing Caverns": ([718], (1413, 46.0, 36.5)),
    "Shadowfang Keep": ([209], (1421, 44.8, 67.8)), "Blackfathom Deeps": ([719], (1440, 14.5, 14.2)),
    "Gnomeregan": ([721, 133], (1426, 24.3, 39.8)), "Razorfen Kraul": ([491, 1717], (1413, 42.9, 90.2)),
    "Scarlet Monastery": ([796], (1420, 82.6, 33.8)), "Razorfen Downs": ([722], (1413, 49.0, 93.9)),
    "Uldaman": ([1337, 1517], (1418, 44.6, 12.1)), "Zul'Farrak": ([1176, 978], (1446, 38.7, 20.1)),
    "Maraudon": ([2100], (1443, 29.1, 62.5)), "The Temple of Atal'Hakkar": ([1477, 1417], (1435, 69.9, 53.5)),
    "Blackrock Depths": ([1584, 1585], (1428, 29.4, 38.3)), "Blackrock Spire": ([1583], (1428, 29.4, 38.3)),
    "Dire Maul": ([2557], (1444, 59.2, 45.1)), "Scholomance": ([2057], (1422, 69.7, 73.2)),
    "Stratholme": ([2017], (1423, 26.5, 10.4)),
}
DUNGEON_AREA = {a: ids[0] for ids, _ in DUNGEON_AREAS.values() for a in ids}


def export_dungeon(kind, ident):
    """The dungeon's area ID when the export files this NPC or object inside one"""
    for area in (export_row("Npc" if kind == "npc" else "Object", ident).get("spawns") or {}):
        if int(area) in DUNGEON_AREA:
            return DUNGEON_AREA[int(area)]
    return None


# NPCs: the quests' people and mobs, plus every other NPC with a spawn (for grind spots and rares)
npc_rows = {}
for i, r in sorted(NPC.items()):
    if junk(r["name"]):
        continue
    spots = spots_for("npc", i)
    if not spots and i not in used["npc"] and not export_dungeon("npc", i):
        continue
    npc_rows[i] = {"name": r["name"], "sub": r.get("subname"), "min": r.get("level_min"), "max": r.get("level_max"),
                   "rank": r.get("rank"), "friendly": friendly(i), "spots": spots}
for i in sorted(used["npc"] - set(npc_rows)):
    e = export_row("Npc", i)
    if e.get("name"):
        npc_rows[i] = {"name": e["name"], "sub": None, "min": None, "max": None, "rank": None, "friendly": None,
                       "spots": spots_for("npc", i)}
        stats["export npcs"] += 1

# objects: the quests' objects, and every other object with a spawn (chests, nodes, treasure)
obj_rows = {}
for i, r in sorted(OBJ.items()):
    if junk(r["name"]):
        continue
    spots = spots_for("object", i)
    if spots or i in used["object"]:
        obj_rows[i] = {"name": r["name"], "spots": spots}
for i in sorted(used["object"] - set(obj_rows)):
    e = export_row("Object", i)
    if e.get("name"):
        obj_rows[i] = {"name": e["name"], "spots": spots_for("object", i)}
        stats["export objects"] += 1

# ---------------------------------------------------------------------------
# Zones and dungeons
# ---------------------------------------------------------------------------
INSTANCE_NAMES = {389: "Ragefire Chasm", 43: "Wailing Caverns", 33: "Shadowfang Keep", 48: "Blackfathom Deeps",
                  90: "Gnomeregan", 47: "Razorfen Kraul", 189: "Scarlet Monastery", 129: "Razorfen Downs",
                  70: "Uldaman", 209: "Zul'Farrak", 349: "Maraudon", 109: "The Temple of Atal'Hakkar",
                  230: "Blackrock Depths", 229: "Blackrock Spire", 429: "Dire Maul", 289: "Scholomance",
                  329: "Stratholme"}


def zone_of(kind, ident, spots):
    """Where an NPC is filed: -uiMap of the map most of its spots are on, else the
    dungeon's area ID when it stands inside one"""
    if spots:
        return -max(spots, key=lambda ui: len(spots[ui]))
    inside = Counter(s[0] for s in spawns.get((kind, ident), []) if s[0] in INSTANCE_NAMES)
    if inside:
        return DUNGEON_AREAS[INSTANCE_NAMES[inside.most_common(1)[0][0]]][0][0]
    return export_dungeon(kind, ident)


quest_starts, quest_ends = defaultdict(list), defaultdict(list)
for q, r in sorted(quest_rows.items()):
    for i in r["start"][0]:
        quest_starts[i].append(q)
    for i in r["end"][0]:
        quest_ends[i].append(q)


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def lua_list(xs):
    return "{" + ",".join(str(x) for x in xs) + "}" if xs else "nil"


def lua_row(values):
    while values and values[-1] == "nil":
        values.pop()
    return "{" + ",".join(values) + "}"


def num(v):
    return "nil" if v is None else str(v)


out = []
w = out.append
w("-- Hearthbound's quest database: every quest's givers, hand-ins, levels, prerequisites and")
w("-- objectives, and where each NPC and object stands, on Forever's zone maps.")
w("-- Quest, NPC, object, item and spawn data from forever-db (github.com/fitzforge/polestar,")
w("-- forever-db/), GPL-3.0. Built by Tests/quest_db_import.py - don't edit by hand.")
w("-- Each row is one string, read (and its fields named) by QuestDB.lua: fields split by \"|\",")
w("-- lists of IDs by \",\" and lists of lists by \";\". Spawns: \"uiMap:xxxxyyyy...\" (x and y times ten).")
w("local _, ns = ...")
w("local Q, N, O, I = {}, {}, {}, {}")
w("ns.QuestDBData = { quest = Q, npc = N, object = O, item = I }")
w("")


def field(v):
    if v is None or v is False or v == [] or v == "":
        return ""
    if v is True:
        return "1"
    if isinstance(v, list):
        if v and isinstance(v[0], list) or any(isinstance(x, list) for x in v):
            return "" if not any(v) else ";".join(",".join(str(x) for x in part) for part in v)
        return ",".join(str(x) for x in v)
    text = str(v)
    assert "|" not in text, text
    return text


def row(fields):
    parts = [field(v) for v in fields]
    while parts and parts[-1] == "":
        parts.pop()
    return lua_str("|".join(parts))


w("-- quest: name | questLevel | requiredLevel | requiredRaces | requiredClasses | startedBy (npcs; objects;")
w("-- items) | finishedBy (npcs; objects) | preQuestSingle | preQuestGroup | objectives (mobs; objects; items)")
w("-- | triggerEnd | exclusiveTo | breadcrumbForQuestId | zoneOrSort | xp")
for q, r in sorted(quest_rows.items()):
    w("Q[%d]=%s" % (q, row([
        r["name"], r["level"], r["min"], r["races"], r["classes"], r["start"], r["end"], r["single"], r["group"],
        r["objectives"], r["event"], r["exclusive"], r["crumb"], r["zone"], r["xp"]])))
w("")
w("-- npc: name | minLevel | maxLevel | rank | friendlyToFaction | spawns | subName | zoneID (-uiMap, or a")
w("-- dungeon's area) | questStarts | questEnds")
for i, r in sorted(npc_rows.items()):
    w("N[%d]=%s" % (i, row([r["name"], r["min"], r["max"], r["rank"], r["friendly"], encode_spots(r["spots"]),
                             r["sub"], zone_of("npc", i, r["spots"]), quest_starts.get(i), quest_ends.get(i)])))
w("")
w("-- object: name | spawns")
for i, r in sorted(obj_rows.items()):
    w("O[%d]=%s" % (i, row([r["name"], encode_spots(r["spots"])])))
w("")
w("-- item: name | npcDrops | objectDrops")
for i, r in sorted(item_rows.items()):
    w("I[%d]=%s" % (i, row([r["name"], r["npcs"], r["objects"]])))
w("")
w("-- zone area ID -> uiMap, and the dungeons: area -> { name, { more areas }, entrance uiMap, x, y }")
areas = dict(AREA_MAPS)
w("ns.QuestDBData.areaMaps = {" + ", ".join("[%d] = %d" % (a, m) for a, m in sorted(areas.items())) + "}")
w("ns.QuestDBData.dungeons = {")
for name, (ids, (ui, x, y)) in sorted(DUNGEON_AREAS.items()):
    w("    [%d] = { %s, %s, %d, %s, %s }," % (ids[0], lua_str(name), lua_list(ids[1:]) if ids[1:] else "{}", ui, x, y))
w("}")
text = "\n".join(out) + "\n"

npc_spots = sum(len(v) for r in npc_rows.values() for v in r["spots"].values())
obj_spots = sum(len(v) for r in obj_rows.values() for v in r["spots"].values())
print("%d quests, %d npcs (%d spots), %d objects (%d spots), %d items; %.0f KB" % (
    len(quest_rows), len(npc_rows), npc_spots, len(obj_rows), obj_spots, len(item_rows), len(text) / 1024))
print("templates:", Counter(template_faction.values()))
for k, v in sorted(stats.items()):
    print("  %s: %d" % (k, v))
# quests the levelling route and side guides ask about that the database lacks
asked = set()
for name in ("GuideData.lua", "GuideDataAlliance.lua"):
    if os.path.exists(os.path.join(ADDON, name)):
        route = open(os.path.join(ADDON, name), encoding="utf-8").read()
        asked |= {int(x) for x in re.findall(r"\bq=(\d+)", route)}
missing = sorted(asked - set(quest_rows))
print("route quests missing: %d %s" % (len(missing), missing[:20]))
if WRITE:
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print("wrote", OUT)
