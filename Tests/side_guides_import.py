# Builds GuideSideData.lua: a guide of its own for each dungeon's quests and for
# each attunement or key, for the Horde.
#
#   dungeon:<key>  pick up the dungeon's quests (and the quests they need first),
#                  go in, do them, then hand them in
#   attune:<key>   an attunement or key: its whole quest chain, in order
#
# Quests, NPCs, objects, items and spawn points come from forever-db, the open
# World of Warcraft: Forever database (GPL-3.0 tables), read from its folder.
# The dungeons themselves (names, levels, entrances, quest ID lists for the new
# ones) come from DungeonData.lua.
#
# Where forever-db doesn't know who gives a quest or where they stand, the
# offline quest export the route import uses fills in (Tests/questiedb.json).
#
# Run: python Tests/side_guides_import.py <forever-db folder> [--write]
import json
import math
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
args = [a for a in sys.argv[1:] if not a.startswith("--")]
WRITE = "--write" in sys.argv
if not args:
    sys.exit("usage: side_guides_import.py <forever-db folder> [--write]")
DB = os.path.join(args[0], "data") if os.path.isdir(os.path.join(args[0], "data")) else args[0]
OUT = os.path.join(ADDON, "GuideSideData.lua")

HORDE_RACES = {2: "orc", 16: "undead", 32: "tauren", 128: "troll", 1 << 33: "skyborne"}
HORDE_MASK = sum(HORDE_RACES)
CLASSES = {1: "warrior", 2: "paladin", 4: "hunter", 8: "rogue", 16: "priest", 64: "shaman", 128: "mage",
           256: "warlock", 1024: "druid"}
JUNK = re.compile(r"^(DND|\[DEPRECATED\]|zzOLD|<NYI>|<TXT>|TEST|\[PH\]|REUSE|UNUSED)", re.I)

# area IDs a Classic dungeon's quests are filed under (and the instance map it's on)
CLASSIC_AREAS = {
    "rfc": [2437], "wc": [718], "sfk": [209], "bfd": [719], "gnomer": [721, 133], "rfk": [491, 1717],
    "sm": [796], "rfd": [722], "ulda": [1337, 1517], "zf": [1176, 978], "mara": [2100], "st": [1477, 1417],
    "brd": [1584, 1585], "brs": [1583], "diremaul": [2557], "scholo": [2057], "strat": [2017],
}
# instance map -> (name, entrance uiMap, x, y)
INSTANCES = {
    389: ("Ragefire Chasm", 1454, 52.6, 49.0), 43: ("Wailing Caverns", 1413, 46.0, 36.5),
    33: ("Shadowfang Keep", 1421, 44.8, 67.8), 48: ("Blackfathom Deeps", 1440, 14.5, 14.2),
    90: ("Gnomeregan", 1426, 24.3, 39.8), 47: ("Razorfen Kraul", 1413, 42.9, 90.2),
    189: ("Scarlet Monastery", 1420, 82.6, 33.8), 129: ("Razorfen Downs", 1413, 49.0, 93.9),
    70: ("Uldaman", 1418, 44.6, 12.1), 209: ("Zul'Farrak", 1446, 38.7, 20.1),
    349: ("Maraudon", 1443, 29.1, 62.5), 109: ("The Temple of Atal'Hakkar", 1435, 69.9, 53.5),
    230: ("Blackrock Depths", 1428, 29.4, 38.3), 229: ("Blackrock Spire", 1428, 29.4, 38.3),
    429: ("Dire Maul", 1444, 59.2, 45.1), 289: ("Scholomance", 1422, 69.7, 73.2),
    329: ("Stratholme", 1423, 26.5, 10.4), 409: ("Molten Core", 1428, 29.4, 38.3),
    249: ("Onyxia's Lair", 1445, 52.6, 76.8), 469: ("Blackwing Lair", 1428, 29.4, 38.3),
    309: ("Zul'Gurub", 1434, 53.9, 17.6),
}
# a Classic dungeon's entrance where DungeonData has none
ENTRANCES = {"brd": (1428, 29.4, 38.3), "brs": (1428, 29.4, 38.3)}
# attunements and keys: the quests that finish them (the chain before each is walked)
ATTUNEMENTS = [
    ("brd", "Shadowforge Key", "Blackrock Depths' back door, and the way to the Dark Iron dwarves", [3802], 1428),
    ("mara", "Scepter of Celebras", "A shortcut into Maraudon's inner halls", [7046], 1443),
    ("scholo", "Skeleton Key", "The key to Scholomance", [5511], 1422),
    ("ubrs", "Seal of Ascension", "Upper Blackrock Spire", [4743], 1428),
    ("mc", "Molten Core", "Attunement to the Core", [7848], 1428),
    ("onyxia", "Onyxia's Lair", "The Drakefire Amulet, for Onyxia's Lair", [6602], 1445),
    ("bwl", "Blackwing Lair", "Blackhand's Command, for Blackwing Lair", [7761], 1428),
]
# a dungeon quest needing more quests than this first is for later (a zone's whole story)
MAX_LEAD_IN = 8
# a dungeon's area -> (its name, entrance uiMap, x, y), for spawns the export files inside one
INSTANCE_BY_KEY = {"rfc": 389, "wc": 43, "sfk": 33, "bfd": 48, "gnomer": 90, "rfk": 47, "sm": 189, "rfd": 129,
                   "ulda": 70, "zf": 209, "mara": 349, "st": 109, "brd": 230, "brs": 229, "diremaul": 429,
                   "scholo": 289, "strat": 329}
AREA_INSIDE = {a: INSTANCES[INSTANCE_BY_KEY[k]] for k, areas in CLASSIC_AREAS.items() for a in areas}
AREA_INSIDE.update({2717: INSTANCES[409], 2159: INSTANCES[249], 2677: INSTANCES[469], 1977: INSTANCES[309]})
# hand-checked places where the data's spawn is off
PLACE_FIX = {("npc", 9026): (1428, 29.4, 38.3)}  # Overmaster Pyron, by Blackrock Depths' door
# where a trip starts: the capital on that continent (world yards)
START = {1: (1600.0, -4400.0), 0: (1630.0, 240.0)}


def rows(table):
    with open(os.path.join(DB, table + ".jsonl"), encoding="utf-8") as f:
        return [json.loads(line) for line in f if line.strip()]


print("reading", DB)
Q = {r["id"]: r for r in rows("quest")}
starts, ends, objs, pres = {}, {}, {}, {}
for r in rows("quest_start"):
    starts.setdefault(r["quest"], []).append((r["kind"], r["id"]))
for r in rows("quest_end"):
    ends.setdefault(r["quest"], []).append((r["kind"], r["id"]))
for r in rows("quest_objective"):
    objs.setdefault(r["quest"], []).append(r)
for r in rows("quest_prereq"):
    pres.setdefault(r["quest"], []).append(r)
names = {"npc": {r["id"]: r.get("name") for r in rows("npc")},
         "object": {r["id"]: r.get("name") for r in rows("object")},
         "item": {r["id"]: r.get("name") for r in rows("item")}}
spawns = {}
for r in rows("spawn"):
    spawns.setdefault((r["kind"], r["id"]), []).append((r["map"], r["x"], r["y"]))
drops = {}
for r in rows("item_source"):
    drops.setdefault(r["item"], []).append((r["kind"], r["id"]))
UIMAPS = [r for r in rows("ui_map") if r["ui_map"] not in (1414, 1415)]  # not the continents

# the fallback: quest givers and NPC/object places from the offline export (zone percent)
EXPORT = {}
_export = os.path.join(HERE, "questiedb.json")
if os.path.exists(_export):
    EXPORT = json.load(open(_export, encoding="utf-8"))
_guide = open(os.path.join(ADDON, "Guide.lua"), encoding="utf-8").read()
_zm = _guide[_guide.index("local ZONE_MAPS = {"):]
AREA_MAPS = {int(a): int(m) for a, m in re.findall(r"\[(\d+)\] = (\d+)", _zm[:_zm.index("}")])}


def export_who(q, which):
    """[(kind, id)] that start ("A") or finish ("T") q, from the export"""
    r = EXPORT.get("Quest", {}).get(str(q)) or {}
    v = r.get("startedBy" if which == "A" else "finishedBy")
    out = []
    if isinstance(v, dict):
        v = [v.get("1"), v.get("2"), v.get("3")]
    for kind, ids in zip(("npc", "object", "item"), v or []):
        for i in ids or []:
            out.append((kind, i))
    return out


def export_place(kind, ident):
    """(uiMap, x, y) for an NPC or object from the export, or None"""
    r = EXPORT.get({"npc": "Npc", "object": "Object"}.get(kind, ""), {}).get(str(ident)) or {}
    for area, coords in (r.get("spawns") or {}).items():
        if int(area) in AREA_INSIDE:
            return AREA_INSIDE[int(area)]
        ui = AREA_MAPS.get(int(area))
        if ui and coords and coords[0] and coords[0][0] is not None:
            return ui, round(coords[0][0], 1), round(coords[0][1], 1)
    return None

# uiMap -> zone name: the route's zone names, and Classic's maps
ZONE_NAMES = {
    1411: "Durotar", 1412: "Mulgore", 1413: "The Barrens", 1416: "Alterac Mountains", 1417: "Arathi Highlands",
    1418: "Badlands", 1419: "Blasted Lands", 1420: "Tirisfal Glades", 1421: "Silverpine Forest",
    1422: "Western Plaguelands", 1423: "Eastern Plaguelands", 1424: "Hillsbrad Foothills", 1425: "The Hinterlands",
    1426: "Dun Morogh", 1427: "Searing Gorge", 1428: "Burning Steppes", 1429: "Elwynn Forest", 1430: "Deadwind Pass",
    1431: "Duskwood", 1432: "Loch Modan", 1433: "Redridge Mountains", 1434: "Stranglethorn Vale",
    1435: "Swamp of Sorrows", 1436: "Westfall", 1437: "Wetlands", 1438: "Teldrassil", 1439: "Darkshore",
    1440: "Ashenvale", 1441: "Thousand Needles", 1442: "Stonetalon Mountains", 1443: "Desolace", 1444: "Feralas",
    1445: "Dustwallow Marsh", 1446: "Tanaris", 1447: "Azshara", 1448: "Felwood", 1449: "Un'Goro Crater",
    1450: "Moonglade", 1451: "Silithus", 1452: "Winterspring", 1453: "Stormwind City", 1454: "Orgrimmar",
    1455: "Ironforge", 1456: "Thunder Bluff", 1457: "Darnassus", 1458: "Undercity", 1459: "Alterac Valley",
    1460: "Warsong Gulch", 1461: "Arathi Basin", 2482: "Mount Hyjal", 2521: "Zephras Isle", 2548: "Riverglades",
    2652: "Shen'dralas",
}
# places between zone maps: shown on this map (uiMap, x, y of the middle, yards round it)
INSIDE_MOUNTAINS = [(1428, (0, -7574.0, -1113.0), 1300)]  # Blackrock Mountain (between its two gates), on Burning Steppes
CITIES = {1453, 1454, 1455, 1456, 1457, 1458}
MAP_BY_NAME = {v.lower(): k for k, v in ZONE_NAMES.items()}

warnings = []


def warn(text):
    warnings.append(text)


def to_map(spawn):
    """(uiMap, x%, y%) for a spawn on the world maps, or None (inside an instance)"""
    m, wx, wy = spawn
    for ui, centre, yards in INSIDE_MOUNTAINS:
        if centre[0] == m and math.hypot(wx - centre[1], wy - centre[2]) < yards:
            r = next(r for r in UIMAPS if r["ui_map"] == ui)
            x = (r["left"] - wy) / (r["left"] - r["right"]) * 100
            y = (r["top"] - wx) / (r["top"] - r["bottom"]) * 100
            return ui, round(min(100, max(0, x)), 1), round(min(100, max(0, y)), 1)
    best = None
    for r in UIMAPS:
        if r["map"] != m or r["ui_map"] not in ZONE_NAMES:
            continue  # (only zone and city maps: not the continents or other big maps)
        if r["left"] >= wy >= r["right"] and r["top"] >= wx >= r["bottom"]:
            x = (r["left"] - wy) / (r["left"] - r["right"]) * 100
            y = (r["top"] - wx) / (r["top"] - r["bottom"]) * 100
            # zone maps are rectangles that overlap their neighbours: a city's map if
            # it's in one, else the map it sits most centrally on
            score = -1 if r["ui_map"] in CITIES else max(abs(x - 50), abs(y - 50))
            if best is None or score < best[0]:
                best = (score, r["ui_map"], x, y)
    if not best:
        return None
    return best[1], round(best[2], 1), round(best[3], 1)


def world_of(ui, x, y):
    for r in UIMAPS:
        if r["ui_map"] == ui:
            wy = r["left"] - x / 100 * (r["left"] - r["right"])
            wx = r["top"] - y / 100 * (r["top"] - r["bottom"])
            return (r["map"], wx, wy)
    return None


def horde_ok(q):
    r = Q.get(q)
    if not r or r.get("side") == 1 or r.get("repeatable"):
        return False
    races = r.get("races") or 0
    if races and not (races & HORDE_MASK):
        return False
    return not JUNK.match(r.get("title") or "")


def place(kind, ident, near=None):
    """Where to meet an NPC/object (or what drops an item): a location dict, or None"""
    if (kind, ident) in PLACE_FIX:
        ui, x, y = PLACE_FIX[(kind, ident)]
        return {"map": (ui, x, y), "world": world_of(ui, x, y), "inside": None, "who": (kind, ident)}
    found = []
    if kind == "item":
        sources = list(drops.get(ident, []))
        r = EXPORT.get("Item", {}).get(str(ident)) or {}
        sources += [("npc", i) for i in r.get("npcDrops") or []] + [("object", i) for i in r.get("objectDrops") or []]
        for k, i in sources:
            found += [(k, i, s) for s in spawns.get((k, i), [])]
        if not found:
            for k, i in sources:
                p = place(k, i, near)
                if p:
                    return p
            return None
    else:
        found = [(kind, ident, s) for s in spawns.get((kind, ident), [])]
    if not found:
        m = export_place(kind, ident) if kind != "item" else None
        if m and isinstance(m[0], str):  # inside a dungeon: its entrance
            name, ui, x, y = m
            return {"map": (ui, x, y), "world": world_of(ui, x, y), "inside": name, "who": (kind, ident)}
        if m:
            return {"map": m, "world": world_of(*m), "inside": None, "who": (kind, ident)}
        return None

    def dist(s):
        if not near or near["world"] is None:
            return 0
        m, wx, wy = near["world"]
        return math.hypot(s[1] - wx, s[2] - wy) if s[0] == m else 1e9

    outside = [f for f in found if to_map(f[2])]
    if len(outside) * 2 < len(found):
        outside = []  # mostly in an instance: a stray outside spawn doesn't count
    pick = min(outside or found, key=lambda f: dist(f[2]))
    k, i, s = pick
    m = to_map(s)
    if m:
        return {"map": m, "world": s, "inside": None, "who": (k, i)}
    inst = INSTANCES.get(s[0])
    if inst:
        return {"map": (inst[1], inst[2], inst[3]), "world": world_of(inst[1], inst[2], inst[3]), "inside": inst[0],
                "who": (k, i)}
    return {"map": None, "world": None, "inside": "an instance", "who": (k, i)}


def required(q):
    """The quests that have to be done before q (breadcrumbs left out; of "any of", one)"""
    out, anyOf = [], []
    for r in pres.get(q, []):
        if r.get("breadcrumb"):
            continue
        if r["mode"] == "all":
            out.append(r["pre"])
        else:
            anyOf.append(r["pre"])
    choices = sorted(p for p in anyOf if horde_ok(p))
    if choices:
        out.append(choices[0])
    return [p for p in out if p in Q]


def chain(q):
    """Every quest before q, in an order they can be done (q itself last)"""
    order, seen = [], set()

    def visit(x, stack):
        if x in seen or x in stack:
            return
        for p in required(x):
            visit(p, stack | {x})
        seen.add(x)
        order.append(x)
    visit(q, frozenset())
    return order


def objective_text(q):
    parts = []
    for o in sorted(objs.get(q, []), key=lambda o: o.get("n", 0)):
        kind, target, count = o["kind"], o.get("target"), o.get("count") or 1
        if kind == "kill":
            n = names["npc"].get(target)
            if n:
                parts.append(("Kill %d %s" % (count, n)) if count > 1 else "Kill " + n)
        elif kind == "item":
            n = names["item"].get(target)
            if n:
                parts.append(("Collect %d %s" % (count, n)) if count > 1 else "Get " + n)
        elif kind == "object":
            n = names["object"].get(target)
            if n:
                parts.append("Use " + n)
    return ", ".join(parts)


def objective_place(q, near):
    for o in sorted(objs.get(q, []), key=lambda o: o.get("n", 0)):
        kind = {"kill": "npc", "item": "item", "object": "object"}.get(o["kind"])
        if kind and o.get("target"):
            p = place(kind, o["target"], near)
            if p:
                return p
    return None


def giver(q, which):
    """(location, (kind, id)) of who starts / finishes q: one with a place first"""
    best = None
    known = (starts if which == "A" else ends).get(q, [])
    for kind, ident in known + [w for w in export_who(q, which) if w not in known]:
        p = place(kind, ident)
        if kind == "item":
            return p, (kind, ident)
        if not names.get(kind, {}).get(ident):
            n = EXPORT.get({"npc": "Npc", "object": "Object"}.get(kind, ""), {}).get(str(ident), {}).get("name")
            if n:
                names[kind][ident] = n
        if p and not p["inside"]:
            return p, (kind, ident)
        best = best or (p, (kind, ident))
    return best or (None, None)


def who_name(who):
    return who and names.get(who[0], {}).get(who[1])


def base_step(t, q, loc, who, note=None):
    r = Q[q]
    s = {"t": t, "q": q, "name": r.get("title")}
    if r.get("level"):
        s["level"] = r["level"]
    if q >= 90000:
        s["foreverOnly"] = True
    races = r.get("races") or 0
    if races and (races & HORDE_MASK) != HORDE_MASK:
        s["races"] = [n for bit, n in HORDE_RACES.items() if races & bit]
    classes = r.get("classes") or 0
    if classes:
        s["classes"] = [n for bit, n in CLASSES.items() if classes & bit]
    if loc and loc["map"]:
        ui, x, y = loc["map"]
        s["mapID"], s["x"], s["y"] = ui, x, y
        s["zoneName"] = ZONE_NAMES.get(ui)
    n = who_name(who)
    if who and n:
        s["target"] = {"kind": who[0], "id": who[1], "name": n}
    lines = []
    if loc and loc["inside"]:
        lines.append("Inside " + loc["inside"])
    if note:
        lines.append(note)
    if lines:
        s["note"] = " - ".join(lines)
    s["_world"] = loc and loc["world"]
    return s


def quest_steps(q, pick_up_only=False):
    """A, C and T steps for a quest; with pick_up_only, just its A step"""
    out = []
    loc, who = giver(q, "A")
    a_note = None
    if who and who[0] == "item":
        a_note = "Starts from " + (who_name(who) or "an item")
    a = base_step("A", q, loc, who, a_note)
    out.append(a)
    if pick_up_only:
        return out
    text = objective_text(q)
    if text:
        c = base_step("C", q, objective_place(q, loc), None, text)
        out.append(c)
    floc, fwho = giver(q, "T")
    out.append(base_step("T", q, floc, fwho))
    return out


def order_nearest(groups, start):
    """Walk lists of steps (each kept in its own order), nearest next stop first"""
    heads = [0] * len(groups)
    at = start
    out = []
    while True:
        best, bestD = None, None
        for n, g in enumerate(groups):
            if heads[n] >= len(g):
                continue
            w = g[heads[n]]["_world"]
            if w is None or at is None:
                d = 0
            elif w[0] != at[0]:
                d = 1e9
            else:
                d = math.hypot(w[1] - at[1], w[2] - at[2])
            if best is None or d < bestD:
                best, bestD = n, d
        if best is None:
            return out
        s = groups[best][heads[best]]
        heads[best] += 1
        out.append(s)
        if s["_world"] is not None:
            at = s["_world"]


# ---------------------------------------------------------------- dungeons
def dungeon_entries():
    text = open(os.path.join(ADDON, "DungeonData.lua"), encoding="utf-8").read()
    body = text[text.index("ns.DUNGEONS = {"):]
    marks = [m.start() for m in re.finditer(r'key = "', body)]
    out = []
    for n, at in enumerate(marks):
        chunk = body[at:marks[n + 1] if n + 1 < len(marks) else len(body)]
        d = {"key": re.match(r'key = "([^"]+)"', chunk).group(1)}
        first = chunk.split("\n", 1)[0] # the dungeon's own line (its quests have fields of their own)
        for field in ("name", "zone", "faction"):
            m = re.search(field + r' = "([^"]*)"', first)
            d[field] = m and m.group(1)
        for field in ("min", "max", "guideLevel"):
            m = re.search(r"\b" + field + r" = (\d+)", chunk)
            d[field] = m and int(m.group(1))
        m = re.search(r"entrance = \{([^}]*)\}", chunk)
        if m:
            e = m.group(1)
            zm, xm, ym = re.search(r'zone = "([^"]*)"', e), re.search(r"\bx = ([\d.]+)", e), re.search(r"\by = ([\d.]+)", e)
            nm = re.search(r'note = "([^"]*)"', e)
            d["entrance"] = {"zone": zm and zm.group(1), "x": xm and float(xm.group(1)), "y": ym and float(ym.group(1)),
                             "note": nm and nm.group(1)}
        m = re.search(r"questIds = \{([^}]*)\}", chunk)
        d["questIds"] = [int(v) for v in re.findall(r"\d+", m.group(1))] if m else []
        d["titles"] = re.findall(r'\{ title = "([^"]+)"', chunk)
        out.append(d)
    return out


def entrance_of(d):
    key = "brs" if d["key"] in ("lbrs", "ubrs") else d["key"]
    if key in ENTRANCES:
        ui, x, y = ENTRANCES[key]
        return {"map": (ui, x, y), "world": world_of(ui, x, y), "inside": None, "who": None}, None
    for name, ui, x, y in INSTANCES.values():
        if name == d["name"] and not (d.get("entrance") or {}).get("x"):
            return {"map": (ui, x, y), "world": world_of(ui, x, y), "inside": None, "who": None}, \
                (d.get("entrance") or {}).get("note")
    e = d.get("entrance") or {}
    ui = MAP_BY_NAME.get((e.get("zone") or d.get("zone") or "").lower())
    if ui and e.get("x"):
        return {"map": (ui, e["x"], e["y"]), "world": world_of(ui, e["x"], e["y"]), "inside": None, "who": None}, e.get("note")
    return None, e.get("note") or ("In " + (d.get("zone") or "?"))


def dungeon_quests(d):
    key = "brs" if d["key"] in ("lbrs", "ubrs") else d["key"]
    ids = set(d["questIds"])
    areas = set(CLASSIC_AREAS.get(key, []))
    if areas:
        ids |= {q for q, r in Q.items() if r.get("zone_area") in areas}
    by_title = {}
    for q, r in Q.items():
        by_title.setdefault((r.get("title") or "").lower(), []).append(q)
    for t in d["titles"]:
        ids |= set(by_title.get(t.lower(), []))
    lo = (d.get("min") or 1) - 6
    out = []
    seen_titles = set()
    for q in sorted(ids):
        r = Q.get(q)
        if not r or not horde_ok(q) or (r.get("level") or 60) < lo or not (q in starts or export_who(q, "A")):
            continue
        title = (r.get("title") or "").lower()
        if title in seen_titles:
            continue  # one version of each quest
        seen_titles.add(title)
        out.append(q)
    return out


def strip(steps):
    for s in steps:
        s.pop("_world", None)
    return steps


def build_dungeon(d):
    qs = dungeon_quests(d)
    if not qs:
        warn("%s: no quests for the Horde" % d["name"])
        return None
    gate, gate_note = entrance_of(d)
    start_world = None
    if gate and gate["world"]:
        start_world = (gate["world"][0],) + START.get(gate["world"][0], gate["world"][1:])
    placed = set()
    pickup_groups, inside_a, later, later_ids = [], [], [], set()
    # a dungeon quest that leads to another of them is done on the way, in that one's chain
    lead_ins = {p for q in qs for p in chain(q) if p != q}
    for q in qs:
        if q in lead_ins:
            continue
        loc, who = giver(q, "A")
        before = [p for p in chain(q) if p != q]
        bad = [p for p in before if not horde_ok(p) or not giver(p, "A")[0] or giver(p, "A")[0]["inside"]
               or (giver(p, "A")[1] or ("", 0))[0] == "item"]
        if len(before) > MAX_LEAD_IN:
            later.append("%s (after %d quests from %s)" % (Q[q]["title"], len(before), Q[before[0]]["title"]))
            later_ids.add(q)
            continue
        if bad:
            later.append("%s (after %s)" % (Q[q]["title"], Q[bad[0]]["title"]))
            later_ids.add(q)
            continue
        if not loc or loc["inside"] or (who and who[0] == "item"):
            inside_a.append(q)
            continue
        group = []
        for p in before:
            if p not in placed:
                placed.add(p)
                group += quest_steps(p)
        group += quest_steps(q, pick_up_only=True)
        pickup_groups.append(group)
    steps = order_nearest(pickup_groups, start_world)
    # in: go in, pick up what's given inside, do them all, hand in what's handed in inside
    run = [q for q in qs if q not in later_ids and not (q in lead_ins and q in placed)]
    enter = {"t": "D", "dungeonName": d["name"], "text": "go in: %d quest%s" % (len(run), "" if len(run) == 1 else "s")}
    if gate and gate["map"]:
        enter["mapID"], enter["x"], enter["y"] = gate["map"]
        enter["zoneName"] = ZONE_NAMES.get(gate["map"][0])
    notes = [n for n in [gate_note] if n]
    if later:
        notes.append("Later: " + ", ".join(later))
    if notes:
        enter["note"] = "\n".join(notes)
    enter["_world"] = gate and gate["world"]
    steps.append(enter)
    in_run, ordered = set(run), []
    for q in run:
        for p in chain(q):
            if p in in_run and p not in ordered:
                ordered.append(p)
    hand_ins = []

    def inside_spot(st, who=None):
        if not st.get("mapID") and gate and gate["map"]:
            st["mapID"], st["x"], st["y"] = gate["map"]
            st["zoneName"] = ZONE_NAMES.get(gate["map"][0])
        if not st.get("note"):
            st["note"] = "Inside " + d["name"] + ((" - " + who) if who else "")
        st["_world"] = gate and gate["world"]
        return st
    for q in ordered:
        if q in inside_a:
            loc, who = giver(q, "A")
            st = base_step("A", q, None, who, "Starts from " + who_name(who) if who and who[0] == "item" else None)
            steps.append(inside_spot(st, who and who[0] != "item" and ("from " + (who_name(who) or "?"))))
        text = objective_text(q)
        if text:
            c = base_step("C", q, gate, None)
            c["note"] = "In " + d["name"] + ": " + text
            steps.append(c)
        floc, fwho = giver(q, "T")
        t = base_step("T", q, floc, fwho)
        if not floc or floc["inside"]:
            t = base_step("T", q, None, fwho)
            steps.append(inside_spot(t, fwho and ("to " + (who_name(fwho) or "?"))))
        else:
            hand_ins.append([t])
    n_pick = steps.index(enter)
    steps += order_nearest(hand_ins, gate and gate["world"])
    n_out = len(steps) - sum(1 for g in hand_ins)
    for n, st in enumerate(steps):
        st["section"] = "Pick up the quests" if n < n_pick else ("In " + d["name"] if n < n_out else "Hand them in")
    levels = sorted(Q[q].get("level") or d["min"] for q in run) or [d["min"]]
    level = d.get("guideLevel") or max(d["min"] + 1, min(d["max"] - 3, levels[len(levels) // 2] - 1))
    return {"kind": "dungeon", "dungeon": d["key"], "name": d["name"], "min": d["min"], "max": d["max"],
            "level": level, "questIds": run, "steps": strip(steps)}


def build_attunement(key, name, desc, finals, home):
    groups, placed = [], set()
    for f in finals:
        if not horde_ok(f):
            warn("%s: quest %d isn't for the Horde" % (name, f))
            return None
        group = []
        for q in chain(f):
            if q not in placed:
                placed.add(q)
                group += quest_steps(q)
        groups.append(group)
    # each quest's steps follow the one before it in the chain: one list, walked in order
    steps = [s for g in groups for s in g]
    for st in steps:
        st["section"] = name
    lv = [Q[q].get("min_level") or Q[q].get("level") or 1 for q in placed]
    return {"kind": "attune", "name": name, "desc": desc, "level": min(lv) if lv else 60, "questIds": finals,
            "steps": strip(steps)}


guides = {}
done_brs = False
for d in dungeon_entries():
    if d.get("faction") == "A":
        continue
    if d["key"] in ("lbrs", "ubrs"):
        if done_brs:
            continue
        done_brs = True
        d = dict(d, key="brs", name="Blackrock Spire", min=55, max=60, guideLevel=None)
    g = build_dungeon(d)
    if g:
        guides["dungeon:" + d["key"]] = g
for key, name, desc, finals, home in ATTUNEMENTS:
    g = build_attunement(key, name, desc, finals, home)
    if g:
        guides["attune:" + key] = g

total = 0
for k, g in guides.items():
    total += len(g["steps"])
    print("%-18s %-28s %3d steps  %2d quests" % (k, g["name"], len(g["steps"]), len(g["questIds"])))
print("%d guides, %d steps" % (len(guides), total))
for w in warnings:
    print("warning:", w)


# ---------------------------------------------------------------- Lua
def lua(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int,)):
        return str(v)
    if isinstance(v, float):
        return ("%.2f" % v).rstrip("0").rstrip(".")
    if isinstance(v, str):
        return '"' + v.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'
    if isinstance(v, list):
        return "{" + ", ".join(lua(x) for x in v) + "}"
    if isinstance(v, dict):
        return "{" + ", ".join("%s=%s" % (k, lua(x)) for k, x in v.items() if x is not None) + "}"
    raise TypeError(v)


STEP_ORDER = ["t", "q", "name", "level", "foreverOnly", "dungeonName", "text", "mapID", "x", "y", "zoneName",
              "target", "note", "races", "classes", "section"]

if WRITE:
    out = ["-- Side guides for the Horde: each dungeon's quests (pick them up, with the quests they",
           "-- need first; go in; do them; hand them in) and each attunement or key, step by step.",
           "-- Quest, NPC, object, item and spawn data from forever-db (github.com/fitzforge/polestar,",
           "-- forever-db/), GPL-3.0. Built by Tests/side_guides_import.py - don't edit by hand.",
           "-- Steps are in the levelling route's format (GuideData.lua); mapID/x/y are where to go.",
           "local _, ns = ...",
           "ns.SideGuides = {"]
    for key in sorted(guides, key=lambda k: (guides[k]["kind"] != "dungeon", guides[k].get("min") or guides[k]["level"], k)):
        g = guides[key]
        head = {k: g[k] for k in ("kind", "dungeon", "name", "desc", "min", "max", "level", "questIds") if k in g}
        out.append("  [%s] = { %s," % (lua(key), lua(head)[1:-1]))
        out.append("    steps = {")
        for n, s in enumerate(g["steps"], 1):
            ordered = {k: s[k] for k in STEP_ORDER if k in s}
            out.append("      %s, -- %d" % (lua(ordered), n))
        out.append("    },")
        out.append("  },")
    out.append("}")
    with open(OUT, "w", encoding="utf-8", newline="") as f:
        f.write("\n".join(out) + "\n")
    print("wrote", OUT)
