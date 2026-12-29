# Hearthbound's own quest database (QuestDBData.lua, read by QuestDB.lua) and the
# map pins drawn from it (QuestPins.lua):
#   - the data loads in the game's Lua 5.1 and stays a few megabytes
#   - fields come back in the shapes the rest of the addon reads
#   - with no other addon around, the quest lookups work: givers, hand-ins,
#     chains, dungeon entrances, the dungeons' quests, XP
#   - "!" and "?" pins go on the world map's canvas at the right spot, the same
#     size on screen however far it's zoomed; on the minimap at the right offset
#     from you (turning with you when the minimap rotates), and not past its edge
#   - hovering a pin lists its quests with their level
# Run: python Tests/quest_db_tests.py
import math
import os
import sys

import lupa.lua51
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
FILES = [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


# ---------------------------------------------------------------------------
# 1. the data on its own, in the game's Lua
# ---------------------------------------------------------------------------
L51 = lupa.lua51.LuaRuntime(unpack_returned_tuples=True)
L51.execute('collectgarbage() collectgarbage() BASE = collectgarbage("count")')
loaded = L51.eval("""function(data, reader)
    local ns = {}
    local f, err = loadstring(data, "QuestDBData.lua")
    if not f then return false, err end
    f("Hearthbound", ns)
    local g, err2 = loadstring(reader, "QuestDB.lua")
    if not g then return false, err2 end
    g("Hearthbound", ns)
    DB = ns.QuestDB
    f, g = nil, nil
    collectgarbage() collectgarbage()
    return true, collectgarbage("count") - BASE
end""")(open(os.path.join(ADDON, "QuestDBData.lua"), encoding="utf-8").read(),
         open(os.path.join(ADDON, "QuestDB.lua"), encoding="utf-8").read())
ok, kb = loaded
check("the database loads in Lua 5.1 (the game's)", ok, kb)
check("...and keeps under 8 MB once loaded", ok and kb < 8 * 1024, "%s KB" % kb)
DB = L51.globals().DB
get = L51.eval("function(t, id, f) return DB[t].Get(id, f) end")
check("a quest's name, level and required level", (get("Quest", 7, "name"), get("Quest", 7, "questLevel"),
      get("Quest", 7, "requiredLevel")) == ("Kobold Camp Cleanup", 2, 1))
started = get("Quest", 7, "startedBy")
check("who starts it: { npcs, objects, items }", started and started[1] and started[1][1] == 197 and started[2] is None)
check("what comes first", list((get("Quest", 7, "preQuestSingle") or {}).values()) == [783])
obj = get("Quest", 7, "objectives")
check("objectives: mobs as { id }", obj and obj[1][1][1] == 6)
item_start = get("Quest", 2, "startedBy")
check("a quest an item starts", item_start and item_start[3][1] == 16305)
spawns = get("Npc", 197, "spawns")
check("spawns are filed under the zone's map (negative) with Forever's coordinates",
      spawns and spawns[-1429] and abs(spawns[-1429][1][1] - 48.9) < 0.11, spawns and dict(spawns))
check("who an NPC's friendly to", (get("Npc", 197, "friendlyToFaction"), get("Npc", 3188, "friendlyToFaction")) == ("A", "H"))
check("a field it doesn't have is nil", get("Npc", 197, "npcFlags") is None and get("Quest", 7, "nope") is None)
check("an unknown ID is nil", get("Quest", 999999, "name") is None)
check("IDs by name", list(L51.eval('function() return DB.Npc.IdsByName("Master Gadrin") end')().values()) == [3188])
all_ids = L51.eval("function() return #DB.Quest.GetAllIds() end")()
check("every quest listed", all_ids > 5000, all_ids)
row = L51.eval('function() return DB.Npc.GetAll(197, { "name", "zoneID", "questStarts" }) end')()
check("GetAll: several fields at once", row[1] == "Marshal McBride" and row[2] == -1429 and 7 in list(row[3].values()))
check("a dungeon boss is filed under its dungeon", get("Npc", 11518, "zoneID") == 2437)
check("quest XP", L51.eval('function() return DB.Support.Get("QuestXP").db[7][2] end')() == 170)

# ---------------------------------------------------------------------------
# 2. the whole addon, with nothing else installed
# ---------------------------------------------------------------------------
L = LuaRuntime(unpack_returned_tuples=True)
L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
L.execute("""
-- record where frames are put and what tooltips say
local Obj
do
    local index = getmetatable(UIParent).__index
    local i = 1
    while true do
        local name, v = debug.getupvalue(index, i)
        if not name then break end
        if name == "Obj" then Obj = v end
        i = i + 1
    end
end
function Obj:SetPoint(...) self._point = { ... } end
function Obj:ClearAllPoints() self._point = nil end
function Obj:AddLine(text, r, g, b) self._lines = self._lines or {} table.insert(self._lines, text) end
function Obj:SetOwner() self._lines = {} end
P = { cvar = {}, facing = 0, indoors = false }
GetCVar = function(k) return P.cvar[k] or "0" end
GetPlayerFacing = function() return P.facing end
IsIndoors = function() return P.indoors end
UnitLevel = function() return 10 end
UnitRace = function() return "Human", "Human", 1 end
UnitFactionGroup = function() return "Alliance", "Alliance" end
""")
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
L.execute("MOCK.RunTimers()")

check("no other quest addon: the quest database is there",
      L.eval('rawget(_G, "LibQuestieDB") == nil and rawget(_G, "Questie") == nil') and ns.QuestieAvailable())
info = ns.QuestieQuestInfo(7)
check("a quest's giver and where they stand", info and info.start and info.start.giver == "Marshal McBride"
      and info.start.mapID == 1429 and abs(info.start.x - 48.9) < 0.11, info and info.start and dict(info.start))
finish = ns.QuestieFinish(None, 7)
check("where it's handed in", finish and finish.giver == "Marshal McBride" and finish.mapID == 1429)
chain = ns.QuestieChain(7)
check("the quests before it", chain and any(c.id == 783 for c in chain.values()), chain and [c.id for c in chain.values()])
entrance = ns.QuestieEntrance("rfc")
check("a dungeon's entrance", entrance and entrance.mapID == 1454, entrance and dict(entrance))
check("quest XP", ns.QuestieXP(7) == 170)
check("the grind spots' key for a zone map", ns.AreaForMap(1411) == -1411)
ids = L.eval("""function(ns)
    local ids
    for round = 1, 50 do
        ids = ns.QuestieDungeonQuestIds("wc")
        if ids then break end
        MOCK.RunTimers()
    end
    return ids
end""")(ns)
check("a dungeon's quests, read in the background", ids and 1486 in list(ids.values()), ids and list(ids.values())[:10])
check("the status line names no other addon", "Quest database" in ns.QuestieStatus() and "Questie" not in ns.QuestieStatus(),
      ns.QuestieStatus())
check("no errors so far", len(G.MOCK.errors) == 0, list(G.MOCK.errors.values())[:3])

# ---------------------------------------------------------------------------
# 3. pins
# ---------------------------------------------------------------------------
# a world where 1 map percent is 10 yards, east is +x and south is +y
L.eval("""function(ns)
    ns.db.questPins = true
    ns.WorldPos = function(mapID, x, y) return mapID == 1429 and 0 or 1, x * 10, y * 10 end
    ns.PlayerWorldPos = function() return 1, 500, 500 end
    ns.openQuests = { { id = 7, title = "Kobold Camp Cleanup", level = 2, complete = true } }
    ns.AvailableQuests = function()
        return {
            { id = 1, title = "Near Quest", level = 10, giver = "Neighbour", mapID = 1411, x = 52, y = 50 },
            { id = 2, title = "North Quest", level = 11, giver = "Northerner", mapID = 1411, x = 50, y = 48 },
            { id = 3, title = "Far Quest", level = 10, giver = "Faraway", mapID = 1411, x = 90, y = 90 },
            { id = 4, title = "Grey Quest", level = 1, giver = "Old Timer", mapID = 1411, x = 51, y = 51 },
        }
    end
    -- the world map, showing Durotar, zoomed in 2x
    CANVAS = MOCK.New("Frame", WorldMapFrame)
    CANVAS:SetSize(1000, 600)
    WorldMapFrame.GetCanvas = function() return CANVAS end
    WorldMapFrame.GetMapID = function() return 1411 end
    WorldMapFrame.ScrollContainer = { GetCanvasScale = function() return 2 end }
    -- (zoomed in 2x: the canvas is drawn at twice the map window's scale)
    WorldMapFrame.GetEffectiveScale = function() return 0.8 end
    CANVAS.GetEffectiveScale = function() return 1.6 end
    C_Map.GetMapInfo = function(id) return { name = "Durotar", mapType = 3 } end
    Minimap:SetSize(140, 140)
    ns.RefreshQuestPins()
end""")(ns)


shown_on = L.eval("""function(parent)
    local out = {}
    for _, f in ipairs(MOCK.frames) do
        if f._parent == parent and f._shown and f.group and f._point then out[#out + 1] = f end
    end
    return out
end""")


def pins(parent):
    return list(shown_on(parent).values())


world = pins(G.CANVAS)
givers = sorted(str(p.group.giver) for p in world)
check("world map: a pin per giver worth doing (not grey ones, not other maps)",
      givers == ["Faraway", "Neighbour", "Northerner"], givers)
near = next((p for p in world if p.group.giver == "Neighbour"), None)
pt = near and near._point
check("...at its spot on the canvas, sized back to the same size on screen",
      near and abs(near._scale - 0.5) < 1e-9 and L.eval("function(a) return a == CANVAS end")(pt[2]) and pt[3] == "TOPLEFT"
      and abs(pt[4] - 0.52 * 1000 / 0.5) < 1e-6 and abs(pt[5] + 0.50 * 600 / 0.5) < 1e-6, pt and list(pt.values()))
check("...a \"!\"", near and "AvailableQuestIcon" in str(near.icon._texture))

tip = L.eval("""function(pin)
    pin._scripts.OnEnter(pin)
    return GameTooltip._text, GameTooltip._lines
end""")
text, lines = tip(near)
check("hover: who it is and each quest with its level", text == "Neighbour" and "[10] Near Quest" in list(lines.values()),
      (text, lines and list(lines.values())))

# the hand-in: "?" where Marshal McBride stands, on Elwynn's map
L.eval("""function(ns)
    WorldMapFrame.GetMapID = function() return 1429 end
    ns.LayoutQuestPinsWorld()
end""")(ns)
world = pins(G.CANVAS)
turnin = world[0] if len(world) == 1 else None
check("another map: only its own pins", len(world) == 1 and turnin.group.giver == "Marshal McBride", [str(p.group.giver) for p in world])
check("...a \"?\" for a quest ready to hand in", turnin and "ActiveQuestIcon" in str(turnin.icon._texture))
text, lines = tip(turnin) if turnin else (None, None)
check("...hover says so, with its level", lines and "[2] Kobold Camp Cleanup - ready to hand in" in list(lines.values()),
      lines and list(lines.values()))

L.eval("""function(ns)
    C_Map.GetMapInfo = function(id) return { name = "Kalimdor", mapType = 2 } end
    ns.LayoutQuestPinsWorld()
end""")(ns)
check("a continent map: no pins (too many to read)", len(pins(G.CANVAS)) == 0)

# OpenMap's stitched map over that continent: placed through its API, above its art and icons
L.eval("""function(ns)
    OM = { callbacks = {} }
    OpenMapAPI = {
        IsStitched = function() return true end,
        ArtTopLevel = function() return 3000 end,
        -- its world: map percent / 10, Durotar half a world to the right; the map under the view: twice that
        WorldFromMap = function(m, x, y) return x / 10 + (m == 1411 and 0.5 or 0), y / 10 end,
        MapFromWorld = function(host, u, v) OM.host = host return (u - 0.5) * 2, v * 2 end,
        RegisterCallback = function(owner, event, fn) OM.callbacks[event] = fn end,
    }
    WorldMapFrame.GetPinFrameLevelsManager = function()
        return { GetValidFrameLevel = function(_, name) if name == "PIN_FRAME_LEVEL_OPENMAP_ICONS" then return 3100 end end }
    end
    ns.LayoutQuestPinsWorld()
end""")(ns)
stitched = {str(p.group.giver): p for p in pins(G.CANVAS)}
n = stitched.get("Neighbour")
check("OpenMap's stitched map: pins show over its continent", n is not None and "Marshal McBride" in stitched, list(stitched))
check("...placed through its API on the map under the view",
      n and abs(n._point[4] - 0.104 * 1000 / 0.5) < 1e-6 and abs(n._point[5] + 0.1 * 600 / 0.5) < 1e-6 and G.OM.host == 1429,
      n and list(n._point.values()))
check("...above its art and its own icons", n and n._level >= 3106, n and n._level)
check("...and redrawn when it switches or its view moves",
      G.OM.callbacks["OpenMap_StitchedChanged"] is not None and G.OM.callbacks["OpenMap_ViewChanged"] is not None)
# its map still being put together when it opens (nothing can be placed yet), ready a moment later
tick_map = L.eval("""function(seconds)
    for _, f in ipairs(MOCK.frames) do
        if f._parent == WorldMapFrame and f._scripts.OnUpdate then f._scripts.OnUpdate(f, seconds) end
    end
end""")
L.eval("""function(ns)
    local real = OpenMapAPI.WorldFromMap
    OM.built = false
    OpenMapAPI.WorldFromMap = function(...) if OM.built then return real(...) end end
    local available = ns.AvailableQuests
    ns.AvailableQuests = function()
        local list = available()
        list[#list + 1] = { id = 5, title = "New Quest", level = 10, giver = "Newcomer", mapID = 1411, x = 55, y = 50 }
        return list
    end
    ns.RefreshQuestPins()
end""")(ns)
check("OpenMap's map not ready yet: nothing placed", len(pins(G.CANVAS)) == 0)
tick_map(0.1)
L.execute("OM.built = true")
tick_map(0.6)
check("...and once it is, the pins come without waiting for the view to move",
      "Newcomer" in [str(p.group.giver) for p in pins(G.CANVAS)], [str(p.group.giver) for p in pins(G.CANVAS)])
L.eval("""function()
    local real = OpenMapAPI.MapFromWorld
    OpenMapAPI.MapFromWorld = function(host, u, v) OM.host = host return real(host, u, v) end
    WorldMapFrame.GetMapID = function() return 1411 end
end""")()
tick_map(0.01)
check("the map under its view changes: laid out again on the new one", G.OM.host == 1411, G.OM.host)

L.eval("""function(ns)
    OpenMapAPI.IsStitched = function() return false end
    OM.callbacks["OpenMap_StitchedChanged"](false)
end""")(ns)
check("OpenMap showing the game's own map: back to the usual rules (a continent: none)",
      len(pins(G.CANVAS)) == 0)
L.execute("OpenMapAPI = nil; WorldMapFrame.GetPinFrameLevelsManager = nil")

# minimap: 140 wide, zoomed out (466.67 yards across): 0.3 pixels a yard
L.execute("MOCK.RunTimers()")
ns.LayoutQuestPinsMinimap()
check("minimap: none as it comes (the game marks the quest givers there itself, and they doubled)",
      ns.db.questPinsMinimap is False and not pins(G.Minimap), len(pins(G.Minimap)))
ns.db.questPinsMinimap = True
ns.LayoutQuestPinsMinimap()
mini = {str(p.group.giver): p for p in pins(G.Minimap)}
per = 70 / (466 + 2 / 3) * 2
n = mini.get("Neighbour")
check("minimap: a giver 20 yards east is to the right", n and abs(n._point[4] - 20 * per) < 1e-6 and abs(n._point[5]) < 1e-6,
      n and list(n._point.values()))
north = mini.get("Northerner")
check("...one 20 yards north is up", north and abs(north._point[4]) < 1e-6 and abs(north._point[5] - 20 * per) < 1e-6,
      north and list(north._point.values()))
check("...one past the edge isn't shown", "Faraway" not in mini, list(mini))
check("...nor a hand-in on another continent", "Marshal McBride" not in mini, list(mini))

L.execute('P.cvar.rotateMinimap = "1"; P.facing = math.pi / 2')  # facing west: west is up
ns.LayoutQuestPinsMinimap()
n = {str(p.group.giver): p for p in pins(G.Minimap)}.get("Neighbour")
check("rotating minimap, facing west: east is behind you (down)",
      n and abs(n._point[4]) < 1e-6 and abs(n._point[5] + 20 * per) < 1e-6, n and list(n._point.values()))
L.execute('P.cvar.rotateMinimap = "0"; P.indoors = true')
ns.LayoutQuestPinsMinimap()
n = {str(p.group.giver): p for p in pins(G.Minimap)}.get("Neighbour")
check("indoors the minimap's closer in (300 yards across)", n and abs(n._point[4] - 20 * 70 / 150) < 1e-6,
      n and list(n._point.values()))
L.execute("P.indoors = false")

L.eval("function(ns) ns.db.questPins = false ns.RefreshQuestPins() end")(ns)
check("turned off: every pin goes", not pins(G.CANVAS) and not pins(G.Minimap))
check("no errors", len(G.MOCK.errors) == 0, list(G.MOCK.errors.values())[:3])

print()
print("ALL PASS" if not fails else "%d FAILED: %s" % (len(fails), fails))
sys.exit(1 if fails else 0)
