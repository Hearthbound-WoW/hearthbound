local ADDON_NAME, ns = ...

-- Completed quests in the game's own quest log, the list beside the world map: after
-- your quests, a "Completed" header with each quest in your log that's done and ready
-- to hand in, and who takes it, under the continent it's handed in on (yours first). Click one to open it in the log, right-click to mark
-- where it's handed in. The log's search box narrows it as it does the rest.
--
-- The game builds the list (QuestLogQuests_Update) and lays out whatever is in it by
-- layoutIndex, so these rows go in after its own. They leave the list for a fight and
-- come back after it: in combat the list is the game's alone.

local format = string.format
local Safe = ns.Safe

local BASE = 100000 -- a layoutIndex past any the game gives its own rows

local OTHER = "Elsewhere" -- handed in somewhere Hearthbound doesn't know
local CONTINENT = Enum and Enum.UIMapType and type(Enum.UIMapType.Continent) == "number" and Enum.UIMapType.Continent or 2

local headerFrame
local rowPool, labelPool = {}, {}
local shown = {} -- the frames in the list now, in order
local hooked

local function Contents()
    return QuestScrollFrame and QuestScrollFrame.Contents
end

local function SearchText()
    local box = QuestScrollFrame and QuestScrollFrame.SearchBox
    local text = box and box.GetText and box:GetText()
    return type(text) == "string" and strtrim(text):lower() or ""
end

local function Ready(questID)
    if C_QuestLog.ReadyForTurnIn and Safe(C_QuestLog.ReadyForTurnIn, questID) == true then return true end
    if C_QuestLog.IsComplete and Safe(C_QuestLog.IsComplete, questID) == true then return true end
    return ns.QuestHasNoObjectives and ns.QuestHasNoObjectives(questID) or false
end

-- the quests in your log ready to hand in, in the log's order: { id, title, level, zone }
local function ReadyQuests(search)
    local out = {}
    if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then return out end
    local zone
    for i = 1, Safe(C_QuestLog.GetNumQuestLogEntries) or 0 do
        local info = Safe(C_QuestLog.GetInfo, i)
        if info then
            if info.isHeader then
                zone = info.title
            elseif info.questID and info.questID > 0 and not info.isHidden and Ready(info.questID) then
                local title = info.title or ("Quest #" .. info.questID)
                if search == "" or title:lower():find(search, 1, true) then
                    out[#out + 1] = { id = info.questID, title = title, level = info.level, zone = zone }
                end
            end
        end
    end
    return out
end

-- who takes it and where: { giver, mapID, x, y } or nil
local function HandIn(q)
    if not ns.QuestieFinish then return nil end
    local ok, where = pcall(ns.QuestieFinish, q.title, q.id)
    return ok and type(where) == "table" and where or nil
end

local function MapName(mapID)
    local info = mapID and C_Map and C_Map.GetMapInfo and Safe(C_Map.GetMapInfo, mapID)
    return info and info.name or nil
end

-- the continent a map is on (Kalimdor, Eastern Kingdoms...), as the game's maps say
local continentOf = {}
local function Continent(mapID)
    if not mapID then return nil end
    if continentOf[mapID] ~= nil then return continentOf[mapID] or nil end
    local name, id = false, mapID
    for _ = 1, 8 do
        local info = C_Map and C_Map.GetMapInfo and Safe(C_Map.GetMapInfo, id)
        if type(info) ~= "table" then break end
        if info.mapType == CONTINENT then
            name = info.name or false
            break
        end
        id = info.parentMapID
        if not id or id == 0 then break end
    end
    continentOf[mapID] = name
    return name or nil
end

-- the quests by continent, each in the log's order; the one you're on first, then A to Z
local function ByContinent(quests)
    local groups, byName = {}, {}
    for _, q in ipairs(quests) do
        local name = Continent(q.where and q.where.mapID) or OTHER
        local g = byName[name]
        if not g then
            g = { name = name, quests = {} }
            byName[name] = g
            groups[#groups + 1] = g
        end
        g.quests[#g.quests + 1] = q
    end
    local here = C_Map and C_Map.GetBestMapForUnit and Continent(Safe(C_Map.GetBestMapForUnit, "player"))
    local function Rank(g) return g.name == here and 0 or g.name == OTHER and 2 or 1 end
    table.sort(groups, function(a, b)
        local ra, rb = Rank(a), Rank(b)
        if ra ~= rb then return ra < rb end
        return a.name < b.name
    end)
    return groups
end

---------------------------------------------------------------------------
-- The rows
---------------------------------------------------------------------------
local Relayout -- below

local function Header(parent)
    if headerFrame then return headerFrame end
    -- the look of the log's own zone headers
    local ok, f = pcall(CreateFrame, "Button", nil, parent, "ListHeaderVisualTemplate")
    if not ok or not f then f = CreateFrame("Button", nil, parent) end
    f.templated = type(f.ButtonText) == "table" and type(f.CollapseButton) == "table"
    f:SetSize(289, 22)
    f.leftPadding = 9
    if f.templated then
        f:CheckHighlightTitle(false) -- (grey, white under the mouse, as the log's own)
    else
        f.ButtonText = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLeft")
        f.ButtonText:SetPoint("LEFT", 8, 0)
    end
    f:SetScript("OnClick", function()
        ns.cdb.questLogReadyClosed = not ns.cdb.questLogReadyClosed or nil
        Relayout()
    end)
    f:SetScript("OnEnter", function(self)
        if self.templated then self:CheckHighlightTitle(true) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText("Completed", 1, 0.82, 0)
        GameTooltip:AddLine("The quests in your log that are done: ready to hand in.", 1, 1, 1, true)
        GameTooltip:AddLine("Hearthbound settings: Questing turns this off.", 0.6, 0.6, 0.6, true)
        GameTooltip:Show()
    end)
    f:SetScript("OnLeave", function(self)
        if self.templated then self:CheckHighlightTitle(false) end
        GameTooltip:Hide()
    end)
    headerFrame = f
    return f
end

local function SetHeader(f, text, collapsed)
    if f.templated then
        f:SetHeaderText(text)
        f.CollapseButton:UpdateCollapsedState(collapsed)
    else
        f.ButtonText:SetText((collapsed and "+ " or "- ") .. text)
    end
end

local function ShowTip(row)
    local q = row.q
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:SetText(q.title, 1, 0.82, 0)
    GameTooltip:AddLine("Ready to hand in", 0.25, 0.75, 0.25)
    if q.zone then GameTooltip:AddDoubleLine("In your log under", q.zone, 0.6, 0.6, 0.6, 1, 1, 1) end
    local where = row.where
    if where then
        local place = MapName(where.mapID)
        GameTooltip:AddDoubleLine("Hand in to", (where.giver or "?") .. (place and (", " .. place) or ""), 0.6, 0.6, 0.6, 1, 1, 1)
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine("Click: open it in the quest log", 1, 0.82, 0)
    if where and where.mapID then GameTooltip:AddLine("Right-click: mark where to hand it in", 1, 0.82, 0) end
    GameTooltip:Show()
end

local function Row(parent, n)
    local f = rowPool[n]
    if f then return f end
    f = CreateFrame("Button", nil, parent)
    f:SetSize(280, 16)
    f.leftPadding = 4
    f:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    f.text = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLeft")
    f.text:SetPoint("LEFT", 31, 0)
    f.text:SetPoint("RIGHT", -4, 0)
    f.text:SetWordWrap(false)
    local hl = f:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.06)
    f:SetScript("OnEnter", function(self)
        self.text:SetTextColor(1, 1, 1)
        ShowTip(self)
    end)
    f:SetScript("OnLeave", function(self)
        self.text:SetTextColor(0.75, 0.61, 0)
        GameTooltip:Hide()
    end)
    f:SetScript("OnClick", function(self, button)
        local q, where = self.q, self.where
        if button == "RightButton" then
            if where and where.mapID and ns.SetWaypoint then
                ns.SetWaypoint(where.mapID, where.x, where.y, (where.giver or q.title) .. " (hand in)")
            else
                ns.Print("Hearthbound doesn't know where " .. q.title .. " is handed in.")
            end
        elseif type(_G.QuestMapFrame_ShowQuestDetails) == "function" and not InCombatLockdown() then
            QuestMapFrame_ShowQuestDetails(q.id)
        end
    end)
    rowPool[n] = f
    return f
end

-- a continent's name over its quests
local function Label(parent, n)
    local f = labelPool[n]
    if f then return f end
    f = CreateFrame("Frame", nil, parent)
    f:SetSize(280, 16)
    f.leftPadding = 16
    f.label = f:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    f.label:SetPoint("LEFT", 2, 0)
    f.label:SetTextColor(0.62, 0.62, 0.62)
    labelPool[n] = f
    return f
end

---------------------------------------------------------------------------
-- Into the list
---------------------------------------------------------------------------
local function Clear()
    for _, f in ipairs(shown) do
        f.layoutIndex = nil
        f:Hide()
    end
    wipe(shown)
end

local function Put(f, top)
    shown[#shown + 1] = f
    f.layoutIndex = BASE + #shown
    f.topPadding = top or 0
    f:Show()
end

-- the rows for what's there now: true if any are in the list
local function Build()
    Clear()
    local contents = Contents()
    if not (contents and ns.db and ns.db.questLogDone and ns.cdb) then return false end
    if InCombatLockdown() then return false end
    local quests = ReadyQuests(SearchText())
    if #quests == 0 then return false end
    local closed = ns.cdb.questLogReadyClosed and true or false
    local header = Header(contents)
    SetHeader(header, format("Completed (%d)", #quests), closed)
    Put(header, 8)
    if closed then return true end
    for _, q in ipairs(quests) do q.where = HandIn(q) end
    local n = 0
    for c, g in ipairs(ByContinent(quests)) do
        local label = Label(contents, c)
        label.label:SetText(g.name)
        Put(label, c == 1 and 2 or 4)
        for _, q in ipairs(g.quests) do
            n = n + 1
            local row = Row(contents, n)
            row.q, row.where = q, q.where
            local level = q.level and q.level > 0 and format("[%d] ", q.level) or ""
            local giver = q.where and q.where.giver and format("  |cff9d9d9d%s|r", q.where.giver) or ""
            row.text:SetText(level .. q.title .. giver)
            row.text:SetTextColor(0.75, 0.61, 0)
            Put(row)
        end
    end
    return true
end

-- after the game built its list: ours after it
local function AfterUpdate()
    local had = #shown > 0
    local any = Build()
    local contents = Contents()
    if (any or had) and contents and contents.Layout then contents:Layout() end
end

-- something of ours changed (opened, closed, a setting): laid out again, if you can see it
Relayout = function()
    if QuestScrollFrame and QuestScrollFrame.IsVisible and QuestScrollFrame:IsVisible() then AfterUpdate() end
end

local pending
function ns.RefreshQuestLogReady()
    if pending or not hooked then return end
    pending = true
    C_Timer.After(0, function()
        pending = false
        Relayout()
    end)
end

local function Hook()
    if hooked then return true end
    if type(_G.QuestLogQuests_Update) ~= "function" or not Contents() then return false end
    hooksecurefunc("QuestLogQuests_Update", AfterUpdate)
    hooked = true
    return true
end

ns.On("PLAYER_LOGIN", function()
    if not Hook() then
        ns.On("ADDON_LOADED", function() Hook() end)
    end
end)
-- out of the list for a fight, back after it
ns.On("PLAYER_REGEN_DISABLED", function()
    if #shown == 0 then return end
    Clear()
    local contents = Contents()
    if contents and contents.Layout then contents:Layout() end
end)
ns.On("PLAYER_REGEN_ENABLED", function() ns.RefreshQuestLogReady() end)
table.insert(ns.refreshers, function() ns.RefreshQuestLogReady() end)
