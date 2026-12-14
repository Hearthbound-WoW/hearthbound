local ADDON_NAME, ns = ...

-- Dungeon run tracker: a small window while you're in a dungeon with how long the
-- run has taken, the XP your kills have given and the gold you've made, and the
-- dungeon's bosses as round portraits, each crossed off when it dies. Rares get a row of
-- their own, "not always there": the bosses that are rare spawns (QuestieDB's rank), and
-- rares you come across inside. Leaving prints the run's summary; coming
-- back to the same dungeon carries on with the same run (a /reload too).
--
-- Click a portrait to target that boss (or rare) when it's near enough, and mark it with a
-- skull - the portrait's own macro, as in the quest targets window (addons may not target
-- or mark by themselves). Those click buttons can't change in a fight: the portraits stay
-- put then (their crosses still update), and anything new is laid out once it's over.
--
-- Bosses: the dungeon journal's list (in kill order); killed from the game's boss
-- events, the XP for killing one, or seeing it dead (matched by name: at the top level there's
-- no XP for a kill, and not every boss has an event). XP: the kill XP the XP
-- tracker counts (ns.AddXPSource). Gold: your money now, against when the run began.
-- A reset starts a new run: the game's "has been reset" message, or a boss you'd killed
-- seen alive again (your target, the mouse, a nameplate).
--
--   ns.DungeonRunState()   the run as it stands (also for the tests)
-- Faces: flat pictures only - the game's own portrait of the boss, else the picture Hearthbound
-- ships, else (until you've seen it) a skull. Never 3D models: with live ones in this window,
-- this client's picture could stay on the loading screen for good when you left the dungeon.
--
-- "End run & post to party" stops the clock (and the XP and gold) where they are and posts
-- the run's line to your party; going in again after that is a new run.
--
--   /hb run                show it again (after closing it) / /hb run new: start again
--   /hb run faces          where each portrait's face comes from

local format = string.format
local Safe = ns.Safe

local SIZE, GAP, PER_ROW, PAD = 38, 6, 5, 12
local WIDTH = PAD * 2 + PER_ROW * SIZE + (PER_ROW - 1) * GAP
local CARRY_ON = 30 * 60 -- back in the same dungeon within this long: the same run
local GOT_UP = 5 * 60 -- a boss seen dead, then alive within this long: it got up, the dungeon wasn't reset
local MEDIA = "Interface\\AddOns\\Hearthbound\\Media\\"
local CROSS = "Interface\\RaidFrame\\ReadyCheck-NotReady"
local SKULL = "Interface\\Icons\\INV_Misc_Bone_ElfSkull_01"
local CIRCLE = "Interface\\CharacterFrame\\TempPortraitAlphaMask"

local SKULL_MARK = 8
local frame
local portraits = {}
local held = false -- a fight held the layout back: lay it out when it's over

local function Combat() return InCombatLockdown and InCombatLockdown() or false end

local function On() return ns.db and ns.db.dungeonRun ~= false end

-- The run, saved per character in its own place (runWindow). It used to share dungeonRun with
-- the dungeon timer (Tracking.lua), which wrote over it - a run saved there moves over once
local function Run()
    local c = ns.cdb
    if not c then return nil end
    local old = c.dungeonRun
    if not c.runWindow and type(old) == "table" and old.bosses then c.runWindow, c.dungeonRun = old, nil end
    return c.runWindow
end

-- in a dungeon now: its name (nil outside, or in a raid, battleground...)
local function DungeonHere()
    local inside, kind = Safe(IsInInstance)
    if not inside or (kind ~= "party" and kind ~= "raid") then return nil end
    local name = Safe(GetInstanceInfo)
    return type(name) == "string" and name ~= "" and name or nil
end

local function Same(a, b) return type(a) == "string" and type(b) == "string" and a:lower() == b:lower() end

local function Elapsed(run)
    local t = run.elapsed or 0
    if run.enteredAt and not run.ended then t = t + math.max(0, time() - run.enteredAt) end
    return t
end

-- the gold made: your money now (or when the run ended) against when it began
local function Made(run)
    return (run.moneyEnd or Safe(GetMoney) or 0) - (run.money or 0)
end

local function Clock(seconds)
    seconds = math.floor(seconds)
    if seconds >= 3600 then
        return format("%d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds % 3600 / 60), seconds % 60)
    end
    return format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

---------------------------------------------------------------------------
-- The run
---------------------------------------------------------------------------
local function NewRun(name)
    local key = ns.DungeonKeyForName and ns.DungeonKeyForName(name)
    local bosses = {}
    local names, wings = {}, {}
    if key and ns.DungeonBosses then names, wings = ns.DungeonBosses(key) end
    for i, b in ipairs(names or {}) do
        bosses[#bosses + 1] = { name = b, wing = wings and wings[i] or nil }
    end
    ns.cdb.runWindow = { name = name, key = key, started = time(), elapsed = 0, money = Safe(GetMoney) or 0,
                          xp = 0, kills = 0, bosses = bosses, rares = {}, names = 2 }
    return ns.cdb.runWindow
end

local function Boss(run, name)
    for _, b in ipairs(run.bosses) do
        if Same(b.name, name) then return b end
    end
end

-- A dungeon with wings (Scarlet Monastery, Dire Maul, Blackrock Spire, Stratholme) shows the
-- wing you're in, once it's clear which: a boss of it seen or killed. Until then, all of them
local function InWing(run, b)
    return not (run.wing and b.wing) or b.wing == run.wing or b.killedAt ~= nil
end

local function WingOf(run, name)
    local b = Boss(run, name)
    if b and b.wing and run.wing ~= b.wing then
        run.wing = b.wing
        return true
    end
end

-- a boss that's a rare spawn (QuestieDB's rank: rare, or rare elite) - it isn't always there
local RARE_RANKS = { [2] = true, [4] = true }
local function RareSpawn(e)
    if e.rareSpawn ~= nil then return e.rareSpawn end
    if not (ns.QuestieIdsByName and ns.QuestieGet) then return false end
    local ids, pending = ns.QuestieIdsByName("Npc", e.name)
    -- (QuestieDB not loaded, or its names not ready yet: ask again later)
    if pending or type(ids) ~= "table" then return false end
    local rare
    for _, id in ipairs(ids) do
        local rank = ns.QuestieGet("Npc", id, "rank")
        if RARE_RANKS[rank] then rare = rare ~= false elseif type(rank) == "number" then rare = false end
    end
    e.rareSpawn = rare == true
    return e.rareSpawn
end

-- a boss or rare down: crossed off (a boss the list didn't have joins it). bySight: only its
-- body was seen, and some get up again (SeenAlive)
local function Killed(name, isBoss, bySight)
    local run = Run()
    if not (run and run.enteredAt) or run.ended or type(name) ~= "string" or ns.IsSecret(name) then return end
    WingOf(run, name)
    local b = Boss(run, name)
    if not b and isBoss then
        b = { name = name }
        run.bosses[#run.bosses + 1] = b
    end
    for _, r in ipairs(run.rares) do
        if Same(r.name, name) then b = b or r end
    end
    if b and not b.killedAt then
        b.killedAt, b.bySight = Elapsed(run), bySight
    elseif b and not bySight then
        b.bySight = nil
    end
    if ns.RefreshDungeonRun then ns.RefreshDungeonRun() end
end

-- A run begun before the bosses had their own names ("Lower - Highlord Omokk", trash and all):
-- its list made again, with what you'd killed kept
local function Tidy(run)
    if run.names == 2 or not (run.key and ns.DungeonBosses) then return end
    local killed = {}
    for _, b in ipairs(run.bosses or {}) do
        if b.killedAt and type(b.name) == "string" then
            local own = b.name:match("^[^:]+: (.+)$") or b.name:match("^.- %- (.+)$") or b.name
            killed[own:lower()] = b.killedAt
        end
    end
    local names, wings = ns.DungeonBosses(run.key)
    local bosses = {}
    for i, n in ipairs(names or {}) do
        bosses[#bosses + 1] = { name = n, wing = wings and wings[i] or nil, killedAt = killed[n:lower()] }
    end
    run.bosses, run.names = bosses, 2
end

-- coming in: a new run, or the one you were on carries on
local function Enter(name)
    local run = Run()
    -- the same dungeon, and you're still in it (a /reload: an ended run stays ended) or were
    -- only out a short while (not after ending it: then it's a new run)
    local carry = run and Same(run.name, name) and not run.reset
        and (run.enteredAt or (not run.ended and run.leftAt and time() - run.leftAt < CARRY_ON))
    if not carry then run = NewRun(name) end
    Tidy(run)
    run.enteredAt = run.enteredAt or time()
    run.leftAt = nil
    return run
end

-- ", bosses 3/4, 1 rare" (a rare spawn isn't always there: it counts only once it's down)
local function Tally(run)
    local down, total, rares = 0, 0, 0
    for _, b in ipairs(run.bosses) do
        if not InWing(run, b) then
            -- (another wing's)
        elseif RareSpawn(b) then
            if b.killedAt then rares = rares + 1 end
        else
            total = total + 1
            if b.killedAt then down = down + 1 end
        end
    end
    for _, r in ipairs(run.rares) do if r.killedAt then rares = rares + 1 end end
    return (total > 0 and format(", bosses %d/%d", down, total) or "")
        .. (rares > 0 and format(", %d rare%s", rares, rares == 1 and "" or "s") or "")
end

local function XpText(run) return ns.Comma and ns.Comma(run.xp or 0) or tostring(run.xp or 0) end

local function Summary(run)
    local money = Made(run)
    return format("%s: %s, %s XP from mobs, %s%s", run.name, Clock(Elapsed(run)), XpText(run),
        ns.Money and ns.Money(money, true) or tostring(money), Tally(run))
end

-- gold as chat takes it: no colours ("1g 23s 45c")
local function PlainMoney(copper)
    copper = math.floor(copper)
    local sign = copper < 0 and "-" or ""
    copper = math.abs(copper)
    local g, s, c = math.floor(copper / 10000), math.floor(copper % 10000 / 100), copper % 100
    if g > 0 then return format("%s%dg %ds %dc", sign, g, s, c) end
    if s > 0 then return format("%s%ds %dc", sign, s, c) end
    return format("%s%dc", sign, c)
end

-- the run's line for party chat
function ns.DungeonRunChatLine(run)
    local kills = run.kills or 0
    return format("[Hearthbound] %s run: %s, %s XP from %d kill%s, %s gold%s", run.name, Clock(Elapsed(run)),
        XpText(run), kills, kills == 1 and "" or "s", PlainMoney(Made(run)), Tally(run))
end

local function Leave()
    local run = Run()
    if not (run and run.enteredAt) then return end
    run.elapsed = Elapsed(run)
    run.enteredAt = nil
    run.leftAt = time()
    if On() and not run.ended then ns.Print("Dungeon run - " .. Summary(run)) end
end

function ns.DungeonRunState() return Run() end

-- the party's channel: your party, else a dungeon finder group (nil: on your own)
local function PartyChannel()
    if not IsInGroup then return nil end
    if Safe(IsInGroup, LE_PARTY_CATEGORY_HOME) then return "PARTY" end
    if LE_PARTY_CATEGORY_INSTANCE and Safe(IsInGroup, LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
end

-- the run's stats to your party (just to you on your own); in a fight, once it's over
-- (addon chat is touchier in combat on this client)
local postHeld = false
local function Post(run)
    local channel = PartyChannel()
    if not channel then
        return ns.Print("Dungeon run - " .. Summary(run) .. " |cff8a8a8a(not in a group: just for you)|r")
    end
    if Combat() then
        postHeld = true
        return ns.Print("Dungeon run: posting to your party once the fight's over.")
    end
    postHeld = false
    local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
    if not (send and pcall(send, ns.DungeonRunChatLine(run), channel)) then
        ns.Print("Dungeon run: couldn't post to your party - " .. Summary(run))
    end
end

-- End run: the clock, XP and gold stop where they are, and the stats go to your party
-- (again on a second press)
local function EndRun()
    local run = Run()
    if not (run and run.enteredAt) then return end
    if not run.ended then
        run.elapsed = Elapsed(run)
        run.ended = time()
        run.moneyEnd = Safe(GetMoney) or 0
    end
    Post(run)
    if ns.RefreshDungeonRun then ns.RefreshDungeonRun() end
end
ns.EndDungeonRun = EndRun

-- one of the run's bosses or rares, seen dead: crossed off
local function SeenDead(unit)
    local run = Run()
    if not (run and run.enteredAt) or run.ended or Safe(UnitIsDead, unit) ~= true then return end
    local name = Safe(UnitName, unit)
    if type(name) ~= "string" or Safe(UnitIsPlayer, unit) == true then return end
    local e = Boss(run, name)
    for _, r in ipairs(run.rares) do if not e and Same(r.name, name) then e = r end end
    if e and not e.killedAt then Killed(name, false, true) end
end

-- what the game doesn't tell of as it happens: looked at every second while you're inside
local WATCHED = { "target", "focus", "mouseover", "boss1", "boss2", "boss3", "boss4", "boss5",
    "party1target", "party2target", "party3target", "party4target" }
local function WatchUnits()
    local run = Run()
    if not (run and run.enteredAt) or run.ended then return end
    for _, unit in ipairs(WATCHED) do SeenDead(unit) end
end

-- a boss you'd killed, seen alive: the dungeon's been reset - a new run, from now
local function SeenAlive(unit)
    local run = Run()
    if not (run and run.enteredAt) or run.ended then return end
    local name = Safe(UnitName, unit)
    if type(name) ~= "string" or Safe(UnitIsDead, unit) ~= false or Safe(UnitCanAttack, "player", unit) ~= true then return end
    local b = Boss(run, name)
    if not (b and b.killedAt) then return end
    -- only its body seen, and not long ago: it got up again (Mograine, with Whitemane's help)
    if b.bySight and Elapsed(run) - b.killedAt < GOT_UP then
        b.killedAt, b.bySight = nil, nil
        if ns.RefreshDungeonRun then ns.RefreshDungeonRun() end
        return
    end
    NewRun(run.name).enteredAt = time()
    ns.Print("Dungeon run: " .. name .. " is alive again - the dungeon was reset, so this is a new run.")
    if ns.RefreshDungeonRun then ns.RefreshDungeonRun() end
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------
local function Stat(parent, label, x)
    local l = ns.Text(parent, 9, ns.color.dim)
    l:SetPoint("TOPLEFT", x, -30)
    l:SetText(label)
    local v = ns.Text(parent, 13, ns.color.text, nil, nil, true)
    v:SetPoint("TOPLEFT", l, "BOTTOMLEFT", 0, -2)
    return v
end

-- a round portrait: the creature's face in a ring, crossed off once it's down.
-- Clicking it runs its macro: target that creature, and mark it with a skull
local function Portrait(i)
    local p = portraits[i]
    if p then return p end
    p = CreateFrame("Button", nil, frame, "SecureActionButtonTemplate")
    p:SetSize(SIZE, SIZE)
    p:RegisterForClicks("AnyUp", "AnyDown")
    p:SetAttribute("type1", "macro")
    local hl = p:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetTexture(MEDIA .. "Ring")
    hl:SetVertexColor(1, 1, 1, 0.5)
    p.back = p:CreateTexture(nil, "BACKGROUND")
    p.back:SetAllPoints()
    p.back:SetTexture(MEDIA .. "Ring")
    p.back:SetVertexColor(0, 0, 0, 0.6)
    -- its face, cut round
    p.icon = p:CreateTexture(nil, "ARTWORK")
    p.icon:SetPoint("TOPLEFT", 3, -3)
    p.icon:SetPoint("BOTTOMRIGHT", -3, 3)
    pcall(function()
        local mask = p:CreateMaskTexture()
        mask:SetTexture(CIRCLE, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(p.icon)
        p.icon:AddMaskTexture(mask)
    end)
    -- the corners round the face, in the window's colour, and the ring over them
    local over = CreateFrame("Frame", nil, p)
    over:SetAllPoints()
    over:SetFrameLevel(p:GetFrameLevel() + 2)
    p.mask = over:CreateTexture(nil, "ARTWORK")
    p.mask:SetAllPoints()
    p.mask:SetTexture(MEDIA .. "RoundMask")
    p.mask:SetVertexColor(ns.color.bg[1], ns.color.bg[2], ns.color.bg[3], 1)
    p.ring = over:CreateTexture(nil, "OVERLAY")
    p.ring:SetAllPoints()
    p.ring:SetTexture(MEDIA .. "Ring")
    p.cross = over:CreateTexture(nil, "OVERLAY", nil, 2)
    p.cross:SetSize(SIZE * 0.6, SIZE * 0.6)
    p.cross:SetPoint("CENTER")
    p.cross:SetTexture(CROSS)
    p:HookScript("OnEnter", function(self)
        local e = self.entry
        if not e then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(e.name, 1, 1, 1)
        if self.rare then
            GameTooltip:AddLine(e.seen and "Rare - it's here this time" or "Rare - it isn't always there", 0.55, 0.78, 1)
        end
        if e.killedAt then
            GameTooltip:AddLine("Killed " .. Clock(e.killedAt) .. " into the run", 0.45, 0.85, 0.45)
        else
            GameTooltip:AddLine("Not killed yet", 0.8, 0.8, 0.8)
            GameTooltip:AddLine("Click: target it (when it's near enough) and mark it with a skull.", 0.6, 0.6, 0.6, true)
        end
        GameTooltip:Show()
    end)
    p:HookScript("OnLeave", function() GameTooltip:Hide() end)
    portraits[i] = p
    return p
end

-- its click: target it by name, then the skull on it (only on a living enemy; clear first,
-- so a miss doesn't mark whatever you had targeted). Out of combat only (a secure button)
local function Macro(p, e)
    local macro = "/cleartarget\n/targetexact " .. e.name
    if ns.db.targetSkull ~= false then macro = macro .. "\n/tm [exists,harm,nodead] " .. SKULL_MARK end
    if p.macro ~= macro then
        p:SetAttribute("macrotext1", macro)
        p.macro = macro
    end
end

-- the game's own flat portrait of a creature, by its display ID (false: it has none to give)
local function GamePortrait(icon, display)
    local draw = rawget(_G, "SetPortraitTextureFromCreatureDisplayID")
    if not (draw and display) then return false end
    icon:SetTexture(nil)
    return pcall(draw, icon, display) and icon:GetTexture() ~= nil
end

-- its face, drawn once for each creature: the game's portrait of the look it's known by
-- (BossLooks.lua, the Adventure Guide's, or one an earlier version learnt), the picture
-- Hearthbound ships (Media\Bosses), the guide's picture, or a skull - till you see it (Seen)
local function SetFace(p, e)
    if p.faceOf == e.name then return end
    p.faceOf = e.name
    local name = e.name:lower()
    local run = Run()
    local art = run and run.key and ns.DungeonBossArt and ns.DungeonBossArt(run.key)
    art = art and art[name]
    -- (a learnt look comes last: some were learnt from the boss that had the portrait before)
    local shipped, learnt = ns.BOSS_LOOKS and ns.BOSS_LOOKS[name], ns.db.bossLooks and ns.db.bossLooks[name]
    local display = shipped or (art and art.display) or learnt
    p.display = display
    if GamePortrait(p.icon, display) then
        p.face = "portrait"
        p.source = shipped and "Hearthbound's list" or display ~= learnt and "the Adventure Guide" or "seen before"
        p.icon:SetTexCoord(0, 1, 0, 1)
    elseif display and ns.BOSS_PICTURES and ns.BOSS_PICTURES[display] then
        p.face, p.source = "picture", "Hearthbound's pictures"
        p.icon:SetTexture(MEDIA .. "Bosses\\" .. display)
        p.icon:SetTexCoord(0, 1, 0, 1)
    elseif art and art.icon then
        p.face, p.source = "guide", "the Adventure Guide"
        p.icon:SetTexture(art.icon)
        p.icon:SetTexCoord(0.2, 0.7, 0, 1) -- (the guide's pictures are wide: the face)
    else
        p.face, p.source = "skull", nil
        p.icon:SetTexture(SKULL)
        p.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
end

-- how it looks: its face, and crossed off once it's down (any time, a fight too)
local function Paint(p, e, rare)
    p.entry, p.rare = e, rare
    SetFace(p, e)
    local down = e.killedAt ~= nil
    local g = ns.color.gold
    p.ring:SetVertexColor(down and 0.45 or (rare and 0.55 or g[1]), down and 0.45 or (rare and 0.78 or g[2]),
        down and 0.47 or (rare and 1 or g[3]), 1)
    p.icon:SetDesaturated(down)
    p.icon:SetAlpha(down and 0.5 or 1)
    p.cross:SetShown(down)
end

-- one of the run's creatures in sight (your target, the mouse, a nameplate): one that's still
-- a skull gets its portrait now, as your target's frame does
local function Seen(unit)
    local name = Safe(UnitName, unit)
    if type(name) ~= "string" then return end
    -- (one of a wing's bosses: that's the wing you're in)
    local run = Run()
    if run and run.enteredAt and not run.ended and WingOf(run, name) then ns.RefreshDungeonRun() end
    for _, p in ipairs(portraits) do
        local e = p.entry
        if e and p:IsShown() and Same(e.name, name) and p.face == "skull" and SetPortraitTexture
            and pcall(SetPortraitTexture, p.icon, unit) then
            p.face, p.source = "portrait", "seen now"
            p.icon:SetTexCoord(0, 1, 0, 1)
        end
    end
end

local function Show(p, e, rare)
    Paint(p, e, rare)
    Macro(p, e)
    p:Show()
end

-- /hb run faces: where each portrait's face comes from (for a portrait that's only a skull)
local function FacesReport()
    local any = false
    for _, p in ipairs(portraits) do
        local e = p.entry
        if e and p:IsShown() then
            any = true
            ns.Print(format("  %s%s: %s, from %s", e.name, p.rare and " (rare)" or "", p.face,
                p.source or "nothing yet - the face comes once you've seen it"))
        end
    end
    if not any then ns.Print("Dungeon run: no portraits showing.") end
    local n = 0
    for _ in pairs(ns.BOSS_LOOKS or {}) do n = n + 1 end
    ns.Print(n > 0 and format("  (Hearthbound's list of faces: %d bosses)", n)
        or "  Hearthbound's list of faces isn't loaded - restart the game (a /reload doesn't load new files).")
end

local function Build()
    frame = CreateFrame("Frame", "HearthboundDungeonRun", UIParent, ns.BACKDROP)
    frame:SetSize(WIDTH, 120)
    ns.Window(frame, { ns.color.bg[1], ns.color.bg[2], ns.color.bg[3], 0.94 }, { sheen = 50 })
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function(self) if not Combat() then self:StartMoving() end end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        ns.db.positions = ns.db.positions or {}
        ns.db.positions.dungeonRun = { p, rp, x, y }
    end)
    local pos = ns.db.positions and ns.db.positions.dungeonRun
    if pos then frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else frame:SetPoint("TOPLEFT", 260, -140) end
    frame.title = ns.Text(frame, 12, ns.color.gold, nil, nil, true)
    frame.title:SetPoint("TOPLEFT", PAD, -10)
    frame.title:SetPoint("RIGHT", -28, 0)
    frame.title:SetJustifyH("LEFT")
    frame.title:SetWordWrap(false)
    local close = ns.CreateButton(frame, "x", 18, 18, function()
        local run = Run()
        if run then run.hidden = true end
        if Combat() then
            held = true
            return ns.Print("Dungeon run: it closes when the fight's over.")
        end
        frame:Hide()
        ns.Print("Dungeon run hidden - |cffc79c6e/hb run|r brings it back.")
    end)
    close:SetPoint("TOPRIGHT", -5, -5)
    local third = math.floor((WIDTH - PAD * 2) / 3)
    frame.time = Stat(frame, "Time", PAD)
    frame.xp = Stat(frame, "Mobs XP", PAD + third)
    frame.gold = Stat(frame, "Gold", PAD + third * 2)
    frame.rule = frame:CreateTexture(nil, "ARTWORK")
    ns.HeaderRule(frame.rule)
    frame.rule:SetHeight(1)
    frame.rule:SetPoint("TOPLEFT", PAD, -64)
    frame.rule:SetPoint("TOPRIGHT", -PAD, -64)
    frame.rareLabel = ns.Text(frame, 10, ns.color.gold, nil, nil, true)
    frame.rareLabel:SetText("Rares  |cff8a8a8a- not always there|r")
    frame.endRun = ns.CreateButton(frame, "End run & post to party", WIDTH - PAD * 2, 20, EndRun)
    local elapsed = 0
    frame:SetScript("OnUpdate", function(_, dt)
        elapsed = elapsed + dt
        if elapsed < 1 then return end
        elapsed = 0
        ns.RefreshDungeonRun()
    end)
    frame:Hide()
end

-- something that went wrong: the window carries on where it can, and says so once (for a
-- bug report)
local oops = false
local function Oops(err)
    if oops then return end
    oops = true
    ns.Print("Dungeon run hit an error - please send this: " .. tostring(err))
end

local function Try(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then Oops(err) end
end

function ns.RefreshDungeonRun()
    local run = Run()
    local combat = Combat()
    if not (frame and run and run.enteredAt and On() and not run.hidden) then
        if frame and frame:IsShown() then
            if combat then held = true else frame:Hide() end
        end
        return
    end
    frame.title:SetText(ns.InlineIcon("Interface\\Icons\\INV_Misc_Key_14", 14) .. run.name
        .. (run.ended and "  |cff8a8a8a(ended)|r" or ""))
    frame.time:SetText(Clock(Elapsed(run)))
    frame.xp:SetText(ns.Comma and ns.Comma(run.xp or 0) or tostring(run.xp or 0))
    local money = Made(run)
    frame.gold:SetText(ns.Money and ns.Money(math.max(0, money)) or tostring(money))
    if combat then
        -- the click buttons can't move, come or go in a fight: just what they show
        for _, p in ipairs(portraits) do
            if p:IsShown() and p.entry then Try(Paint, p, p.entry, p.rare) end
        end
        held = true
        return
    end
    held = false
    -- the bosses, five to a row, then the rares under their own label: the bosses that are
    -- rare spawns (not always there), then the rares met inside
    local bosses, rares = {}, {}
    for _, b in ipairs(run.bosses) do
        if InWing(run, b) then -- (another wing's: not shown)
            local ok, spawn = pcall(RareSpawn, b)
            if ok and spawn then rares[#rares + 1] = b else bosses[#bosses + 1] = b end
            if not ok then Oops(spawn) end
        end
    end
    for _, r in ipairs(run.rares) do rares[#rares + 1] = r end
    local i, y = 0, -72
    local function Lay(list, rare)
        for n, e in ipairs(list) do
            i = i + 1
            local p = Portrait(i)
            local col = (n - 1) % PER_ROW
            if n > 1 and col == 0 then y = y - SIZE - GAP end
            p:ClearAllPoints()
            p:SetPoint("TOPLEFT", PAD + col * (SIZE + GAP), y)
            Try(Show, p, e, rare)
            p:Show()
        end
        if #list > 0 then y = y - SIZE - GAP end
    end
    Lay(bosses, false)
    if #rares > 0 then
        frame.rareLabel:ClearAllPoints()
        frame.rareLabel:SetPoint("TOPLEFT", PAD, y - 2)
        frame.rareLabel:Show()
        y = y - 18
        Lay(rares, true)
    else
        frame.rareLabel:Hide()
    end
    for n = i + 1, #portraits do portraits[n]:Hide() end
    -- the button under them all
    frame.endRun.text:SetText(run.ended and "Post the run to party again" or "End run & post to party")
    frame.endRun:ClearAllPoints()
    frame.endRun:SetPoint("TOPLEFT", PAD, y - 2)
    y = y - 2 - 20 - GAP
    frame:SetHeight(-y + PAD - GAP + 2)
    frame:Show()
end

---------------------------------------------------------------------------
-- Following the game
---------------------------------------------------------------------------
local function Where()
    local name = DungeonHere()
    local run = Run()
    if name and On() then
        local was = run and run.enteredAt and run
        run = Enter(name)
        if not was then run.hidden = nil end
        if not frame then Build() end
    elseif run and run.enteredAt then
        Leave()
    end
    ns.RefreshDungeonRun()
end

local function SafeWhere()
    local ok, err = pcall(Where)
    if not ok then Oops(err) end
    return ok, err
end

-- rares you come across inside: into the run's own row
local function SpotRares()
    local run = Run()
    if not (run and run.enteredAt and ns.RaresNearby) then return end
    for _, r in ipairs(ns.RaresNearby()) do
        local known = Boss(run, r.name)
        for _, e in ipairs(run.rares) do if Same(e.name, r.name) then known = e end end
        if known then
            known.seen = true -- (a rare-spawn boss: it's up this time)
        elseif r.name then
            run.rares[#run.rares + 1] = { name = r.name, seen = true }
        end
    end
end

-- /hb run: show it again; /hb run new: start the run over
local function RunCommand(arg)
    local name = DungeonHere()
    if arg == "faces" then return FacesReport() end
    if arg == "new" and name then
        NewRun(name).enteredAt = time()
        if not frame then Build() end
        ns.Print("Dungeon run started over.")
    elseif not name then
        local run = Run()
        return ns.Print(run and ("Last dungeon run - " .. Summary(run)) or "No dungeon run yet - it starts when you go into a dungeon.")
    end
    local run = Run()
    if run then run.hidden = nil end
    Where() -- (builds the window if it never was)
    if not (frame and frame:IsShown()) then
        run = Run()
        ns.Print(format("Dungeon run: not showing - in %s, setting %s, run %s, window %s%s.", tostring(name),
            On() and "on" or "off", run and (run.enteredAt and "going" or "not going") or "none",
            frame and "made" or "not made", Combat() and ", in a fight" or ""))
    end
end

function ns.DungeonRunCommand(arg)
    local ok, err = pcall(RunCommand, arg)
    if not ok then ns.Print("Dungeon run hit an error - please send this: " .. tostring(err)) end
end

table.insert(ns.inits, function()
    Run() -- (a run saved where the dungeon timer keeps its own: moved before the timer sees it)
    -- the XP and kills the XP tracker counts, inside a dungeon: this run's
    if hooksecurefunc then
        hooksecurefunc(ns, "AddXPSource", function(kind, amount)
            local run = Run()
            if kind == "kill" and run and run.enteredAt and not run.ended and type(amount) == "number" then
                run.xp = (run.xp or 0) + amount
                run.kills = (run.kills or 0) + 1
            end
        end)
        hooksecurefunc(ns, "RecordKillType", function(name) Killed(name, false) end)
    end
    ns.On("ENCOUNTER_END", function(_, _, name, _, _, success)
        if success == 1 or success == true then Killed(name, true) end
    end)
    ns.On("BOSS_KILL", function(_, _, name) Killed(name, true) end)
    ns.On("PLAYER_REGEN_ENABLED", function()
        if held then ns.RefreshDungeonRun() end
        local run = Run()
        if postHeld and run then Post(run) end
    end)
    -- a reset: the game says so ("Wailing Caverns has been reset."), and the next time in is a new run
    local said = rawget(_G, "INSTANCE_RESET_SUCCESS") or "%s has been reset."
    local pattern = "^" .. said:gsub("([%(%)%.%[%]%*%+%-%?%^%$])", "%%%1"):gsub("%%s", "(.+)") .. "$"
    ns.On("CHAT_MSG_SYSTEM", function(_, msg)
        if type(msg) ~= "string" or ns.IsSecret(msg) then return end
        local name = msg:match(pattern)
        local run = Run()
        if name and run and Same(run.name, name) then run.reset = true end
    end)
    -- ...or a boss you'd killed turns up alive
    -- (and one in sight: the game has it to hand now, for its face)
    ns.On("PLAYER_TARGET_CHANGED", function() SeenAlive("target") SeenDead("target") Try(Seen, "target") end)
    ns.On("UPDATE_MOUSEOVER_UNIT", function() SeenAlive("mouseover") SeenDead("mouseover") Try(Seen, "mouseover") end)
    ns.On("NAME_PLATE_UNIT_ADDED", function(_, unit) SeenAlive(unit) SeenDead(unit) Try(Seen, unit) end)
    -- (a nameplate goes as its creature dies, and can still be asked about then)
    ns.On("NAME_PLATE_UNIT_REMOVED", function(_, unit) SeenDead(unit) end)
    ns.On("PLAYER_ENTERING_WORLD", function() C_Timer.After(0.5, SafeWhere) end)
    ns.On("ZONE_CHANGED_NEW_AREA", function() C_Timer.After(0.5, SafeWhere) end)
    C_Timer.NewTicker(2, SpotRares)
    C_Timer.NewTicker(1, WatchUnits)
    table.insert(ns.refreshers, SafeWhere)
end)
