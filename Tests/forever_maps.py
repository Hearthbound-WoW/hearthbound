# Forever's zone maps, shared by the importers: which uiMap a world position
# (forever-db's spawn yards) is on, and back again.
import math

UIMAPS = []  # forever-db's ui_map rows (not the continents): load() fills it


def load(rows):
    UIMAPS[:] = [r for r in rows("ui_map") if r["ui_map"] not in (1414, 1415)]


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
