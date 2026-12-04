local ADDON_NAME, ns = ...

-- Nameplates in the addon's style ("Hearthbound plates", a setting): the game's plate
-- art is hidden and a plate of our own is drawn in its place - the way Kui
-- Nameplates and Plater do it - so nothing of the game's look clashes with it.
--   the name line: the level (coloured like quest difficulty, + elite, R rare), then the name
--   the health bar: flat, on the addon's dark panel colour, crisp 1px border, faint sheen,
--     in soft reaction colours (class colours for players); the health on it: the number on
--     the left, the % on the right.
--     In a fight it takes the threat colour (a setting), so aggro shows at a glance
--   the threat bar under it, in a fight: red - you have aggro, yellow - you're losing
--     it (or about to pull it off someone), green - it's on someone else
--   the cast bar under that: the spell's icon and name (gold - you can interrupt it, grey - you can't)
--   your target: a gold border and glow; the other plates dim a little
--   the raid marker left of the bar, over everything; your debuffs in a row above the name
--   line - clear of the level and name, with room left for them when plates stack
--   stacking (a setting): when a lot of mobs are pulled their plates stack, a small
--     gap apart, instead of piling up - click one to target it (the game's own stacking)
-- With it off, the game's plates stay, with just the threat bar under them.
-- "Leave nameplates to the game or another addon" (a setting; switched on once by itself
-- when another nameplate addon is loaded): Hearthbound doesn't touch nameplates at all -
-- no style, no threat bar, no stacking or size changes, and the game's settings back.
-- Enemy players: their class colour (a setting), in a fight too - threat is for mobs.
-- Your unit frames are never touched (the game's red threat glow on them can be hidden).
-- /hb plates test - your target's plate shows each threat colour in turn
-- /hb plates debug - what the addon finds on your target's plate
-- Settings > Look & layout > Enemy nameplates.

local Safe = ns.Safe
local format = string.format
local WHITE = "Interface\\Buttons\\WHITE8X8"

-- threat
local COLOURS = {
    [3] = { 0.90, 0.18, 0.14 }, -- aggro
    [2] = { 1.00, 0.76, 0.16 }, -- losing it
    [1] = { 1.00, 0.76, 0.16 }, -- about to pull it
    [0] = { 0.32, 0.84, 0.34 }, -- no aggro
}
-- the health bar's colours: soft versions of the game's reaction colours
-- (bright and rich, so the filled part stands well clear of the dark empty part)
local REACTION = {
    hostile = { 0.90, 0.22, 0.18 },
    neutral = { 1.00, 0.80, 0.22 },
    friendly = { 0.32, 0.82, 0.34 },
    tapped = { 0.58, 0.58, 0.60 },
}
-- sizes of our plate (set in Settings - see Sizes; these are the defaults)
local W, HP_H = 130, 16
local HIT_W, HIT_H = W + 8, 72 -- the game's (invisible) enemy plate, sized to ours: what a click lands on,
                               -- and what stacked plates are spaced by (debuffs, name line, bar and cast bar)
-- the fonts the plates can use besides the addon's own (Settings)
local PLATE_FONTS = { game = "Fonts\\FRIZQT__.TTF", narrow = "Fonts\\ARIALN.TTF", skurri = "Fonts\\skurri.ttf",
                      morpheus = "Fonts\\MORPHEUS.TTF" }
local RAID_SIZE = 20
local THREAT_H, CAST_H = 2, 10  -- (the threat line runs along the bottom of the health bar)
local SMOOTH = 8                -- how fast the health bar slides to the new value (per second)
local TRAIL_WAIT = 0.25         -- how long the "just lost" chunk waits before draining
local TRAIL_SPEED = 1.6         -- how fast it drains (a share of the bar per second)
local ICON_W, ICON_H = 20, 14 -- one of your debuffs
local DEBUFF_ROOM = 28 -- the row of debuffs above the name (the game's icons are 25 tall): room for it when plates stack
local MAX_DEBUFFS = 6
local TICK = 0.25            -- seconds between threat checks in combat
local DIM = 0.7              -- other plates, while you have a target

local preview = {}           -- unit -> status, while /hb plates test runs

local function On(key) return ns.db and ns.db[key] ~= false end
local function Off() return ns.db and ns.db.platesOff == true end -- (another addon, or the game, has them)
local function Styled() return On("hbPlates") and not Off() end

-- Some clients hide figures from addons ("secret" values: an enemy's health, say).
-- They can go straight into a bar or a text, but any sum or comparison on them
-- is an error - so they're never added up, compared or joined here.
local function Secret(v)
    if ns.IsSecret then return ns.IsSecret(v) end
    return issecretvalue and issecretvalue(v) or false
end

-- call the game, keeping hidden figures (ns.Safe drops them - here they're wanted,
-- to go straight into a bar or a text)
local function Raw(fn, ...)
    if not fn then return nil end
    local ok, a, b, c = pcall(fn, ...)
    if ok then return a, b, c end
end

-- Some of the game's frames are "restricted" or secret in parts (their size, where they hang,
-- whether they show): asking can fail, and comparing a hidden answer is an error. So: ask,
-- and a hidden or failed answer is nil.
local function Ask(obj, method, ...)
    local fn = obj and obj[method]
    if not fn then return nil end
    local ok, v = pcall(fn, obj, ...)
    if not ok or Secret(v) then return nil end
    return v
end

-- where a frame hangs, to put it back later (none, where the game won't say)
local function Points(f)
    local points = {}
    local n = Ask(f, "GetNumPoints")
    for i = 1, type(n) == "number" and n or 0 do
        local p = { pcall(f.GetPoint, f, i) }
        if table.remove(p, 1) then points[#points + 1] = p end
    end
    return points
end

-- run one part of a plate's update; a failure in it doesn't stop the others
local lastError -- the last thing that went wrong on a plate (for /hb plates debug)
local function Try(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
        lastError = tostring(err)
        if ns.db and ns.db.debugPlates then ns.Print("|cff999999plates|r " .. lastError) end
    end
    return ok
end

---------------------------------------------------------------------------
-- Little drawing helpers
---------------------------------------------------------------------------
-- a 1px border just outside a frame
local function Edges(frame, layer)
    local t = {}
    for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
        local e = frame:CreateTexture(nil, layer or "OVERLAY")
        e:SetTexture(WHITE)
        if side == "TOP" or side == "BOTTOM" then
            local y = side == "TOP" and 1 or -1
            e:SetPoint(side .. "LEFT", -1, y)
            e:SetPoint(side .. "RIGHT", 1, y)
            e:SetHeight(1)
        else
            local x = side == "LEFT" and -1 or 1
            e:SetPoint("TOP" .. side, x, 1)
            e:SetPoint("BOTTOM" .. side, x, -1)
            e:SetWidth(1)
        end
        t[#t + 1] = e
    end
    return t
end

local function EdgeColour(edges, r, g, b, a)
    for _, e in ipairs(edges) do e:SetVertexColor(r, g, b, a or 1) end
end

-- a texture fading from alpha a1 to a2 (the newer and the older client API)
local function Fade(tex, orientation, r, g, b, a1, a2)
    if CreateColor and pcall(tex.SetGradient, tex, orientation, CreateColor(r, g, b, a1), CreateColor(r, g, b, a2)) then return end
    if tex.SetGradientAlpha then pcall(tex.SetGradientAlpha, tex, orientation, r, g, b, a1, r, g, b, a2) end
end

local function Text(parent, size, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    ns.SetFont(fs, size, "OUTLINE")
    fs:SetShadowOffset(0, 0)
    return fs
end

-- The plate's size and text, from Settings: the bar's width and height, the name's and the
-- health's text size, and the font
local function Setting(key, lo, hi, default)
    local v = tonumber(ns.db and ns.db[key]) or default
    return math.floor(math.max(lo, math.min(hi, v)) + 0.5)
end

local function Sizes()
    W, HP_H = Setting("plateWidth", 60, 260, 130), Setting("plateHeight", 6, 40, 16)
    HIT_W = W + 8
    HIT_H = 28 + HP_H + math.max(0, Setting("plateNameSize", 6, 20, 9) - 9) + DEBUFF_ROOM -- (72 as it comes)
end

local function PlateFont(fs, size)
    local path = PLATE_FONTS[ns.db and ns.db.plateFont]
    if not (path and pcall(fs.SetFont, fs, path, size, "OUTLINE") and fs:GetFont()) then
        ns.SetFont(fs, size, "OUTLINE")
    end
end

-- a flat bar on the addon's dark panel colour, with a crisp border
local function Bar(parent, h)
    local b = CreateFrame("StatusBar", nil, parent)
    b:SetHeight(h)
    b:SetStatusBarTexture(ns.BAR or WHITE)
    b:SetMinMaxValues(0, 1)
    b:SetValue(1)
    b.back = b:CreateTexture(nil, "BACKGROUND")
    b.back:SetTexture(WHITE)
    b.back:SetAllPoints()
    b.back:SetVertexColor(ns.color.bg[1], ns.color.bg[2], ns.color.bg[3], 0.9)
    b.edges = Edges(b, "BORDER")
    EdgeColour(b.edges, 0, 0, 0, 1)
    return b
end

---------------------------------------------------------------------------
-- The game's plate: its health bar (to line things up with) and its art
---------------------------------------------------------------------------
local function FindStatusBar(frame, depth)
    if not (frame and frame.GetChildren) or depth > 3 then return nil end
    for _, c in ipairs({ frame:GetChildren() }) do
        if c.GetObjectType and c:GetObjectType() == "StatusBar" then return c end
        local found = FindStatusBar(c, depth + 1)
        if found then return found end
    end
end

local function GameFrame(plate)
    return type(plate.UnitFrame) == "table" and plate.UnitFrame or nil
end

local function HealthBar(plate)
    if not plate then return nil end
    if plate.hbBar then return plate.hbBar end
    local function Frame(v) return type(v) == "table" and v.GetObjectType and v or nil end
    local uf = GameFrame(plate)
    local box = uf and type(uf.HealthBarsContainer) == "table" and uf.HealthBarsContainer or nil
    local direct = uf and (Frame(uf.healthBar) or Frame(uf.HealthBar))
    local boxed = box and (Frame(box.healthBar) or Frame(box.HealthBar))
    local bar = direct or boxed or FindStatusBar(uf or plate, 1)
    if bar then
        plate.hbBar = bar
        plate.hbBarFrom = direct and "UnitFrame.healthBar" or (boxed and "UnitFrame.HealthBarsContainer.healthBar") or "a status bar on the plate"
    end
    return bar
end

-- hide the game's plate art (our plate takes its place), or show it again
local function GameArt(plate, shown)
    plate.hbHideArt = not shown
    -- the plate frame, its health bar, and whatever holds the bar (some clients
    -- draw the bar outside the plate frame, so hiding that alone isn't enough)
    local uf = GameFrame(plate)
    local bar = HealthBar(plate)
    local parts = { uf, bar, bar and bar.GetParent and bar:GetParent() ~= plate and bar:GetParent() or nil }
    for _, f in ipairs(parts) do
        if type(f) == "table" and f.SetAlpha and f ~= plate then
            f:SetAlpha(shown and 1 or 0)
            if not f.hbHooked and hooksecurefunc then
                f.hbHooked = true
                -- the game sets their alpha now and then: keep them hidden
                hooksecurefunc(f, "SetAlpha", function(self, a)
                    if plate.hbHideArt and a ~= 0 and not self.hbSetting then
                        self.hbSetting = true
                        self:SetAlpha(0)
                        self.hbSetting = false
                    end
                end)
            end
        end
    end
end

---------------------------------------------------------------------------
-- Threat
---------------------------------------------------------------------------
-- your threat on unit: status 0-3 and percent (nil when you're not on its threat list)
local function Threat(unit)
    if preview[unit] then return preview[unit], ({ [0] = 35, [1] = 92, [2] = 100, [3] = 100 })[preview[unit]] end
    if Safe(UnitCanAttack, "player", unit) ~= true or Safe(UnitIsDead, unit) == true then return nil end
    if Safe(UnitIsPlayer, unit) == true then return nil end -- (a player has no threat list: PvP keeps its class colour)
    local status, pct
    if UnitDetailedThreatSituation then
        local _, s, scaled = Safe(UnitDetailedThreatSituation, "player", unit)
        status, pct = s, scaled
    end
    if status == nil and UnitThreatSituation then status = Safe(UnitThreatSituation, "player", unit) end
    -- no threat figures from the game: at least, a mob in a fight that's after you is your aggro
    if status == nil and Safe(UnitAffectingCombat, unit) == true then
        local target = unit .. "target"
        if Safe(UnitIsUnit, target, "player") == true then status, pct = 3, 100
        elseif Safe(UnitExists, target) == true and (Safe(UnitInParty, target) == true or Safe(UnitInRaid, target)
            or Safe(UnitIsUnit, target, "pet") == true) then status = 0 end
    end
    if type(status) ~= "number" or not COLOURS[status] then return nil end
    return status, pct
end

-- the % only matters with someone else on the threat list
local function ShowNumbers()
    return (IsInGroup and IsInGroup()) or (UnitExists and UnitExists("pet")) or next(preview) ~= nil
end

-- paint a threat meter (ours, or the one under the game's plate)
local function PaintThreat(m, status, pct)
    if not status then
        m.pulse:Stop()
        m:Hide()
        return
    end
    local c = COLOURS[status]
    -- full when you have it (or are losing it), your % otherwise
    m:SetValue((status >= 2) and 1 or math.max(0.06, math.min(1, (pct or 50) / 100)))
    m:SetStatusBarColor(c[1], c[2], c[3])
    if status == 1 or status == 2 then
        if not m.pulse:IsPlaying() then m.pulse:Play() end
    else
        m.pulse:Stop()
        m:SetAlpha(1)
    end
    if On("threatPlatesText") and status ~= 3 and pct and ShowNumbers() then
        m.text:SetText(format("%d%%", pct))
        m.text:SetTextColor(c[1], c[2], c[3])
        m.text:Show()
    else
        m.text:Hide()
    end
    m:Show()
end

local function ThreatMeter(parent)
    local m = Bar(parent, THREAT_H)
    m:SetValue(0)
    m.pulse = m:CreateAnimationGroup()
    local a = m.pulse:CreateAnimation("Alpha")
    if a then
        a:SetFromAlpha(1)
        a:SetToAlpha(0.45)
        a:SetDuration(0.6)
        a:SetSmoothing("IN_OUT")
    end
    m.pulse:SetLooping("BOUNCE")
    m.text = Text(m, 8)
    m.text:SetPoint("LEFT", m, "RIGHT", 4, 0)
    m:Hide()
    return m
end

---------------------------------------------------------------------------
-- Our plate
---------------------------------------------------------------------------
local function Build(plate)
    if plate.hb then return plate.hb end
    local d = CreateFrame("Frame", nil, plate)
    d:SetSize(W, HP_H)
    d:SetPoint("CENTER", plate, "CENTER", 0, 0)
    local base = (plate.GetFrameLevel and plate:GetFrameLevel() or 1) + 5
    d:SetFrameLevel(base)
    -- the bar's dark panel (on the plate itself, so the "just lost" chunk can show above it)
    d.back = d:CreateTexture(nil, "BACKGROUND")
    d.back:SetTexture(WHITE)
    d.back:SetAllPoints()
    d.back:SetVertexColor(0.04, 0.04, 0.05, 0.95) -- the empty part: clearly dark
    -- the health you've just knocked off: a pale chunk that drains away after a moment
    d.trail = CreateFrame("StatusBar", nil, d)
    d.trail:SetAllPoints()
    d.trail:SetStatusBarTexture(ns.BAR or WHITE)
    d.trail:SetMinMaxValues(0, 1)
    d.trail:SetValue(1)
    d.trail:SetStatusBarColor(0.55, 0.10, 0.08, 0.9) -- the health just lost: a darker red that drains
    d.trail:SetFrameLevel(base + 1)
    -- the health bar
    d.hp = CreateFrame("StatusBar", nil, d)
    d.hp:SetAllPoints()
    d.hp:SetStatusBarTexture(ns.BAR or WHITE)
    d.hp:SetMinMaxValues(0, 1)
    d.hp:SetValue(1)
    d.hp:SetFrameLevel(base + 2)
    d.sheen = d.hp:CreateTexture(nil, "OVERLAY")
    d.sheen:SetTexture(WHITE)
    d.sheen:SetPoint("TOPLEFT")
    d.sheen:SetPoint("TOPRIGHT")
    d.sheen:SetHeight(HP_H / 2)
    Fade(d.sheen, "VERTICAL", 1, 1, 1, 0, 0.10) -- (bottom to top)
    -- the border: black, your threat colour in a fight, gold on your target
    d.frame = CreateFrame("Frame", nil, d)
    d.frame:SetAllPoints()
    d.frame:SetFrameLevel(base + 4)
    d.edges = Edges(d.frame, "OVERLAY")
    EdgeColour(d.edges, 0, 0, 0, 1)
    -- the health on the bar: the number on the left, the % on the right
    d.hpNum = Text(d.frame, 9)
    d.hpNum:SetPoint("LEFT", d, "LEFT", 4, 0)
    d.hpText = Text(d.frame, 9)
    d.hpText:SetPoint("RIGHT", d, "RIGHT", -4, 0)
    -- your threat, built into the bar: a line along its bottom, filled to your threat
    d.threat = CreateFrame("StatusBar", nil, d)
    d.threat:SetPoint("BOTTOMLEFT", d, "BOTTOMLEFT", 0, 0)
    d.threat:SetPoint("BOTTOMRIGHT", d, "BOTTOMRIGHT", 0, 0)
    d.threat:SetHeight(THREAT_H)
    d.threat:SetStatusBarTexture(ns.BAR or WHITE)
    d.threat:SetMinMaxValues(0, 1)
    d.threat:SetValue(0)
    d.threat:SetFrameLevel(base + 3)
    d.threat.back = d.threat:CreateTexture(nil, "BACKGROUND")
    d.threat.back:SetTexture(WHITE)
    d.threat.back:SetAllPoints()
    d.threat.back:SetVertexColor(0, 0, 0, 0.55)
    d.threat.pulse = d.frame:CreateAnimationGroup() -- (losing it: the coloured border breathes)
    local a = d.threat.pulse:CreateAnimation("Alpha")
    if a then
        a:SetFromAlpha(1)
        a:SetToAlpha(0.45)
        a:SetDuration(0.6)
        a:SetSmoothing("IN_OUT")
    end
    d.threat.pulse:SetLooping("BOUNCE")
    d.threat.text = Text(d.frame, 8)
    d.threat.text:SetPoint("LEFT", d, "RIGHT", 4, 0)
    d.threat:Hide()
    -- your target: a soft gold glow round the bar
    d.glow = d:CreateTexture(nil, "BACKGROUND", nil, -1)
    d.glow:SetTexture(WHITE)
    d.glow:SetBlendMode("ADD")
    d.glow:SetPoint("TOPLEFT", d, "TOPLEFT", -4, 4)
    d.glow:SetPoint("BOTTOMRIGHT", d, "BOTTOMRIGHT", 4, -4)
    d.glow:Hide()
    -- the name line, above the bar: the level, then the name
    d.level = Text(d.frame, 9)
    d.level:SetPoint("BOTTOMLEFT", d, "TOPLEFT", 0, 3)
    d.name = Text(d.frame, 9)
    d.name:SetPoint("LEFT", d.level, "RIGHT", 4, 0)
    d.name:SetPoint("RIGHT", d, "RIGHT", 0, 0)
    d.name:SetJustifyH("LEFT")
    d.name:SetWordWrap(false)
    -- the raid marker: left of the bar, over everything on the plate
    d.raidFrame = CreateFrame("Frame", nil, d)
    d.raidFrame:SetSize(RAID_SIZE, RAID_SIZE)
    d.raidFrame:SetPoint("RIGHT", d, "LEFT", -4, 0)
    d.raidFrame:SetFrameLevel(base + 8)
    d.raid = d.raidFrame:CreateTexture(nil, "OVERLAY")
    d.raid:SetAllPoints()
    d.raid:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
    d.raid:Hide()
    -- the cast bar under it
    d.cast = Bar(d, CAST_H)
    d.cast:SetValue(0)
    d.cast:SetPoint("TOPLEFT", d, "BOTTOMLEFT", 0, -3)
    d.cast:SetPoint("TOPRIGHT", d, "BOTTOMRIGHT", 0, -3)
    d.cast.icon = d.cast:CreateTexture(nil, "OVERLAY")
    d.cast.icon:SetSize(CAST_H + 4, CAST_H + 4)
    d.cast.icon:SetPoint("RIGHT", d.cast, "LEFT", -3, 0)
    d.cast.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    d.cast.text = Text(d.cast, 8)
    d.cast.text:SetPoint("CENTER", d.cast, "CENTER", 0, 0)
    d.cast.text:SetWidth(W - 8)
    d.cast.text:SetWordWrap(false)
    d.cast:Hide()
    d.cast:SetScript("OnUpdate", function(self, dt)
        local now = GetTime() * 1000
        if self.hidden then
            -- (its times are hidden from addons: the game moves the bar - or, between its hidden
            -- start and end, the clock does - and the game says now and then if it's still casting)
            if self.hidden == "clock" then self:SetValue(now) end
            self.checked = (self.checked or 0) + (dt or 0)
            if self.checked >= 0.2 then
                self.checked = 0
                if not (d.unit and ns.PlateCasting(d.unit)) then
                    self.hidden = nil
                    self:Hide()
                end
            end
            return
        end
        if not self.ends then return end
        if now >= self.ends then
            self.ends = nil
            self:Hide()
            return
        end
        local share = (now - self.starts) / math.max(1, self.ends - self.starts)
        self:SetValue(self.channel and (1 - share) or share)
    end)
    -- your debuffs, above the name line (see PlaceDebuffs)
    d.debuffs = CreateFrame("Frame", nil, d)
    d.debuffs:SetSize(1, ICON_H)
    d.debuffs:SetPoint("BOTTOMLEFT", d, "TOPLEFT", 0, 18)
    d.debuffs:SetFrameLevel(base + 8)
    d.debuffs.icons = {}
    -- the health bar slides to its new value; the lost chunk drains after a moment
    d.shown, d.goal, d.trailAt = 1, 1, 0
    d:SetScript("OnUpdate", function(self, dt)
        if self.secret then return end -- (hidden figures: the game smooths the bar itself)
        dt = math.min(dt or 0, 0.1)
        if self.shown ~= self.goal then
            local step = (self.goal - self.shown) * math.min(1, dt * SMOOTH)
            if math.abs(self.goal - self.shown) < 0.002 then self.shown = self.goal else self.shown = self.shown + step end
            self.hp:SetValue(self.shown)
        end
        local trail = self.trail:GetValue() or 1
        if trail > self.shown and GetTime() >= self.trailAt then
            self.trail:SetValue(math.max(self.shown, trail - dt * TRAIL_SPEED))
        elseif trail < self.shown then
            self.trail:SetValue(self.shown)
        end
    end)
    d.plate = plate
    d:Hide()
    plate.hb = d
    return d
end

-- the plate's size and text from Settings (again whenever they change)
local function Layout(d)
    local nameSize, hpSize = Setting("plateNameSize", 6, 20, 9), Setting("plateHealthSize", 6, 20, 9)
    local key = format("%d %d %d %d %s %s", W, HP_H, nameSize, hpSize, tostring(ns.db and ns.db.plateFont), tostring(ns.FONT))
    if d.layout == key then return end
    d.layout = key
    d.nameSize = nameSize
    d:SetSize(W, HP_H)
    d.sheen:SetHeight(HP_H / 2)
    d.cast.text:SetWidth(math.max(10, W - 8))
    PlateFont(d.level, nameSize)
    PlateFont(d.name, nameSize)
    PlateFont(d.hpNum, hpSize)
    PlateFont(d.hpText, hpSize)
    PlateFont(d.threat.text, math.max(6, nameSize - 1))
    PlateFont(d.cast.text, math.max(6, nameSize - 1))
end

local DIFFICULTY = { impossible = "ff4040", hard = "ff8040", normal = "ffd200", easy = "40c040", trivial = "808080" }

-- the name (as it comes - it may be hidden from us) and the level, coloured like quest difficulty
local function Names(d, unit)
    d.name:SetText(Raw(UnitName, unit) or "")
    local level = Raw(UnitLevel, unit)
    if Secret(level) then
        d.level:SetText("")
        return
    end
    local class = Safe(UnitClassification, unit)
    if Secret(class) then class = nil end
    local tag = (class == "elite" or class == "worldboss") and "+" or ((class == "rare" or class == "rareelite") and "R" or "")
    if type(level) == "number" and level > 0 then
        local diff = ns.QuestDifficulty and ns.QuestDifficulty(level, UnitLevel("player")) or "normal"
        d.level:SetText(format("|cff%s%d%s|r", DIFFICULTY[diff] or "ffd200", level, tag))
    else
        d.level:SetText("|cffff4040??|r") -- far above you
    end
end

local function HealthColour(unit, plate)
    if Safe(UnitIsPlayer, unit) == true and ns.db.plateClassColours ~= false then
        local _, class = Safe(UnitClass, unit)
        local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
        if c then return c.r, c.g, c.b end
        -- the class hidden from addons (a battleground, say): the colour the game's own bar has
        -- (class-coloured: see ClassColours), passed on as it is
        local gb = plate and HealthBar(plate)
        if gb and gb.GetStatusBarColor then return gb:GetStatusBarColor() end
    end
    if Safe(UnitIsTapDenied, unit) == true then return unpack(REACTION.tapped) end
    local r = Safe(UnitReaction, unit, "player")
    if type(r) == "number" then
        if r <= 3 then return unpack(REACTION.hostile) end
        if r == 4 then return unpack(REACTION.neutral) end
        return unpack(REACTION.friendly)
    end
    return unpack(Safe(UnitCanAttack, "player", unit) == true and REACTION.hostile or REACTION.friendly)
end

-- the enemy's health as a share: from the game's own health bar on the plate (it
-- always has the right figure, whatever the client tells addons), else from the unit
local function HealthShare(d, unit)
    local gb = d.plate and HealthBar(d.plate)
    if gb and gb.GetValue and gb.GetMinMaxValues then
        local v = gb:GetValue()
        local lo, hi = gb:GetMinMaxValues()
        if not (Secret(v) or Secret(lo) or Secret(hi)) and type(v) == "number" and type(lo) == "number" and type(hi) == "number" and hi > lo then
            return math.max(0, math.min(1, (v - lo) / (hi - lo))), "the game's bar"
        end
    end
    local hp, max = Safe(UnitHealth, unit) or 0, Safe(UnitHealthMax, unit) or 1
    if max <= 0 then max = 1 end
    return math.max(0, math.min(1, hp / max)), "the unit"
end

-- the health % and number as the game formats them (works with hidden figures too)
local function HiddenPercent(d, unit, hp)
    local ok = UnitHealthPercent and CurveConstants and CurveConstants.ScaleTo100 and pcall(function()
        d.hpText:SetFormattedText("%d%%", UnitHealthPercent(unit, true, CurveConstants.ScaleTo100))
    end)
    if not ok then d.hpText:SetText("") end
    if not pcall(function() d.hpNum:SetFormattedText("%d", hp) end) then d.hpNum:SetText("") end
end

-- the health as a number: the game's own bar's figure (what it draws), else the unit's
local function HealthNumber(d, unit)
    local gb = d.plate and HealthBar(d.plate)
    local v = gb and gb.GetValue and gb:GetValue()
    local lo, hi
    if gb and gb.GetMinMaxValues then lo, hi = gb:GetMinMaxValues() end
    if not (Secret(v) or Secret(lo) or Secret(hi)) and type(v) == "number" and type(hi) == "number" and hi > (lo or 0) then
        return v
    end
    return Safe(UnitHealth, unit)
end

local function NumberText(n)
    if type(n) ~= "number" or n <= 0 then return "" end
    return n >= 10000 and ns.Short(n) or ns.Comma(n)
end

local function Health(d, unit, instant)
    local hp, max = Raw(UnitHealth, unit), Raw(UnitHealthMax, unit)
    if Secret(hp) or Secret(max) then
        -- hidden figures: straight into the bar, with the game's own smoothing
        d.secret = true
        d.hp:SetMinMaxValues(0, max)
        local ease = Enum and Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.ExponentialEaseOut
        if not (ease and pcall(d.hp.SetValue, d.hp, hp, ease)) then d.hp:SetValue(hp) end
        d.trail:Hide()
        d.unitShown = unit
        HiddenPercent(d, unit, hp)
        return
    end
    if d.secret then
        -- (real figures again, after hidden ones)
        d.secret = false
        d.hp:SetMinMaxValues(0, 1)
        d.trail:Show()
        instant = true
    end
    local share = HealthShare(d, unit)
    if instant or d.unitShown ~= unit then
        -- a new enemy on this plate: straight to its health, no slide
        d.unitShown = unit
        d.shown, d.goal = share, share
        d.hp:SetValue(share)
        d.trail:SetValue(share)
    elseif share ~= d.goal then
        if share < d.goal then d.trailAt = GetTime() + TRAIL_WAIT end -- it was hit: the lost chunk waits, then drains
        d.goal = share
    end
    -- the number on the left, the % on the right (nothing once it's dead)
    local pct = math.max(share > 0 and 1 or 0, math.floor(share * 100 + 0.5))
    d.hpText:SetText(share > 0 and (pct .. "%") or "")
    d.hpNum:SetText(share > 0 and NumberText(HealthNumber(d, unit)) or "")
end

local function Colour(d, unit)
    local ok, r, g, b = pcall(HealthColour, unit, d.plate)
    -- (a hidden colour can still go straight into the bar)
    if ok and r ~= nil and pcall(d.hp.SetStatusBarColor, d.hp, r, g, b) then return end
    d.hp:SetStatusBarColor(unpack(Safe(UnitCanAttack, "player", unit) == true and REACTION.hostile or REACTION.friendly))
end

-- What an enemy is casting or channelling. The client hides the spell and its times from addons
-- for most enemies: they're handed on as they are, only ever asked whether they're there.
local function Told(v) return Secret(v) or v ~= nil end

local function Casting(unit)
    if UnitCastingInfo then
        local ok, name, _, icon, starts, ends, _, _, shielded = pcall(UnitCastingInfo, unit)
        if ok and Told(name) then return true, name, icon, starts, ends, shielded, false end
    end
    if UnitChannelInfo then
        local ok, name, _, icon, starts, ends, _, shielded = pcall(UnitChannelInfo, unit)
        if ok and Told(name) then return true, name, icon, starts, ends, shielded, true end
    end
    return false
end
ns.PlateCasting = Casting

-- hidden times: the game runs the bar itself (a cast fills, a channel drains); failing that the
-- bar goes from the hidden start to the hidden end, and the clock fills it
local function RunHidden(bar, unit, starts, ends, channel)
    local duration = channel and UnitChannelDuration or UnitCastingDuration
    local way = Enum and Enum.StatusBarTimerDirection
    if duration and way and bar.SetTimerDuration and pcall(function()
        bar:SetTimerDuration(duration(unit), Enum.StatusBarInterpolation.Immediate, channel and way.RemainingTime or way.ElapsedTime)
    end) then return "game" end
    bar:SetMinMaxValues(starts, ends)
    bar:SetValue(GetTime() * 1000)
    return "clock"
end

-- gold: you can interrupt it; grey: you can't
local SHIELDED = { 0.55, 0.55, 0.58 }
local function CastColour(bar, shielded)
    local gold = ns.color.gold
    if Secret(shielded) then
        bar:SetStatusBarColor(gold[1], gold[2], gold[3])
        -- (which it is, is hidden: the game picks between the two)
        pcall(function()
            bar:GetStatusBarTexture():SetVertexColorFromBoolean(shielded,
                CreateColor(SHIELDED[1], SHIELDED[2], SHIELDED[3], 1), CreateColor(gold[1], gold[2], gold[3], 1))
        end)
        return
    end
    local c = shielded and SHIELDED or gold
    bar:SetStatusBarColor(c[1], c[2], c[3])
end

local function Cast(d, unit)
    local bar = d.cast
    local casting, name, icon, starts, ends, shielded, channel = Casting(unit)
    bar.ends, bar.hidden = nil, nil
    if not casting then
        bar:Hide()
        return
    end
    if Secret(starts) or Secret(ends) then
        bar.hidden, bar.checked = RunHidden(bar, unit, starts, ends, channel), 0
    elseif starts and ends then
        bar:SetMinMaxValues(0, 1)
        bar.starts, bar.ends, bar.channel = starts, ends, channel
    else
        bar:Hide()
        return
    end
    CastColour(bar, shielded)
    bar.icon:SetTexture(icon)
    bar.text:SetText(name)
    bar:Show()
end

-- The raid marker: the game's own, always. It stays on the game's plate, and the game
-- decides when it shows and which marker it is (it knows, even when the client won't tell
-- addons); Hearthbound only lets it be seen through the game's faded-out plate (it ignores
-- the plate's fade) and keeps it in one place, left of our bar. A client with no such icon
-- gets ours, drawn from the marker the game names.
local function GameRaidFrame(plate)
    local uf = GameFrame(plate)
    if not uf then return nil end
    for _, key in ipairs({ "RaidTargetFrame", "raidTargetFrame", "RaidTargetIcon", "raidIcon" }) do
        local f = uf[key]
        if type(f) == "table" and f.SetParent and f.GetParent then return f end
    end
end

-- the icon itself in the game's marker frame (or the frame, when it is the icon)
local function RaidIconOf(f)
    if f.GetObjectType and f:GetObjectType() == "Texture" then return f end
    local icon = f.RaidTargetIcon or f.Icon or f.icon
    return type(icon) == "table" and icon.Show and icon or nil
end

-- the game's icon in our marker's spot: left of the bar, our marker's size, above our plate
local function AnchorRaid(f)
    local d = f.hbOn
    if not d or f.hbPlacing then return end
    f.hbPlacing = true -- (the hooks below fire on our own moves too)
    f:ClearAllPoints()
    f:SetPoint("CENTER", d.raidFrame, "CENTER", 0, 0)
    if f.SetSize then f:SetSize(RAID_SIZE, RAID_SIZE) end
    if f.SetFrameLevel then f:SetFrameLevel(d.raidFrame:GetFrameLevel() + 1) end
    f.hbPlacing = false
end

-- show the game's icon with our plate (d), or hand it back as it was (d nil)
local function AdoptRaid(plate, d)
    local f = plate and GameRaidFrame(plate)
    if not f then return false end
    if d then
        if not f.hbHome then
            f.hbHome = { parent = f:GetParent(), points = Points(f), w = Ask(f, "GetWidth"), h = Ask(f, "GetHeight") }
        end
        if not f.hbRaidHooked and hooksecurefunc then
            f.hbRaidHooked = true
            -- the game laying its plate out again: the icon back in its place (only where
            -- it sits - showing it, hiding it and which marker are the game's to decide)
            local function Back() if f.hbOn and not f.hbPlacing then AnchorRaid(f) end end
            for _, method in ipairs({ "SetPoint", "SetAllPoints", "ClearAllPoints", "SetSize" }) do
                if f[method] then hooksecurefunc(f, method, Back) end
            end
        end
        -- seen through the game's faded plate; a client that can't: onto our plate instead
        if not (f.SetIgnoreParentAlpha and pcall(f.SetIgnoreParentAlpha, f, true)) and f:GetParent() ~= d.raidFrame then
            f:SetParent(d.raidFrame)
        end
        if f.hbOn ~= d then
            f.hbOn = d
            AnchorRaid(f)
        end
        return true
    end
    f.hbOn = nil
    local home = f.hbHome
    if home then
        if f.SetIgnoreParentAlpha then pcall(f.SetIgnoreParentAlpha, f, false) end
        if f:GetParent() ~= home.parent then f:SetParent(home.parent) end
        f:ClearAllPoints()
        for _, p in ipairs(home.points) do pcall(f.SetPoint, f, unpack(p)) end
        if home.w and home.h and f.SetSize then f:SetSize(home.w, home.h) end
        f.hbHome = nil
    end
    return true
end

-- our own icon, for a client without the game's: the game's way, else the icon sheet's cells
local function RaidIcon(tex, i)
    if SetRaidTargetIconTexture and pcall(SetRaidTargetIconTexture, tex, i) then return end
    local col, row = (i - 1) % 4, math.floor((i - 1) / 4)
    tex:SetTexCoord(col / 4, (col + 1) / 4, row / 4, (row + 1) / 4)
end

-- the raid marker, left of the bar: the game's own icon
local function Raid(d, unit)
    if AdoptRaid(d:GetParent(), d) then
        d.raid:Hide()
        d.raidSource = "the game's own icon"
        return
    end
    local i = GetRaidTargetIndex and Raw(GetRaidTargetIndex, unit)
    if not Secret(i) and type(i) == "number" and i >= 1 and i <= 8 then
        RaidIcon(d.raid, i)
        d.raid:Show()
        d.raidSource = "ours (" .. i .. ")"
    else
        d.raid:Hide()
        d.raidSource = Secret(i) and "hidden from addons, and no game icon" or "none"
    end
end

local function Border(d)
    local g = ns.color.gold
    local c = d.status and COLOURS[d.status]
    if c then EdgeColour(d.edges, c[1], c[2], c[3], 1)
    elseif d.isTarget then EdgeColour(d.edges, g[1], g[2], g[3], 1)
    else EdgeColour(d.edges, 0, 0, 0, 1) end
end

local function Target(d, unit)
    local isTarget = Safe(UnitIsUnit, unit, "target") == true
    local g = ns.color.gold
    d.isTarget = isTarget
    if isTarget then
        d.glow:SetVertexColor(g[1], g[2], g[3], 0.22)
        d.glow:Show()
    else
        d.glow:Hide()
    end
    Border(d)
    -- the other plates dim a little while you have a target
    d:SetAlpha((isTarget or not UnitExists("target")) and 1 or DIM)
end

---------------------------------------------------------------------------
-- Your debuffs
---------------------------------------------------------------------------
local function MyDebuffs(unit)
    local out = {}
    for i = 1, 40 do
        local icon, count, duration, expires
        if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
            local a = Raw(C_UnitAuras.GetAuraDataByIndex, unit, i, "HARMFUL|PLAYER")
            if type(a) ~= "table" then break end
            icon, count, duration, expires = a.icon, a.applications, a.duration, a.expirationTime
        elseif UnitAura then
            local name, tex, c, _, dur, e = Raw(UnitAura, unit, i, "HARMFUL|PLAYER")
            if name == nil then break end
            icon, count, duration, expires = tex, c, dur, e
        else
            break
        end
        out[#out + 1] = { icon = icon, count = count, duration = duration, expires = expires }
        if #out >= MAX_DEBUFFS then break end
    end
    return out
end

local function DebuffIcon(row, i)
    local b = row.icons[i]
    if b then return b end
    b = CreateFrame("Frame", nil, row)
    b:SetSize(ICON_W, ICON_H)
    b.tex = b:CreateTexture(nil, "ARTWORK")
    b.tex:SetAllPoints()
    b.tex:SetTexCoord(0.08, 0.92, 0.22, 0.78)
    b.edges = Edges(b, "OVERLAY")
    EdgeColour(b.edges, 0, 0, 0, 1)
    b.cd = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate")
    b.cd:SetAllPoints()
    if b.cd.SetDrawEdge then b.cd:SetDrawEdge(false) end
    if b.cd.SetHideCountdownNumbers then b.cd:SetHideCountdownNumbers(true) end
    if b.cd.SetReverse then b.cd:SetReverse(true) end
    if b.cd.SetSwipeColor then b.cd:SetSwipeColor(0, 0, 0, 0.55) end
    b.count = Text(b, 9)
    b.count:SetPoint("BOTTOMRIGHT", 2, -2)
    row.icons[i] = b
    return b
end

-- fill a row of debuff icons (centred), and hide it when there are none
local function FillDebuffs(row, list)
    local width = #list * ICON_W + math.max(0, #list - 1) * 3
    row:SetWidth(math.max(1, width)) -- (a row held at both ends keeps its own width)
    for i, dd in ipairs(list) do
        local b = DebuffIcon(row, i)
        b:ClearAllPoints()
        b:SetPoint("BOTTOMLEFT", row, "BOTTOM", -width / 2 + (i - 1) * (ICON_W + 3), 0)
        b.tex:SetTexture(dd.icon)
        -- (a figure the client hides can't be compared: no stack count or timer for it)
        local count = not Secret(dd.count) and dd.count or nil
        b.count:SetText((count and count > 1) and count or "")
        local timed = not (Secret(dd.duration) or Secret(dd.expires))
        if timed and dd.duration and dd.duration > 0 and dd.expires then
            b.cd:SetCooldown(dd.expires - dd.duration, dd.duration)
            b.cd:Show()
        else
            b.cd:Hide()
        end
        b:Show()
    end
    for i = #list + 1, #row.icons do row.icons[i]:Hide() end
    row:SetShown(#list > 0)
end

---------------------------------------------------------------------------
-- The game's own nameplate debuffs, on our plate: exactly what the original plates show
-- (icons, timers and stacks - the game keeps them up to date), above our level and name.
-- The frame that holds them moves onto our plate; the row of icons in it hangs from the
-- game's own name text (behind our level and name), so that's hung above ours instead.
-- Never ask these frames where they hang or how big they are: the client won't have nameplate
-- parts measured by addons, and that's an error. Moving them is fine.
---------------------------------------------------------------------------
local function GameAuras(plate)
    local uf = GameFrame(plate)
    if not uf then return nil end
    for _, key in ipairs({ "BuffFrame", "AurasFrame", "DebuffFrame" }) do
        local f = uf[key]
        if type(f) == "table" and f.SetParent and f.GetParent then return f end
    end
end

local function AboveName(d)
    return 3 + (d.nameSize or 9) + 6 -- (the name line's gap, its height, then a gap: the icons have a soft edge)
end

local function ListOf(f, key)
    local c = f[key]
    return type(c) == "table" and c.SetPoint and c.ClearAllPoints and c or nil
end

-- the row of debuffs above our name, from the bar's left edge; stuns and the like (a row of
-- their own) straight after it
local function Hang(f, d)
    f:ClearAllPoints()
    f:SetAllPoints(d)
    local row, control = ListOf(f, "DebuffListFrame"), ListOf(f, "CrowdControlListFrame")
    if row then
        row:ClearAllPoints()
        row:SetPoint("BOTTOMLEFT", d, "TOPLEFT", 0, AboveName(d))
    end
    if control then
        control:ClearAllPoints()
        if row and Ask(row, "IsShown") then
            control:SetPoint("BOTTOMLEFT", row, "BOTTOMRIGHT", 2, 0)
        else
            control:SetPoint("BOTTOMLEFT", d, "TOPLEFT", 0, AboveName(d))
        end
    end
end

local function PlaceAuras(f, d)
    f.hbPlacing = true
    local ok = Try(Hang, f, d)
    f.hbPlacing = false
    return ok
end

-- the game hangs the rows on its own plate again now and then: back above our name
local function KeepPlaced(f)
    if f.hbKeep or not hooksecurefunc then return end
    f.hbKeep = true
    local function Again()
        if f.hbOn and not f.hbPlacing then PlaceAuras(f, f.hbOn) end
    end
    for _, key in ipairs({ "DebuffListFrame", "CrowdControlListFrame" }) do
        local c = ListOf(f, key)
        if c then hooksecurefunc(c, "SetPoint", Again) end
    end
end

-- back on the game's plate, hung the way the game hangs them
local function HandBack(f)
    local uf = f.hbHome
    f.hbOn = nil
    if not uf then return end
    f.hbHome = nil
    f:SetParent(uf)
    f:ClearAllPoints()
    f:SetAllPoints(uf)
    local bars = type(uf.HealthBarsContainer) == "table" and uf.HealthBarsContainer or uf.healthBar or uf
    local row, control = ListOf(f, "DebuffListFrame"), ListOf(f, "CrowdControlListFrame")
    if row then
        row:ClearAllPoints()
        row:SetPoint("LEFT", bars, "LEFT", 0, 0)
        row:SetPoint("BOTTOM", uf.name or bars, "TOP", 0, tonumber(GetCVar and Safe(GetCVar, "nameplateDebuffPadding")) or 0)
    end
    if control then
        control:ClearAllPoints()
        control:SetPoint("LEFT", bars, "RIGHT", 5, 0)
    end
end

-- onto our plate (d), or back to the game's (d nil). True when they're on our plate.
local function MoveAuras(plate, d)
    local f = GameAuras(plate)
    if not f then return false end
    if not d then
        HandBack(f)
        return false
    end
    f.hbHome = f.hbHome or GameFrame(plate)
    if f:GetParent() ~= d then f:SetParent(d) end
    f.hbOn = d
    local ok = PlaceAuras(f, d)
    KeepPlaced(f)
    f:SetAlpha(1)
    if f.SetFrameLevel and d.frame.GetFrameLevel then f:SetFrameLevel(d.frame:GetFrameLevel() + 2) end
    f:Show()
    return ok
end

-- our own row (a client without the game's), in the same place
local function PlaceDebuffs(d)
    d.debuffs:ClearAllPoints()
    d.debuffs:SetPoint("BOTTOMLEFT", d, "TOPLEFT", 0, AboveName(d))
end

---------------------------------------------------------------------------
-- The game's plate, kept (the style off): just the threat bar under it, and
-- your debuffs above it if you want them instead of the game's
---------------------------------------------------------------------------
local function UnderBar(plate)
    if plate.hbThreat then return plate.hbThreat end
    local bar = HealthBar(plate)
    local m = ThreatMeter(plate)
    m:SetHeight(4)
    if bar then
        m:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, -3)
        m:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, -3)
    else
        m:SetPoint("TOP", plate, "CENTER", 0, -8)
        m:SetWidth(100)
    end
    m:SetFrameLevel((plate.GetFrameLevel and plate:GetFrameLevel() or 1) + 10)
    plate.hbThreat = m
    return m
end

local function TheirDebuffs(plate, shown)
    local uf = GameFrame(plate)
    local theirs = uf and (uf.BuffFrame or uf.AurasFrame or uf.DebuffFrame)
    if type(theirs) == "table" and theirs.SetAlpha then theirs:SetAlpha(shown and 1 or 0) end
end

local function GameDebuffs(plate, unit)
    local mine = ns.db and ns.db.threatPlatesDebuffs == true and not Off()
    TheirDebuffs(plate, not mine)
    local list = (mine and Safe(UnitCanAttack, "player", unit) == true) and MyDebuffs(unit) or {}
    local row = plate.hbDebuffs
    if #list == 0 then
        if row then row:Hide() end
        return
    end
    if not row then
        row = CreateFrame("Frame", nil, plate)
        row:SetHeight(ICON_H)
        row.icons = {}
        plate.hbDebuffs = row
    end
    local uf = GameFrame(plate)
    local name = uf and (uf.name or uf.Name)
    local bar = HealthBar(plate) or plate
    local top = (type(name) == "table" and name.IsShown and name:IsShown()) and name or bar
    row:ClearAllPoints()
    row:SetPoint("BOTTOM", top, "TOP", 0, 4)
    row:SetPoint("LEFT", bar, "LEFT", 0, 0)
    row:SetPoint("RIGHT", bar, "RIGHT", 0, 0)
    FillDebuffs(row, list)
end

---------------------------------------------------------------------------
-- Updating
---------------------------------------------------------------------------
local function PlateFor(unit)
    if not (unit and C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
    local plate = Safe(C_NamePlate.GetNamePlateForUnit, unit)
    if not plate or (plate.IsForbidden and plate:IsForbidden()) then return nil end
    return plate
end

local function Update(unit, what)
    local plate = PlateFor(unit)
    if not plate then return end
    local status, pct
    if On("threatPlates") and not Off() then
        local ok, s1, p1 = pcall(Threat, unit)
        if ok then status, pct = s1, p1 end
    end
    if Secret(pct) then pct = nil end
    if Styled() then
        GameArt(plate, false)
        if plate.hbThreat then plate.hbThreat:Hide() end
        if plate.hbDebuffs then plate.hbDebuffs:Hide() end
        Sizes()
        local d = Build(plate)
        Layout(d)
        d.unit = unit
        -- the game's health bar moves: ours follows, straight away
        local gb = HealthBar(plate)
        if gb and hooksecurefunc and not gb.hbWatch then
            gb.hbWatch = true
            local function Follow()
                local dd = plate.hb
                if dd and dd:IsShown() and dd.unitShown and Styled() then Try(Health, dd, dd.unitShown) end
            end
            if gb.SetValue then hooksecurefunc(gb, "SetValue", Follow) end
            if gb.SetMinMaxValues then hooksecurefunc(gb, "SetMinMaxValues", Follow) end
        end
        if what ~= "threat" then
            Try(Colour, d, unit)
            Try(Health, d, unit, what == "new")
            Try(Names, d, unit)
            Try(Target, d, unit)
            -- your debuffs: the game's own, on our plate - ours only where that can't be done
            local onOurs = false
            Try(function() onOurs = MoveAuras(plate, d) end)
            if onOurs then
                d.debuffs:Hide()
            else
                Try(function()
                    FillDebuffs(d.debuffs, Safe(UnitCanAttack, "player", unit) == true and MyDebuffs(unit) or {})
                end)
            end
            Try(Raid, d, unit)
            Try(Cast, d, unit) -- (already casting when its plate came up, say)
        end
        d.status = status
        PaintThreat(d.threat, status, pct)
        Try(PlaceDebuffs, d)
        -- the health bar in the threat colour; its own colour back once the fight's over
        if status and On("threatHealth") then
            local c = COLOURS[status]
            d.hp:SetStatusBarColor(c[1], c[2], c[3])
            d.threatTinted = true
        elseif d.threatTinted then
            d.threatTinted = nil
            Try(Colour, d, unit)
        end
        if not (status == 1 or status == 2) then d.frame:SetAlpha(1) end -- (only yellow breathes)
        Border(d)
        d:Show()
    else
        if plate.hb then plate.hb:Hide() end
        Try(MoveAuras, plate, nil)
        Try(AdoptRaid, plate, nil)
        GameArt(plate, true)
        local m = (status or plate.hbThreat) and UnderBar(plate)
        if m then PaintThreat(m, status, pct) end
        GameDebuffs(plate, unit)
    end
end

-- which enemy each plate is showing: written down as the game hands plates out
-- (some clients don't put the unit on the plate itself)
local unitOf = {} -- plate -> "nameplateN"

local function UnitOn(plate)
    if not plate then return nil end
    local uf = GameFrame(plate)
    return unitOf[plate] or plate.namePlateUnitToken or (uf and type(uf.unit) == "string" and uf.unit) or nil
end

local function EachPlate(fn)
    for plate, unit in pairs(unitOf) do
        fn(unit, plate)
    end
    if not (C_NamePlate and C_NamePlate.GetNamePlates) then return end
    for _, plate in ipairs(Safe(C_NamePlate.GetNamePlates) or {}) do
        local unit = not unitOf[plate] and UnitOn(plate)
        if unit then fn(unit, plate) end
    end
end

-- look through the nameplate slots for plates we haven't written down (after a /reload, say)
local function Sweep()
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return end
    for i = 1, 40 do
        local unit = "nameplate" .. i
        local plate = Safe(C_NamePlate.GetNamePlateForUnit, unit)
        if plate and unitOf[plate] ~= unit then
            unitOf[plate] = unit
            Update(unit, "new")
        end
    end
    -- and drop any that have gone
    for plate, unit in pairs(unitOf) do
        if Safe(C_NamePlate.GetNamePlateForUnit, unit) ~= plate then unitOf[plate] = nil end
    end
end

-- your target's plate and its unit
local function TargetPlate()
    for plate, unit in pairs(unitOf) do
        if Safe(UnitIsUnit, unit, "target") == true then return plate, unit end
    end
    local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and Safe(C_NamePlate.GetNamePlateForUnit, "target")
    return plate, UnitOn(plate)
end

local function UpdateAll(what)
    EachPlate(function(unit) Update(unit, what) end)
end
ns.UpdateThreatPlates = UpdateAll

-- an event for one nameplate unit: just that part of its plate
local function OnUnit(fn)
    return function(_, unit)
        if not (unit and unit:find("^nameplate")) then return end
        local plate = PlateFor(unit)
        local d = plate and plate.hb
        if d and d:IsShown() and Styled() then fn(d, unit) else Update(unit) end
    end
end

---------------------------------------------------------------------------
-- Your unit frames: the game's own red threat glow on them, hidden (a setting)
---------------------------------------------------------------------------
local GLOWS = { "PlayerFrameFlash", "TargetFrameFlash", "FocusFrameFlash", "TargetFrameNumericalThreat", "FocusFrameNumericalThreat" }
local function UnitFrameGlows()
    local hide = On("hideFrameThreat")
    for _, name in ipairs(GLOWS) do
        local f = rawget(_G, name)
        if type(f) == "table" and f.SetAlpha then
            f:SetAlpha(hide and 0 or 1)
            if not f.hbHooked and f.HookScript then
                f.hbHooked = true
                f:HookScript("OnShow", function(self) if On("hideFrameThreat") then self:SetAlpha(0) end end)
            end
        end
    end
end

---------------------------------------------------------------------------
-- Stacking (a setting, on by default): when more than one mob is pulled, their plates
-- stack one above another a small gap apart instead of piling up - the game's own
-- stacking nameplates (nameplateMotion), with the gap from Settings (nameplateOverlapV,
-- in plate heights). What you had before is put back when it's switched off.
-- With Hearthbound's plates, the game's own (invisible) enemy plates are sized to ours,
-- so the stack is evenly spaced and a click on a bar targets that mob, not a neighbour.
-- All changed out of combat only (the game may refuse it in a fight).
---------------------------------------------------------------------------
local stackPending = false
local sizedByUs, gameSize = false, nil
local sizeError -- why the game wouldn't take our plate size (for /hb plates stack)

local function PlateSize()
    Sizes()
    local np = C_NamePlate
    if not (np and np.SetNamePlateEnemySize) then return end
    if Styled() then
        if not gameSize and np.GetNamePlateEnemySize then
            local w, h = Safe(np.GetNamePlateEnemySize)
            if type(w) == "number" and type(h) == "number" then gameSize = { w, h } end
        end
        local ok, err = pcall(np.SetNamePlateEnemySize, HIT_W, HIT_H)
        sizedByUs, sizeError = ok, (not ok) and tostring(err) or nil
    elseif sizedByUs then
        -- our style off: the game's own size back
        sizedByUs = false
        if gameSize then
            pcall(np.SetNamePlateEnemySize, gameSize[1], gameSize[2])
        else
            local driver = rawget(_G, "NamePlateDriverFrame")
            if driver and driver.UpdateNamePlateOptions then pcall(driver.UpdateNamePlateOptions, driver) end
        end
        gameSize = nil
    end
end
local function GetCV(name)
    if C_CVar and C_CVar.GetCVar then return Safe(C_CVar.GetCVar, name) end
    return GetCVar and Safe(GetCVar, name)
end
local function SetCV(name, value)
    if C_CVar and C_CVar.SetCVar then return pcall(C_CVar.SetCVar, name, value) end
    if SetCVar then return pcall(SetCVar, name, value) end
end

-- The game's own nameplates coloured by class for players (its setting), while Hearthbound
-- has nameplates and class colours are on: the colour the game's bar has is what Hearthbound
-- copies when a player's class is hidden from addons. What you had comes back otherwise.
local CLASS_CV = "ShowClassColorInNameplate"
local function ClassColours()
    local want = not Off() and ns.db.plateClassColours ~= false
    local was = ns.db.plateClassWas
    if want then
        if was == nil then
            local now = GetCV(CLASS_CV)
            if now == nil then return end -- (a client without it)
            ns.db.plateClassWas = now
        end
        SetCV(CLASS_CV, "1")
    elseif was ~= nil then
        SetCV(CLASS_CV, was)
        ns.db.plateClassWas = nil
    end
end

-- how big the game's own plates on screen really are (nil when none are showing)
local function GamePlateSize()
    for plate in pairs(unitOf) do
        local w, h = plate.GetWidth and plate:GetWidth(), plate.GetHeight and plate:GetHeight()
        if not (Secret(w) or Secret(h)) and type(w) == "number" and type(h) == "number" and w > 1 and h > 1 then
            return w, h
        end
    end
end

local stackUsed = {} -- what stacking was last set to, and the game's plate size it was worked out from
-- the game's plate scaling: your target's plate bigger, far ones smaller - with stacking on,
-- every plate the same size, so the column is even (what you had comes back when it's off)
local SCALES = { "nameplateSelectedScale", "nameplateMinScale", "nameplateMaxScale", "nameplateLargerScale" }
local warnedStack = false

-- Newer clients have no nameplateMotion: which kinds of plate stack is a set of on/off
-- switches in one setting, nameplateStackingTypes (a "bitfield", read and set a switch at a
-- time). The game names the kinds in an Enum (found by its name, whatever it's called).
local STACK_TYPES = "nameplateStackingTypes"
local MAX_STACK_BIT = 16

local function StackTypesEnum()
    if type(Enum) ~= "table" then return nil end
    for name, t in pairs(Enum) do
        local lower = type(name) == "string" and name:lower() or ""
        if type(t) == "table" and lower:find("nameplate", 1, true) and lower:find("stack", 1, true) then return name, t end
    end
end

local function HasStackTypes()
    return C_CVar and C_CVar.SetCVarBitfield and GetCV(STACK_TYPES) ~= nil
end

-- every kind of plate stacks: each switch on (the ones the game names, and the rest of the
-- set, as the switches may count from 0 or from 1)
local function StackAllTypes()
    for i = 0, MAX_STACK_BIT do pcall(C_CVar.SetCVarBitfield, STACK_TYPES, i, true) end
end

-- the switches as they are, for /hb plates stack: "1 2" (the ones that are on)
local function StackBits()
    if not (C_CVar and C_CVar.GetCVarBitfield) then return "?" end
    local on = {}
    for i = 0, MAX_STACK_BIT do
        local ok, v = pcall(C_CVar.GetCVarBitfield, STACK_TYPES, i)
        if ok and v and not Secret(v) and v ~= 0 and v ~= false then on[#on + 1] = tostring(i) end
    end
    return #on > 0 and table.concat(on, " ") or "none"
end

local function ApplyStacking()
    if not ns.db then return end
    if InCombatLockdown and InCombatLockdown() then stackPending = true return end
    stackPending = false
    local was = ns.db.plateStackWas
    if ns.db.plateStacking and not Off() then
        if not was then
            was = { motion = GetCV("nameplateMotion"), overlap = GetCV("nameplateOverlapV"),
                    overlapH = GetCV("nameplateOverlapH") }
            ns.db.plateStackWas = was
        elseif was.overlapH == nil then
            was.overlapH = GetCV("nameplateOverlapH") or false -- (noted before this setting was ours)
        end
        if not was.scales then
            was.scales = {}
            for _, name in ipairs(SCALES) do was.scales[name] = GetCV(name) or false end
        end
        for _, name in ipairs(SCALES) do
            if was.scales[name] then SetCV(name, "1") end
        end
        PlateSize() -- (first: the game's plates sized to ours, where it lets us)
        SetCV("nameplateMotion", "1") -- (older clients)
        if HasStackTypes() then
            if was.stackTypes == nil then was.stackTypes = GetCV(STACK_TYPES) or false end -- (as it was, exactly)
            StackAllTypes()
        end
        -- The game spaces stacked plates in ITS plate's heights, and only stacks ones that
        -- overlap side to side by its plate's width. Its plates may not be our size (some
        -- clients won't let addons change it): worked out from how big they really are, so
        -- each of ours clears the one below by a small gap - one tidy column - and any
        -- that overlap at all side to side stack (the game's own limit is 80% of a width).
        local gap = ns.db.plateStackGap or 1.1
        local w, h = GamePlateSize()
        local v = h and math.max(gap, gap * HIT_H / h) or gap
        local across = w and math.max(1.05, (HIT_W + 2) / w) or 1.05
        SetCV("nameplateOverlapV", format("%.2f", v))
        SetCV("nameplateOverlapH", format("%.2f", across))
        stackUsed.v, stackUsed.h, stackUsed.w, stackUsed.ph = v, across, w, h
        -- the game not taking it: say so once (the plates would pile up regardless)
        local motion = GetCV("nameplateMotion")
        local refused = (motion ~= nil and tostring(motion) ~= "1") or (motion == nil and not HasStackTypes())
        if not warnedStack and refused then
            warnedStack = true
            ns.Print("Nameplates: your game didn't switch on stacked nameplates. |cffc79c6e/hb plates stack|r says more.")
        end
    elseif was then
        SetCV("nameplateMotion", was.motion or "0")
        if was.overlap then SetCV("nameplateOverlapV", was.overlap) end
        if was.overlapH then SetCV("nameplateOverlapH", was.overlapH) end
        if was.stackTypes then SetCV(STACK_TYPES, was.stackTypes) end
        for name, value in pairs(was.scales or {}) do
            if value then SetCV(name, value) end
        end
        ns.db.plateStackWas = nil
    end
    PlateSize()
    ClassColours()
end

-- once a second: the game's plates a different size from what the spacing was worked out
-- from (the first ones showing after you log in, or the game resizing them) - again
local function CheckStacking()
    if not (ns.db and ns.db.plateStacking and Styled()) then return end
    if InCombatLockdown and InCombatLockdown() then return end
    local w, h = GamePlateSize()
    if not h then return end
    if stackPending or stackUsed.ph == nil or math.abs(h - stackUsed.ph) > 0.5 or math.abs(w - (stackUsed.w or 0)) > 0.5 then
        ApplyStacking()
    end
end
ns.ApplyPlateStacking = ApplyStacking -- (and for the tests)

-- /hb plates stack: what stacking needs from this client, and what it says
function ns.PlateStackDebug()
    Sizes()
    local P = function(t) ns.Print("|cff999999plates|r " .. t) end
    local function Show(v) if Secret(v) then return "hidden" end return tostring(v) end
    P(format("stacking %s, gap %s, set to %s apart and %s across (from the game's plates at %sx%s)",
        ns.db.plateStacking and "on" or "off", Show(ns.db.plateStackGap), Show(stackUsed.v), Show(stackUsed.h),
        Show(stackUsed.w and math.floor(stackUsed.w + 0.5)), Show(stackUsed.ph and math.floor(stackUsed.ph + 0.5))))
    P(format("our plate %dx%d, the game's sized to %dx%d: %s", W, HP_H, HIT_W, HIT_H,
        not (C_NamePlate and C_NamePlate.SetNamePlateEnemySize) and "|cffff6666this client has no way to size them|r"
            or (sizedByUs and "done" or ("|cffff6666refused|r" .. (sizeError and (" - " .. sizeError) or "")))))
    -- the game's own plates on screen, as big as they really are
    local sizes = {}
    for plate, unit in pairs(unitOf) do
        if #sizes < 4 and plate.GetSize then
            local w, h = plate:GetSize()
            sizes[#sizes + 1] = format("%s %sx%s", unit, Show(w and math.floor(w + 0.5)), Show(h and math.floor(h + 0.5)))
        end
    end
    P("the game's plates: " .. (#sizes > 0 and table.concat(sizes, ", ") or "none showing (press V, near some enemies)"))
    -- every nameplate setting this client has about stacking and overlap, with its value
    local found = {}
    local list = (C_Console and C_Console.GetAllCommands and Safe(C_Console.GetAllCommands))
        or (ConsoleGetAllCommands and Safe(ConsoleGetAllCommands)) or {}
    for _, c in ipairs(type(list) == "table" and list or {}) do
        local name = type(c) == "table" and c.command or c
        if type(name) == "string" then
            local lower = name:lower()
            if lower:find("nameplate", 1, true) and (lower:find("motion") or lower:find("stack") or lower:find("overlap")
                or lower:find("scale")) then
                found[#found + 1] = name .. "=" .. Show(GetCV(name))
            end
        end
    end
    if #found == 0 then
        for _, name in ipairs({ "nameplateMotion", "nameplateOverlapV", "nameplateOverlapH", unpack(SCALES) }) do
            found[#found + 1] = name .. "=" .. Show(GetCV(name))
        end
    end
    table.sort(found)
    P("the client's stacking settings: " .. table.concat(found, ", "))
    if GetCV(STACK_TYPES) ~= nil then
        local enumName, enum = StackTypesEnum()
        local names = {}
        for k, v in pairs(enum or {}) do names[#names + 1] = format("%s=%s", tostring(k), Show(v)) end
        table.sort(names)
        P(format("%s switches on: %s; the game's kinds (%s): %s", STACK_TYPES, StackBits(), enumName or "no Enum found",
            #names > 0 and table.concat(names, ", ") or "-"))
    end
end

---------------------------------------------------------------------------
-- Commands
---------------------------------------------------------------------------
-- /hb plates debug: what the addon finds on your target's plate
function ns.ThreatPlatesDebug()
    -- (a figure the client hides from addons can't be printed: it says so)
    local function Show(v) if Secret(v) then return "hidden" end return tostring(v) end
    local P = function(t) ns.Print("|cff999999plates|r " .. t) end
    P(format("style %s, threat %s, threat API: detailed %s, situation %s", Show(Styled()), Show(On("threatPlates")),
        Show(UnitDetailedThreatSituation ~= nil), Show(UnitThreatSituation ~= nil)))
    if not UnitExists("target") then return P("no target - target an enemy and try again") end
    local plate, unit = TargetPlate()
    if not plate then return P("your target has no nameplate showing (press V for enemy nameplates)") end
    if plate.IsForbidden and plate:IsForbidden() then
        return P("|cffff6666your client won't let addons touch this nameplate (it's 'forbidden')|r")
    end
    P(format("plate found, unit %s (the game's own label on it: %s)", Show(unit), Show(plate.namePlateUnitToken)))
    local bar = HealthBar(plate)
    P("the game's health bar: " .. (bar and (plate.hbBarFrom or "?") or "not found"))
    if UnitDetailedThreatSituation then
        local tanking, s, scaled, raw, value = Safe(UnitDetailedThreatSituation, "player", "target")
        P(format("your threat on it: tanking %s, status %s, %s%%, raw %s, value %s", Show(tanking), Show(s),
            Show(scaled), Show(raw), Show(value)))
    end
    local status = unit and Threat(unit)
    P(format("so its threat bar is: %s; our plate shown %s", status and ({ [3] = "red", [2] = "yellow", [1] = "yellow", [0] = "green" })[status]
        or "not shown (not fighting you)", Show(plate.hb and plate.hb:IsShown())))
    P(format("health as the game reports it: target %s / %s, its plate (%s) %s / %s", Show(Safe(UnitHealth, "target")),
        Show(Safe(UnitHealthMax, "target")), Show(unit), Show(unit and Safe(UnitHealth, unit)), Show(unit and Safe(UnitHealthMax, unit))))
    local d = plate.hb
    if d then
        local okShare, share, from = pcall(HealthShare, d, unit or "target")
        if not okShare then share, from = nil, "an error: " .. Show(share) end
        local gb = HealthBar(plate)
        local gv = gb and gb.GetValue and gb:GetValue()
        local glo, ghi = nil, nil
        if gb and gb.GetMinMaxValues then glo, ghi = gb:GetMinMaxValues() end
        P(format("the game's bar: %s of %s-%s; our health %s (from %s)", Show(gv), Show(glo), Show(ghi), Show(share), Show(from)))
        P(format("our health bar: showing %s, heading to %s, lost chunk %s, text '%s', hidden figures %s", Show(d.hp:GetValue()), Show(d.goal),
            Show(d.trail:GetValue()), Show(d.hpText:GetText()), Show(d.secret)))
        local mark = GetRaidTargetIndex and Raw(GetRaidTargetIndex, unit or "target")
        P(format("raid marker: the game says %s; shown %s; the game's own marker icon %s", Show(mark), Show(d.raidSource),
            GameRaidFrame(plate) and "found" or "not found"))
        -- the cast bar: is it casting, are its times hidden, and what runs our bar
        local casting, spell, _, starts, _, _, channel = Casting(unit or "target")
        P(format("cast bar: %s; ours %s%s", not casting and "it isn't casting"
                or format("%s %s (its times %s)", channel and "channelling" or "casting", Show(spell), Secret(starts) and "hidden" or "known"),
            Ask(d.cast, "IsShown") and "showing" or "not showing", d.cast.hidden and (", run by the " .. d.cast.hidden) or ""))
        -- the debuffs: the game's frame for them, how many icons it shows, and how many the game lists
        local okDebuffs, why = pcall(function()
            local f = GameAuras(plate)
            local pool = f and f.auraItemFramePool
            P(format("debuffs: the game lists %d of yours on it; its debuff frame is %s, showing %s icon(s); our own row %s",
                #(unit and MyDebuffs(unit) or {}),
                not f and "not found" or (f.hbOn == d and f:GetParent() == d and "on our plate" or "still on its own plate"),
                Show(type(pool) == "table" and Ask(pool, "GetNumActive") or "?"), Ask(d.debuffs, "IsShown") and "showing" or "not used"))
        end)
        if not okDebuffs then P("debuffs: couldn't look - " .. tostring(why)) end
    end
    P("last error on a plate: " .. (lastError or "none"))
end

-- /hb plates markers: the raid marker on every plate - what the game says, what's shown
function ns.PlateMarkersDebug()
    local function Show(v) if Secret(v) then return "hidden" end return tostring(v) end
    local any = false
    EachPlate(function(unit, plate)
        any = true
        local d = plate.hb
        local f = GameRaidFrame(plate)
        local icon = f and RaidIconOf(f)
        ns.Print(format("|cff999999plates|r %s%s: the game says %s; shown %s; the game's icon %s%s",
            unit, Safe(UnitIsUnit, unit, "target") == true and " (target)" or "",
            Show(GetRaidTargetIndex and Raw(GetRaidTargetIndex, unit)), Show(d and d.raidSource),
            f and ((d and f.hbOn == d) and "beside our bar" or "with the game's plate") or "not found",
            f and format(" (%s, icon %s)", f:IsShown() and "shown" or "hidden", icon and (icon:IsShown() and "shown" or "hidden") or "?") or ""))
    end)
    if not any then ns.Print("|cff999999plates|r no nameplates showing (press V)") end
end

-- /hb plates test: your target's plate shows each threat colour in turn, two seconds each
function ns.ThreatPlatesTest()
    local plate, targetUnit = TargetPlate()
    if not plate then
        return ns.Print("Nameplates: target an enemy with its nameplate showing (V), then try again.")
    end
    if plate.IsForbidden and plate:IsForbidden() then
        return ns.Print("Nameplates: your client won't let addons draw on this nameplate.")
    end
    local unit = targetUnit or "target"
    local steps = { { 3, "red - you have aggro" }, { 2, "yellow - you're losing it" },
                    { 1, "yellow - you're about to pull it" }, { 0, "green - it's on someone else" } }
    for n, step in ipairs(steps) do
        C_Timer.After((n - 1) * 2, function()
            preview[unit] = step[1]
            Update(unit)
            ns.Print("Nameplates: " .. step[2])
        end)
    end
    C_Timer.After(#steps * 2, function()
        preview[unit] = nil
        Update(unit)
    end)
end

-- Another nameplate addon loaded: Hearthbound leaves nameplates to it (once, by itself -
-- the setting can be switched back on). nil when there's none.
local OTHER_PLATES = { "Plater", "Kui_Nameplates", "TidyPlates_ThreatPlates", "TidyPlates", "NeatPlates", "Platynator" }
local function OtherPlates()
    local loaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
    if loaded then
        for _, name in ipairs(OTHER_PLATES) do
            if Safe(loaded, name) == true then return name end
        end
    end
    local elv = rawget(_G, "ElvUI")
    local E = type(elv) == "table" and elv[1]
    local np = type(E) == "table" and type(E.private) == "table" and E.private.nameplates
    if type(np) == "table" and np.enable then return "ElvUI" end
end
ns.OtherNameplateAddon = OtherPlates -- (and for the tests)

table.insert(ns.inits, function()
    ns.On("PLAYER_LOGIN", function()
        local other = OtherPlates()
        if other and not ns.db.platesOffNoted then
            ns.db.platesOffNoted, ns.db.platesOff = other, true
            ns.Print(format("%s looks after your nameplates, so Hearthbound leaves them alone (Settings > Enemy nameplates to change that).", other))
            if ns.RefreshAll then C_Timer.After(1, ns.RefreshAll) end
        end
    end)
    -- once: the game's own debuffs back on its plates (ours show on Hearthbound plates)
    if not ns.db.threatPlatesV3 then
        ns.db.threatPlatesV3 = true
        ns.db.threatPlatesDebuffs = false
    end
    ns.On("NAME_PLATE_UNIT_ADDED", function(_, unit)
        local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and Safe(C_NamePlate.GetNamePlateForUnit, unit)
        if plate then
            -- (a plate moving to another enemy: forget whichever unit it had)
            for p, u in pairs(unitOf) do if u == unit and p ~= plate then unitOf[p] = nil end end
            unitOf[plate] = unit
        end
        Update(unit, "new")
    end)
    ns.On("NAME_PLATE_UNIT_REMOVED", function(_, unit)
        local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and Safe(C_NamePlate.GetNamePlateForUnit, unit)
        if not plate then
            for p, u in pairs(unitOf) do if u == unit then plate = p end end
        end
        if not plate then return end
        unitOf[plate] = nil
        if plate.hb then
            plate.hb.cast.ends, plate.hb.cast.hidden = nil, nil
            plate.hb.cast:Hide()
            plate.hb.threat.pulse:Stop()
            Try(MoveAuras, plate, nil)
            Try(AdoptRaid, plate, nil)
            plate.hb:Hide()
        end
        if plate.hbThreat then
            plate.hbThreat.pulse:Stop()
            plate.hbThreat:Hide()
        end
        if plate.hbDebuffs then plate.hbDebuffs:Hide() end
    end)
    -- the parts that change: health, names and levels, markers, casts, debuffs, threat
    for _, e in ipairs({ "UNIT_HEALTH", "UNIT_MAXHEALTH", "UNIT_HEALTH_FREQUENT" }) do
        ns.On(e, OnUnit(function(d, unit) Try(Health, d, unit) end))
    end
    for _, e in ipairs({ "UNIT_NAME_UPDATE", "UNIT_LEVEL", "UNIT_CLASSIFICATION_CHANGED", "UNIT_FACTION" }) do
        ns.On(e, OnUnit(function(d, unit)
            Try(Names, d, unit)
            Try(Colour, d, unit)
            Try(Health, d, unit)
        end))
    end
    for _, e in ipairs({ "UNIT_SPELLCAST_START", "UNIT_SPELLCAST_STOP", "UNIT_SPELLCAST_FAILED", "UNIT_SPELLCAST_INTERRUPTED",
                         "UNIT_SPELLCAST_DELAYED", "UNIT_SPELLCAST_CHANNEL_START", "UNIT_SPELLCAST_CHANNEL_STOP",
                         "UNIT_SPELLCAST_CHANNEL_UPDATE", "UNIT_SPELLCAST_INTERRUPTIBLE", "UNIT_SPELLCAST_NOT_INTERRUPTIBLE" }) do
        local one = OnUnit(function(d, unit) Try(Cast, d, unit) end)
        ns.On(e, function(event, unit)
            if not Secret(unit) then return one(event, unit) end
            -- (who's casting is hidden: a look at every plate)
            EachPlate(function(u, plate) if plate.hb and plate.hb:IsShown() and Styled() then Try(Cast, plate.hb, u) end end)
        end)
    end
    ns.On("UNIT_AURA", function(_, unit) if unit and unit:find("^nameplate") then Update(unit) end end)
    -- a marker placed or taken off: now, and again a moment later (the game may only have
    -- caught up with it then - it used to show only once you re-targeted)
    local function Markers()
        EachPlate(function(unit, plate) if plate.hb and plate.hb:IsShown() then Try(Raid, plate.hb, unit) end end)
    end
    ns.On("RAID_TARGET_UPDATE", function()
        Markers()
        C_Timer.After(0.1, Markers)
        C_Timer.After(0.5, Markers)
    end)
    ns.On("UNIT_THREAT_LIST_UPDATE", function(_, unit) if unit and unit:find("^nameplate") then Update(unit, "threat") end end)
    ns.On("UNIT_THREAT_SITUATION_UPDATE", function() UpdateAll("threat") end)
    ns.On("PLAYER_TARGET_CHANGED", function()
        EachPlate(function(unit, plate) if plate.hb and Styled() then Target(plate.hb, unit) end end)
        C_Timer.After(0, UpdateAll)
        UnitFrameGlows()
    end)
    ns.On("PLAYER_REGEN_ENABLED", function()
        C_Timer.After(0.2, UpdateAll)
        if stackPending then ApplyStacking() end
    end)
    ns.On("PLAYER_REGEN_DISABLED", function() UpdateAll("threat") end)
    -- the game works its plates' size out again now and then (its own settings): ours back after
    local driver = rawget(_G, "NamePlateDriverFrame")
    if driver and driver.UpdateNamePlateOptions and hooksecurefunc then
        hooksecurefunc(driver, "UpdateNamePlateOptions", function()
            if Styled() then
                if InCombatLockdown and InCombatLockdown() then stackPending = true else PlateSize() end
            end
        end)
    end
    ns.On("PLAYER_ENTERING_WORLD", function()
        UnitFrameGlows()
        ApplyStacking()
        C_Timer.After(0.5, Sweep)
    end)
    -- threat changes all the time in a fight: check every quarter second while you're in one;
    -- and health on every plate ten times a second (some clients send few health events)
    local elapsed, hpElapsed, sweepElapsed = 0, 0, 0
    local function PlateHealth(unit, plate)
        local d = plate.hb
        if d and d:IsShown() and not (plate.IsForbidden and plate:IsForbidden()) then Try(Health, d, unit) end
    end
    local ticker = CreateFrame("Frame")
    ticker:SetScript("OnUpdate", function(_, dt)
        elapsed, hpElapsed = elapsed + dt, hpElapsed + dt
        sweepElapsed = sweepElapsed + dt
        if sweepElapsed >= 1 then
            sweepElapsed = 0
            Sweep()
            if Styled() then Markers() end -- (and every second, in case an update was missed)
            CheckStacking()
        end
        if hpElapsed >= 0.1 and Styled() then
            hpElapsed = 0
            EachPlate(PlateHealth)
        end
        if elapsed < TICK then return end
        elapsed = 0
        if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then UpdateAll("threat") end
    end)
    table.insert(ns.refreshers, function()
        UpdateAll()
        UnitFrameGlows()
        ApplyStacking()
    end)
end)
