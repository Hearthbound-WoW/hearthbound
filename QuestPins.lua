local ADDON_NAME, ns = ...

-- Map pins: "!" on the world map (and the minimap, if asked: the game marks
-- the quest givers near you there itself) for quests you can pick up, "?"
-- for quests ready to hand in. Hover one for the quests there (name and
-- level, coloured like the quest log); click it to set a map marker.
--
-- Drawn by this file alone: world map pins sit on the map's canvas (kept the
-- same size on screen however far you zoom, and on OpenMap's stitched map
-- placed through its API, above its art), minimap pins are placed from your
-- position and the minimap's zoom each moment it's shown.

local format = string.format

local ICON_AVAILABLE = "Interface\\GossipFrame\\AvailableQuestIcon"
local ICON_TURNIN = "Interface\\GossipFrame\\ActiveQuestIcon"
local WORLD_SIZE, MINIMAP_SIZE = 16, 13
local MAX_LISTED = 6
local PIN_TINTS = { easy = { 0.45, 1, 0.45 }, normal = { 1, 1, 1 }, hard = { 1, 0.6, 0.3 } }
local DIFF_COLOURS = { impossible = { 1, 0.13, 0.13 }, hard = { 1, 0.5, 0.25 }, normal = { 1, 1, 0 },
                       easy = { 0.25, 0.75, 0.25 }, trivial = { 0.5, 0.5, 0.5 } }
-- the minimap's width in yards at each zoom (0 = furthest out)
local MINIMAP_YARDS = {
    outdoor = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 },
    indoor = { [0] = 300, 240, 180, 120, 80, 50 },
}
local MINIMAP_TICK = 0.05 -- seconds between minimap moves while you walk
local RETRY_SECONDS = 0.5 -- the world map open with no pin placed: try again this often
local ZONE_MAP_TYPE = 3   -- Enum.UIMapType.Zone: zones, cities and smaller maps get pins

local groups = {}         -- what's pinned now
local worldPool, miniPool = {}, {}
local lastSignature
local lastInputs = { at = 0 } -- what the pins were last grouped from
local REGROUP_SECONDS = 30
local refreshQueued = false

local function Safe(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c = pcall(fn, ...)
    if ok then return a, b, c end
end

---------------------------------------------------------------------------
-- Pin frames
---------------------------------------------------------------------------
local function ShowTooltip(self)
    local g = self.group
    if not g then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(g.giver or "Quest", 1, 1, 1)
    local level = UnitLevel("player")
    for i, q in ipairs(g.quests) do
        if i > MAX_LISTED then
            GameTooltip:AddLine(format("+%d more", #g.quests - MAX_LISTED), 0.6, 0.6, 0.6)
            break
        end
        local prefix = q.level and q.level > 0 and format("[%d] ", q.level) or ""
        if q.turnin then
            GameTooltip:AddLine(prefix .. q.title .. " - ready to hand in", 0.25, 1, 0.25)
        else
            local diff = q.level and ns.QuestDifficulty(q.level, level)
            local c = DIFF_COLOURS[diff or "normal"] or DIFF_COLOURS.normal
            local tag = (q.tag == "group" or q.tag == "dungeon") and ("  (" .. q.tag .. ")") or ""
            GameTooltip:AddLine(prefix .. q.title .. tag, c[1], c[2], c[3])
        end
    end
    GameTooltip:AddLine("Click: set a map marker", 0.6, 0.6, 0.6)
    GameTooltip:Show()
end

local function NewPin(parent, size)
    local pin = CreateFrame("Button", nil, parent)
    pin:SetSize(size, size)
    pin.size = size
    pin.icon = pin:CreateTexture(nil, "OVERLAY")
    pin.icon:SetAllPoints()
    pin:SetScript("OnEnter", ShowTooltip)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:SetScript("OnClick", function(self)
        local g = self.group
        if g then ns.SetWaypoint(g.mapID, g.x, g.y, (g.giver or "?") .. " - " .. g.quests[1].title) end
    end)
    pin:Hide()
    return pin
end

local function Acquire(pool, index, parent, size, group)
    local pin = pool[index]
    if not pin then
        pin = NewPin(parent, size)
        pool[index] = pin
    end
    pin.group = group
    pin.icon:SetTexture(group.turnin and ICON_TURNIN or ICON_AVAILABLE)
    -- "!" coloured by difficulty like the quest log: green easy, yellow on level, orange hard
    local tint = not group.turnin and PIN_TINTS[group.diff or "normal"] or PIN_TINTS.normal
    pin.icon:SetVertexColor(tint[1], tint[2], tint[3])
    -- hand-ins a touch bigger: they're the ones to head for
    local grow = group.turnin and 3 or 0
    pin:SetSize(size + grow, size + grow)
    return pin
end

local function HideFrom(pool, first)
    for i = first, #pool do pool[i]:Hide() end
end

---------------------------------------------------------------------------
-- What to pin
---------------------------------------------------------------------------
-- quest givers grouped by spot: { mapID, x, y, giver, turnin, quests = { { title, level, turnin } } }
local DIFF_RANK = { normal = 3, easy = 2, hard = 1 }
local function Groups()
    local out, byKey = {}, {}
    local function Add(mapID, x, y, giver, quest)
        if not (mapID and x and y) then return end
        local key = format("%d:%.1f:%.1f", mapID, x, y)
        local g = byKey[key]
        if not g then
            g = { mapID = mapID, x = x, y = y, giver = giver, quests = {} }
            byKey[key] = g
            out[#out + 1] = g
        end
        g.quests[#g.quests + 1] = quest
        if quest.turnin then g.turnin = true end
        -- the pin takes the colour of the quest nearest your level there
        if quest.diff and (DIFF_RANK[quest.diff] or 0) > (DIFF_RANK[g.diff or ""] or 0) then g.diff = quest.diff end
    end

    -- hand-ins first, so a giver with both shows "?"
    for _, q in ipairs(ns.openQuests or {}) do
        if q.complete then
            local finish = ns.QuestieFinish and ns.QuestieFinish(q.title, q.id)
            if finish then
                Add(finish.mapID, finish.x, finish.y, finish.giver, { title = q.title, level = q.level, turnin = true })
            end
        end
    end
    -- quests to pick up: worth doing at your level (not grey, not red)
    local level = UnitLevel("player")
    for _, e in ipairs(ns.AvailableQuests and ns.AvailableQuests() or {}) do
        local diff = e.level and e.level > 0 and ns.QuestDifficulty(e.level, level)
        if diff ~= "trivial" and diff ~= "impossible" and e.kind ~= "item" then
            Add(e.mapID, e.x, e.y, e.giver, { title = e.title, level = e.level, diff = diff or "normal",
                tag = ns.QuestGroupTag and ns.QuestGroupTag(e.id) })
        end
    end
    return out
end
ns.QuestPinGroups = Groups

---------------------------------------------------------------------------
-- Positions
---------------------------------------------------------------------------
-- A group's world position, worked out once: continent, x, y (yards)
local function World(g)
    if g.continent == nil then
        local continent, wx, wy
        if ns.WorldPos then continent, wx, wy = ns.WorldPos(g.mapID, g.x, g.y) end
        g.continent, g.wx, g.wy = continent or false, wx, wy
    end
    if g.continent then return g.continent, g.wx, g.wy end
end

-- Where a group sits on a map, 0-1 (nil when it isn't on that map)
local function OnMap(g, mapID)
    if g.mapID == mapID then return g.x / 100, g.y / 100 end
    g.onMap = g.onMap or {}
    local cached = g.onMap[mapID]
    if cached == nil then
        cached = false
        local continent, wx, wy = World(g)
        if continent and C_Map.GetMapPosFromWorldPos and CreateVector2D then
            local _, pos = Safe(C_Map.GetMapPosFromWorldPos, continent, CreateVector2D(wx, wy), mapID)
            local x, y
            if pos then x, y = Safe(pos.GetXY, pos) end
            if type(x) == "number" and type(y) == "number" and not ns.IsSecret(x)
                and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
                cached = { x, y }
            end
        end
        g.onMap[mapID] = cached
    end
    if cached then return cached[1], cached[2] end
end
ns.QuestPinOnMap = OnMap

-- Which way is east and which is south in world yards, from a zone map
-- (the game's world axes don't line up with the screen's): two unit vectors
local axes
local function Axes()
    if axes ~= nil then return axes or nil end
    axes = false
    if not ns.WorldPos then return nil end
    local c0, x0, y0 = ns.WorldPos(1411, 50, 50)
    local c1, x1, y1 = ns.WorldPos(1411, 60, 50)
    local c2, x2, y2 = ns.WorldPos(1411, 50, 60)
    if not (c0 and c1 and c2) then
        axes = nil -- not known yet (try again later)
        return nil
    end
    local function Unit(dx, dy)
        local len = math.sqrt(dx * dx + dy * dy)
        if len == 0 then return nil end
        return { dx / len, dy / len }
    end
    local east, south = Unit(x1 - x0, y1 - y0), Unit(x2 - x0, y2 - y0)
    axes = east and south and { east = east, south = south } or false
    return axes or nil
end

-- A spot's offset from you on the minimap, in yards: right, up (nil when it's
-- on another continent or your position isn't known)
local function YardsFromYou(g, continent, px, py)
    local gc, wx, wy = World(g)
    local a = Axes()
    if not (gc and a and gc == continent) then return nil end
    local dx, dy = wx - px, wy - py
    local right = dx * a.east[1] + dy * a.east[2]
    local down = dx * a.south[1] + dy * a.south[2]
    return right, -down
end
ns.QuestPinYardsFromYou = YardsFromYou

---------------------------------------------------------------------------
-- World map
---------------------------------------------------------------------------
local function Canvas()
    local map = rawget(_G, "WorldMapFrame")
    if type(map) ~= "table" then return nil end
    local canvas = Safe(map.GetCanvas, map)
    if type(canvas) ~= "table" then
        local scroll = map.ScrollContainer
        canvas = type(scroll) == "table" and scroll.Child or nil
    end
    return type(canvas) == "table" and canvas or nil, map
end

local function CanvasScale(map)
    local scroll = map and map.ScrollContainer
    local scale = type(scroll) == "table" and Safe(scroll.GetCanvasScale, scroll)
    return type(scale) == "number" and scale > 0 and scale or 1
end

-- The size to draw pins at so they look the same on screen however far the
-- map is zoomed: the map window's own scale over the canvas's (the canvas grows
-- as you zoom in; some map addons scale it themselves)
local function PinScale(map, canvas)
    local mapScale, canvasScale = Safe(map.GetEffectiveScale, map), Safe(canvas.GetEffectiveScale, canvas)
    if type(mapScale) == "number" and type(canvasScale) == "number" and canvasScale > 0 then
        return mapScale / canvasScale
    end
    return 1 / CanvasScale(map)
end

---------------------------------------------------------------------------
-- OpenMap (a seamless world map, every zone stitched together): its art covers
-- the canvas at the level other pins use, and the map under its view is often
-- a continent. While it's showing its stitched map, pins go where its own API
-- says on the map underneath, and above its art and its own icons.
---------------------------------------------------------------------------
local openMapHooked = false
local function OpenMap()
    local api = rawget(_G, "OpenMapAPI")
    if type(api) ~= "table" or not Safe(api.IsStitched) then return nil end
    return api
end

local function HookOpenMap()
    local api = rawget(_G, "OpenMapAPI")
    if openMapHooked or type(api) ~= "table" or type(api.RegisterCallback) ~= "function" then return end
    openMapHooked = true
    -- (its map switching between stitched and the game's own; the map under the view
    -- changing is the world map's own OnMapChanged, hooked below)
    pcall(api.RegisterCallback, ADDON_NAME, "OpenMap_StitchedChanged", function() ns.LayoutQuestPinsWorld() end)
    pcall(api.RegisterCallback, ADDON_NAME, "OpenMap_ViewChanged", function() ns.LayoutQuestPinsWorld() end)
    pcall(api.RegisterCallback, ADDON_NAME, "OpenMap_Showing", function() ns.LayoutQuestPinsWorld() end)
end

-- where a group sits on the canvas of the map under OpenMap's view (0-1 is that
-- map; the view shows past it, so other values are fine too)
local function OnStitched(api, g, host)
    if not g.u then
        -- (nil while its map is still being put together, the first time it opens: asked again next time)
        local u, v = Safe(api.WorldFromMap, g.mapID, g.x / 100, g.y / 100)
        if type(u) ~= "number" or type(v) ~= "number" then return nil end
        g.u, g.v = u, v
    end
    local x, y = Safe(api.MapFromWorld, host, g.u, g.v)
    if type(x) == "number" and type(y) == "number" then return x, y end
end

-- the frame level that shows over the map: OpenMap's art and its own icons
-- (a town's vendors and flight masters) when it's stitched
local OPENMAP_ICON_LEVELS = 6
local function PinLevel(map, canvas, api)
    local level = (canvas:GetFrameLevel() or 0) + 2000
    if api then
        local top = Safe(api.ArtTopLevel)
        if type(top) == "number" then level = math.max(level, top + 2) end
        local levels = Safe(map.GetPinFrameLevelsManager, map)
        local icons = type(levels) == "table" and Safe(levels.GetValidFrameLevel, levels, "PIN_FRAME_LEVEL_OPENMAP_ICONS")
        if type(icons) == "number" then level = math.max(level, icons + OPENMAP_ICON_LEVELS) end
    end
    return level
end

-- what the last layout was for (the map underneath, OpenMap's map or the game's,
-- the pins' size) and how many it placed: the map's watcher lays them out again
-- when any of that changes, and keeps trying while none could be placed
local laidOut, placed = nil, 0
local function LayoutKey(map, canvas)
    return format("%s:%s:%.3f", tostring(Safe(map.GetMapID, map)), OpenMap() and "stitched" or "own", PinScale(map, canvas))
end

local function LayoutWorld()
    HookOpenMap()
    local canvas, map = Canvas()
    if not (canvas and map and map:IsShown()) then return end
    local mapID = map.GetMapID and Safe(map.GetMapID, map)
    local info = mapID and Safe(C_Map.GetMapInfo, mapID)
    local stitched = mapID and OpenMap()
    local used = 0
    if ns.db.questPins and info and (stitched or (info.mapType or ZONE_MAP_TYPE) >= ZONE_MAP_TYPE) then
        local w, h = canvas:GetWidth(), canvas:GetHeight()
        local scale = PinScale(map, canvas)
        local level = PinLevel(map, canvas, stitched)
        for _, g in ipairs(groups) do
            local x, y
            if stitched then x, y = OnStitched(stitched, g, mapID) else x, y = OnMap(g, mapID) end
            if x then
                used = used + 1
                local pin = Acquire(worldPool, used, canvas, WORLD_SIZE, g)
                pin:SetScale(scale)
                pin:SetFrameLevel(level)
                pin:ClearAllPoints()
                pin:SetPoint("CENTER", canvas, "TOPLEFT", x * w / scale, -y * h / scale)
                pin:Show()
            end
        end
    end
    HideFrom(worldPool, used + 1)
    laidOut, placed = LayoutKey(map, canvas), used
end
ns.LayoutQuestPinsWorld = LayoutWorld

---------------------------------------------------------------------------
-- Minimap
---------------------------------------------------------------------------
local function MinimapYards()
    local zoom = Minimap.GetZoom and Minimap:GetZoom() or 0
    local indoors = IsIndoors and IsIndoors()
    local list = indoors and MINIMAP_YARDS.indoor or MINIMAP_YARDS.outdoor
    return list[zoom] or list[0]
end

local function LayoutMinimap()
    local used = 0
    local continent, px, py
    -- (off as it comes: the game marks the quest givers near you on the minimap itself, so ours doubled them)
    if ns.db.questPins and ns.db.questPinsMinimap and #groups > 0 and Minimap and Minimap:IsVisible() and ns.PlayerWorldPos then
        continent, px, py = ns.PlayerWorldPos()
    end
    if continent then
        local radius = Minimap:GetWidth() / 2
        local perYard = radius / (MinimapYards() / 2)
        local facing = GetCVar and GetCVar("rotateMinimap") == "1" and GetPlayerFacing and GetPlayerFacing()
        if facing and ns.IsSecret(facing) then facing = nil end
        local cos, sin = facing and math.cos(facing), facing and math.sin(facing)
        for _, g in ipairs(groups) do
            local right, up = YardsFromYou(g, continent, px, py)
            if right then
                local x, y = right * perYard, up * perYard
                if cos then
                    -- the map turns with you: turn the spot back by your facing
                    x, y = x * cos + y * sin, -x * sin + y * cos
                end
                if x * x + y * y <= radius * radius then
                    used = used + 1
                    local pin = Acquire(miniPool, used, Minimap, MINIMAP_SIZE, g)
                    pin:SetFrameLevel((Minimap:GetFrameLevel() or 0) + 5)
                    pin:ClearAllPoints()
                    pin:SetPoint("CENTER", Minimap, "CENTER", x, y)
                    pin:Show()
                end
            end
        end
    end
    HideFrom(miniPool, used + 1)
end
ns.LayoutQuestPinsMinimap = LayoutMinimap

---------------------------------------------------------------------------
-- Keeping them up to date
---------------------------------------------------------------------------
function ns.RefreshQuestPins()
    if not ns.db.questPins then
        if lastSignature then
            groups = {}
            LayoutWorld()
            LayoutMinimap()
        end
        lastSignature = nil
        return
    end
    -- what the pins are made from: the quests you could take (kept, and made anew
    -- when they change), your level and the finished quests in your log. The same
    -- as last time: nothing to group again (most quest log updates are only a
    -- count going up). Grouped again every half minute all the same, for hand-ins
    -- the database didn't know yet.
    local available = ns.AvailableQuests and ns.AvailableQuests()
    local level = UnitLevel("player")
    local ready, readyHash = 0, 0
    for _, q in ipairs(ns.openQuests or {}) do
        if q.complete then ready, readyHash = ready + 1, (readyHash * 31 + (tonumber(q.id) or 0)) % 2147483647 end
    end
    local inputs = lastInputs
    if lastSignature and inputs.available == available and inputs.level == level and inputs.ready == ready
        and inputs.readyHash == readyHash and GetTime() - inputs.at < REGROUP_SECONDS then
        return
    end
    inputs.available, inputs.level, inputs.ready, inputs.readyHash, inputs.at = available, level, ready, readyHash, GetTime()
    local found = Groups()
    -- skip the redraw when nothing changed
    local parts = {}
    for _, g in ipairs(found) do
        parts[#parts + 1] = format("%d%.1f%.1f%s%d%s", g.mapID, g.x, g.y, g.turnin and "?" or "!", #g.quests, g.diff or "")
    end
    local signature = table.concat(parts, "|")
    if signature == lastSignature then return end
    lastSignature = signature
    groups = found
    LayoutWorld()
    LayoutMinimap()
end

-- many events arrive in bursts; redraw once shortly after
local function QueueRefresh(delay)
    if refreshQueued then return end
    refreshQueued = true
    C_Timer.After(delay or 1, function()
        refreshQueued = false
        ns.RefreshQuestPins()
    end)
end

local function Hook()
    -- the world map: lay the pins out whenever it opens or shows another map,
    -- and resize them as it zooms
    local map = rawget(_G, "WorldMapFrame")
    if map then
        if map.OnMapChanged then hooksecurefunc(map, "OnMapChanged", LayoutWorld) end
        map:HookScript("OnShow", LayoutWorld)
        local watcher = CreateFrame("Frame", nil, map)
        local retry = 0
        watcher:SetScript("OnUpdate", function(_, elapsed)
            if #groups == 0 then return end
            local canvas = Canvas()
            if not canvas then return end
            retry = retry - (elapsed or 0)
            if LayoutKey(map, canvas) ~= laidOut or (placed == 0 and retry <= 0) then
                retry = RETRY_SECONDS
                LayoutWorld()
            end
        end)
    end
    -- the minimap: follow the player
    local mover = CreateFrame("Frame", nil, Minimap)
    local wait = 0
    mover:SetScript("OnUpdate", function(_, elapsed)
        wait = wait - (elapsed or 0)
        if wait > 0 then return end
        wait = MINIMAP_TICK
        if #groups > 0 or miniPool[1] then LayoutMinimap() end
    end)
end

table.insert(ns.inits, function()
    Hook()
    ns.On("QUEST_LOG_UPDATE", function() QueueRefresh(1) end)
    for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "PLAYER_LEVEL_UP" }) do
        ns.On(event, function() QueueRefresh(1) end)
    end
    ns.On("PLAYER_ENTERING_WORLD", function() QueueRefresh(12) end)
    table.insert(ns.refreshers, function() QueueRefresh(0.1) end) -- the setting was changed
end)
