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
-- events, or the XP for killing one (matched by name). XP: the kill XP the XP
-- tracker counts (ns.AddXPSource). Gold: your money now, against when the run began.
-- A reset starts a new run: the game's "has been reset" message, or a boss you'd killed
-- seen alive again (your target, the mouse, a nameplate).
--
--   ns.DungeonRunState()   the run as it stands (also for the tests)
-- Faces: the Adventure Guide's model when this client's guide has the boss, else the
-- creature's own - which the game only has once you've been near it, so the window keeps
-- asking, takes it from the boss itself when you see it, and remembers it for next time.
--
--   /hb run                show it again (after closing it) / /hb run new: start again
--   /hb run faces          where each portrait's face comes from

local format = string.format
local Safe = ns.Safe

local SIZE, GAP, PER_ROW, PAD = 38, 6, 5, 12
local WIDTH = PAD * 2 + PER_ROW * SIZE + (PER_ROW - 1) * GAP
local CARRY_ON = 30 * 60 -- back in the same dungeon within this long: the same run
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

local function Run() return ns.cdb and ns.cdb.dungeonRun end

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
    if run.enteredAt then t = t + math.max(0, time() - run.enteredAt) end
    return t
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
    for _, b in ipairs(key and ns.DungeonBosses and ns.DungeonBosses(key) or {}) do
        bosses[#bosses + 1] = { name = b }
    end
    ns.cdb.dungeonRun = { name = name, key = key, started = time(), elapsed = 0, money = Safe(GetMoney) or 0,
                          xp = 0, kills = 0, bosses = bosses, rares = {} }
    return ns.cdb.dungeonRun
end

local function Boss(run, name)
    for _, b in ipairs(run.bosses) do
        if Same(b.name, name) then return b end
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

-- a boss or rare down: crossed off (a boss the list didn't have joins it)
local function Killed(name, isBoss)
    local run = Run()
    if not (run and run.enteredAt) or type(name) ~= "string" or ns.IsSecret(name) then return end
    local b = Boss(run, name)
    if not b and isBoss then
        b = { name = name }
        run.bosses[#run.bosses + 1] = b
    end
    for _, r in ipairs(run.rares) do
        if Same(r.name, name) then b = b or r end
    end
    if b and not b.killedAt then b.killedAt = Elapsed(run) end
    if ns.RefreshDungeonRun then ns.RefreshDungeonRun() end
end

-- coming in: a new run, or the one you were on carries on
local function Enter(name)
    local run = Run()
    -- the same dungeon, and you're still in it (a /reload) or were only out a short while
    local carry = run and Same(run.name, name) and not run.reset
        and (run.enteredAt or (run.leftAt and time() - run.leftAt < CARRY_ON))
    if not carry then run = NewRun(name) end
    run.enteredAt = run.enteredAt or time()
    run.leftAt = nil
    return run
end

local function Summary(run)
    -- (a rare spawn isn't always there: it counts only once it's down)
    local down, total, rares = 0, 0, 0
    for _, b in ipairs(run.bosses) do
        if RareSpawn(b) then
            if b.killedAt then rares = rares + 1 end
        else
            total = total + 1
            if b.killedAt then down = down + 1 end
        end
    end
    for _, r in ipairs(run.rares) do if r.killedAt then rares = rares + 1 end end
    local money = (Safe(GetMoney) or 0) - (run.money or 0)
    return format("%s: %s, %s XP from mobs, %s%s%s", run.name, Clock(Elapsed(run)), ns.Comma and ns.Comma(run.xp or 0) or (run.xp or 0),
        ns.Money and ns.Money(money, true) or tostring(money),
        total > 0 and format(", bosses %d/%d", down, total) or "",
        rares > 0 and format(", %d rare%s", rares, rares == 1 and "" or "s") or "")
end

local function Leave()
    local run = Run()
    if not (run and run.enteredAt) then return end
    run.elapsed = Elapsed(run)
    run.enteredAt = nil
    run.leftAt = time()
    if On() then ns.Print("Dungeon run - " .. Summary(run)) end
end

function ns.DungeonRunState() return Run() end

-- a boss you'd killed, seen alive: the dungeon's been reset - a new run, from now
local function SeenAlive(unit)
    local run = Run()
    if not (run and run.enteredAt) then return end
    local name = Safe(UnitName, unit)
    if type(name) ~= "string" or Safe(UnitIsDead, unit) ~= false or Safe(UnitCanAttack, "player", unit) ~= true then return end
    local b = Boss(run, name)
    if not (b and b.killedAt) then return end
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

-- what a boss looks like, learnt once the game has shown it: its creature display ID by
-- name (for every character), so its face is there from the start next time
local function Looks()
    ns.db.bossLooks = ns.db.bossLooks or {}
    return ns.db.bossLooks
end

-- the creature's NPC ID, for its model: known already (a rare), else by its name
local function NpcId(e)
    if e.npc then return e.npc end
    local ids = ns.QuestieIdsByName and ns.QuestieIdsByName("Npc", e.name)
    if type(ids) == "table" and ids[1] then e.npc = ids[1] end
    return e.npc
end

local Paint

-- the model's in: show it, and remember what it looks like (for next time - this one stays)
local function Learn(p)
    local e = p.entry
    if not e then return end
    p.face, p.tries = "model", 99
    local ok, display = pcall(p.model.GetDisplayInfo, p.model)
    if ok and type(display) == "number" and not ns.IsSecret(display) and display > 0 then
        Looks()[e.name:lower()] = display
        p.shownId, p.display = e.name .. "|" .. tostring(display), display
    end
end

local function Loaded(p)
    Learn(p)
    if p.entry then Paint(p, p.entry, p.rare) end
end

-- a round portrait: the creature's own 3D face in a ring, crossed off once it's down.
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
    -- (always shown, so it keeps loading; see-through until its model is in)
    p.model = CreateFrame("PlayerModel", nil, p)
    p.model:SetPoint("TOPLEFT", 3, -3)
    p.model:SetPoint("BOTTOMRIGHT", -3, 3)
    p.model:SetAlpha(0)
    pcall(p.model.SetScript, p.model, "OnModelLoaded", function() pcall(Loaded, p) end)
    -- a picture until then (or for good), cut round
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
    over:SetFrameLevel(p.model:GetFrameLevel() + 2)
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

-- load its model: by display ID (the guide's, or one learnt) or as its NPC
local function LoadModel(p)
    if p.display then
        pcall(p.model.SetDisplayInfo, p.model, p.display)
    elseif p.npc then
        pcall(p.model.SetCreature, p.model, p.npc)
    end
    pcall(p.model.SetPortraitZoom, p.model, 1)
    p.modelAt = GetTime()
end

-- its face: a 3D model - what it looked like before, the Adventure Guide's, or the creature's
-- own once the game has it to hand (asked again every few seconds, as the game only has a
-- creature once it's been near one) - and a picture till then: the guide's, its portrait
-- from when you saw it, or a skull
local function SetFace(p, e)
    local run = Run()
    local art = run and run.key and ns.DungeonBossArt and ns.DungeonBossArt(run.key)
    art = art and art[e.name:lower()]
    local learnt = Looks()[e.name:lower()]
    local display = learnt or (art and art.display)
    local npc = not display and NpcId(e) or nil
    local want = e.name .. "|" .. tostring(display or npc)
    if p.shownId ~= want then
        p.shownId, p.face, p.tries = want, nil, 0
        p.display, p.npc = display, npc
        p.source = learnt and "seen before" or display and "the Adventure Guide" or npc and ("its NPC, " .. npc) or nil
        p.model:ClearModel()
        p.modelAt = nil
        if display or npc then LoadModel(p) end
        if p.captured ~= e.name then
            p.captured = nil
            if art and art.icon then
                p.icon:SetTexture(art.icon)
                p.icon:SetTexCoord(0.2, 0.7, 0, 1) -- (the guide's pictures are wide: the face)
            else
                p.icon:SetTexture(SKULL)
                p.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            end
        end
    end
    -- not in yet: look again, and every few seconds ask the game again
    if p.face ~= "model" and p.modelAt then
        local ok, file = pcall(p.model.GetModelFileID, p.model)
        if ok and file and not ns.IsSecret(file) and file ~= 0 then
            Learn(p)
        elseif GetTime() - p.modelAt > 5 and (p.tries or 0) < 24 then
            p.tries = (p.tries or 0) + 1
            LoadModel(p)
        end
    end
end

-- how it looks: its face, and crossed off once it's down (any time, a fight too)
function Paint(p, e, rare)
    p.entry, p.rare = e, rare
    SetFace(p, e)
    local down = e.killedAt ~= nil
    local g = ns.color.gold
    p.ring:SetVertexColor(down and 0.45 or (rare and 0.55 or g[1]), down and 0.45 or (rare and 0.78 or g[2]),
        down and 0.47 or (rare and 1 or g[3]), 1)
    local model = p.face == "model"
    p.model:SetAlpha(model and (down and 0.4 or 1) or 0)
    p.icon:SetShown(not model)
    p.icon:SetDesaturated(down)
    p.icon:SetAlpha(down and 0.5 or 1)
    p.cross:SetShown(down)
end

-- one of the run's creatures in sight (your target, the mouse, a nameplate): the game has it
-- to hand now - its portrait, and its model from the creature itself
local function Seen(unit)
    local name = Safe(UnitName, unit)
    if type(name) ~= "string" then return end
    for _, p in ipairs(portraits) do
        local e = p.entry
        if e and p:IsShown() and Same(e.name, name) and p.face ~= "model" then
            if p.captured ~= e.name and SetPortraitTexture and pcall(SetPortraitTexture, p.icon, unit) then
                p.captured = e.name
                p.icon:SetTexCoord(0, 1, 0, 1)
            end
            if pcall(p.model.SetUnit, p.model, unit) then
                pcall(p.model.SetPortraitZoom, p.model, 1)
                p.modelAt, p.tries, p.source = GetTime(), 99, "seen now"
            end
            Paint(p, e, p.rare)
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
            local how = p.face == "model" and "model" or (p.captured and "portrait (seen)") or "picture"
            ns.Print(format("  %s%s: %s, from %s", e.name, p.rare and " (rare)" or "", how,
                p.source or "nothing yet - the face comes once you've seen it"))
        end
    end
    if not any then ns.Print("Dungeon run: no portraits showing.") end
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
    frame.title:SetText(ns.InlineIcon("Interface\\Icons\\INV_Misc_Key_14", 14) .. run.name)
    frame.time:SetText(Clock(Elapsed(run)))
    frame.xp:SetText(ns.Comma and ns.Comma(run.xp or 0) or tostring(run.xp or 0))
    local money = (Safe(GetMoney) or 0) - (run.money or 0)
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
        local ok, spawn = pcall(RareSpawn, b)
        if ok and spawn then rares[#rares + 1] = b else bosses[#bosses + 1] = b end
        if not ok then Oops(spawn) end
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
            known.npc = known.npc or r.id
        elseif r.name then
            run.rares[#run.rares + 1] = { name = r.name, npc = r.id, seen = true }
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
    -- the XP and kills the XP tracker counts, inside a dungeon: this run's
    if hooksecurefunc then
        hooksecurefunc(ns, "AddXPSource", function(kind, amount)
            local run = Run()
            if kind == "kill" and run and run.enteredAt and type(amount) == "number" then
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
    ns.On("PLAYER_REGEN_ENABLED", function() if held then ns.RefreshDungeonRun() end end)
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
    ns.On("PLAYER_TARGET_CHANGED", function() SeenAlive("target") Try(Seen, "target") end)
    ns.On("UPDATE_MOUSEOVER_UNIT", function() SeenAlive("mouseover") Try(Seen, "mouseover") end)
    ns.On("NAME_PLATE_UNIT_ADDED", function(_, unit) SeenAlive(unit) Try(Seen, unit) end)
    ns.On("PLAYER_ENTERING_WORLD", function() C_Timer.After(0.5, SafeWhere) end)
    ns.On("ZONE_CHANGED_NEW_AREA", function() C_Timer.After(0.5, SafeWhere) end)
    C_Timer.NewTicker(2, SpotRares)
    table.insert(ns.refreshers, SafeWhere)
end)
