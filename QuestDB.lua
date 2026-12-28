local _, ns = ...

-- Hearthbound's own quest database (QuestDBData.lua), read a field at a time.
-- Each row is kept as one string and only the fields asked for are taken
-- apart, so the whole database costs a few megabytes rather than dozens.
--
-- The calls and field names are the ones QuestieLink.lua has always asked
-- for - Get(id, field), GetAll(id, fields), GetAllIds(), IdsByName(name) per
-- type, and Support.Get(name) - so everything that reads quests, NPCs,
-- objects and items goes through QuestieLink unchanged.
--
-- Spawns are { [-uiMap] = { {x, y}, ... } }: keyed by the zone map itself
-- (negative, so they're never mistaken for an area ID), in Forever's own map
-- coordinates.

local data = ns.QuestDBData
if type(data) ~= "table" then return end

local tonumber, type, pairs, ipairs = tonumber, type, pairs, ipairs

local FIELDS = {
    Quest = { "name", "questLevel", "requiredLevel", "requiredRaces", "requiredClasses", "startedBy", "finishedBy",
              "preQuestSingle", "preQuestGroup", "objectives", "triggerEnd", "exclusiveTo", "breadcrumbForQuestId",
              "zoneOrSort", "xp" },
    Npc = { "name", "minLevel", "maxLevel", "rank", "friendlyToFaction", "spawns", "subName", "zoneID",
            "questStarts", "questEnds" },
    Object = { "name", "spawns" },
    Item = { "name", "npcDrops", "objectDrops" },
}
local ROWS = { Quest = data.quest, Npc = data.npc, Object = data.object, Item = data.item }

-- how each field is written down
local TEXT, NUMBER, LIST, LISTS, OBJECTIVES, FLAG, SPAWNS = 1, 2, 3, 4, 5, 6, 7
local KIND = {
    name = TEXT, subName = TEXT, friendlyToFaction = TEXT,
    questLevel = NUMBER, requiredLevel = NUMBER, requiredRaces = NUMBER, requiredClasses = NUMBER,
    breadcrumbForQuestId = NUMBER, zoneOrSort = NUMBER, xp = NUMBER, minLevel = NUMBER, maxLevel = NUMBER,
    rank = NUMBER, zoneID = NUMBER,
    preQuestSingle = LIST, preQuestGroup = LIST, exclusiveTo = LIST, questStarts = LIST, questEnds = LIST,
    npcDrops = LIST, objectDrops = LIST,
    startedBy = LISTS, finishedBy = LISTS, objectives = OBJECTIVES, triggerEnd = FLAG, spawns = SPAWNS,
}

-- "12,34" -> { 12, 34 }; "" -> nil
local function List(text)
    local out
    for n in text:gmatch("%d+") do
        out = out or {}
        out[#out + 1] = tonumber(n)
    end
    return out
end

-- "1,2;;3" -> { {1, 2}, nil, {3} }
local function Lists(text)
    local out, k = {}, 0
    for part in (text .. ";"):gmatch("([^;]*);") do
        k = k + 1
        out[k] = List(part)
    end
    return out
end

-- "1411:05030402..." -> { [-1411] = { {50.3, 40.2}, ... } }
local function Spawns(text)
    local out = {}
    for map, points in text:gmatch("(%d+):(%d*)") do
        local list = {}
        for x, y in points:gmatch("(%d%d%d%d)(%d%d%d%d)") do
            list[#list + 1] = { tonumber(x) / 10, tonumber(y) / 10 }
        end
        out[-tonumber(map)] = list
    end
    return out
end

local function Parse(kind, text)
    if text == nil or text == "" then return nil end
    if kind == TEXT then return text end
    if kind == NUMBER then return tonumber(text) end
    if kind == LIST then return List(text) end
    if kind == LISTS then return Lists(text) end
    if kind == FLAG then return {} end -- (an event to trigger; where isn't known)
    if kind == SPAWNS then return Spawns(text) end
    if kind == OBJECTIVES then
        -- { mobs, objects, items }, each entry { id } like the rest of the addon expects
        local out = Lists(text)
        for k = 1, 3 do
            if out[k] then
                for j, id in ipairs(out[k]) do out[k][j] = { id } end
            end
        end
        return out
    end
end

local NOTHING = {} -- a field that was looked at and is empty

-- how many of the rows last taken apart are kept whatever the garbage collector
-- does: the guide reads the same hundred or so quests every second, and taking
-- them apart again after each clean-up only makes more garbage
local KEEP = { Quest = 400, Npc = 100, Object = 50, Item = 100 }

local function Table(datatype)
    local rows, names = ROWS[datatype], FIELDS[datatype]
    local index = {}
    for i, field in ipairs(names) do index[field] = i end
    -- rows taken apart so far: { raw fields } plus what each parsed to; the
    -- garbage collector may drop any but the last few (they're rebuilt when asked for)
    local split = setmetatable({}, { __mode = "v" })
    local recent, slot, keep = {}, 0, KEEP[datatype] or 50
    local t = {}

    -- one of the last few used: kept (row.at is its place among them)
    local function Keep(row)
        slot = slot % keep + 1
        recent[slot] = row
        row.at = slot
    end

    local function Row(id)
        local row = split[id]
        if row then
            if recent[row.at] ~= row then Keep(row) end -- still used: kept again
            return row
        end
        local text = type(id) == "number" and rows[id]
        if not text then return nil end
        row = { raw = {}, value = {} }
        local k = 0
        for f in (text .. "|"):gmatch("([^|]*)|") do
            k = k + 1
            row.raw[k] = f
        end
        split[id] = row
        Keep(row)
        return row
    end

    local function Value(row, i, field)
        local v = row.value[i]
        if v == nil then
            v = Parse(KIND[field], row.raw[i])
            if v == nil then v = NOTHING end
            row.value[i] = v
        end
        if v == NOTHING then return nil end
        return v
    end

    function t.Get(id, field)
        local i = index[field]
        if not i then return nil end
        local row = Row(id)
        return row and Value(row, i, field)
    end

    function t.GetAll(id, fields)
        local out, row = {}, Row(id)
        if row then
            for k, field in ipairs(fields) do
                local i = index[field]
                if i then out[k] = Value(row, i, field) end
            end
        end
        return out
    end

    local allIds
    function t.GetAllIds()
        if not allIds then
            allIds = {}
            for id in pairs(rows) do allIds[#allIds + 1] = id end
            table.sort(allIds)
        end
        local copy = {}
        for i, id in ipairs(allIds) do copy[i] = id end
        return copy
    end

    -- names -> IDs, built when first asked for (or a slice at a time, from a coroutine)
    local byName
    local function AddName(id, text)
        local name = text:match("^[^|]*")
        local list = byName[name]
        if not list then
            list = {}
            byName[name] = list
        end
        list[#list + 1] = id
    end
    function t.BuildNameIndexAsync(perSlice)
        if byName then return end
        local building, n = {}, 0
        byName = building
        for id, text in pairs(rows) do
            AddName(id, text)
            n = n + 1
            if perSlice and n % perSlice == 0 and coroutine.running() then coroutine.yield() end
        end
    end
    function t.IdsByName(name)
        if not byName then t.BuildNameIndexAsync() end
        return byName[name]
    end

    return t
end

local db = { mapKeyed = true }
for datatype in pairs(FIELDS) do db[datatype] = Table(datatype) end

-- zone tables and quest XP, in the shapes QuestieLink and the bestiary read
local dungeons, mapAreas = {}, {}
for area, d in pairs(data.dungeons or {}) do
    dungeons[area] = { d[1], d[2] or {}, nil, { { -d[3], d[4], d[5] } } }
end
for area, map in pairs(data.areaMaps or {}) do
    if not mapAreas[map] or area < mapAreas[map] then mapAreas[map] = area end
end
local support = {
    ZoneDB = { private = { areaIdToUiMapId = data.areaMaps or {}, uiMapIdToAreaId = mapAreas, dungeons = dungeons } },
    QuestXP = { db = setmetatable({}, { __index = function(_, id)
        local xp = db.Quest.Get(id, "xp")
        return xp and { nil, xp } or nil
    end }) },
}
db.Support = { Get = function(name) return support[name] end }

ns.QuestDB = db
