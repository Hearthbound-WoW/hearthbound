# Nameplates (NamePlates.lua) in the fake WoW (wowmock.lua): Hearthbound's own plate
# (name line, health, threat, cast bar, raid marker, target, debuffs) in place of
# the game's art, the game's plate kept with the style off, your unit frames left
# alone, and the preview and debug commands.  Run: python Tests/nameplate_tests.py
import os
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


L = LuaRuntime(unpack_returned_tuples=True)
L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
L.execute("""
MOCK.plates, MOCK.threat, MOCK.auras, MOCK.casts = {}, {}, {}, {}
MOCK.group, MOCK.target = false, nil
local function Plate(unit, boxed)
    local p = MOCK.New("Frame", UIParent)
    p.UnitFrame = MOCK.New("Button", p)
    local holder = p.UnitFrame
    if boxed then
        p.UnitFrame.HealthBarsContainer = MOCK.New("Frame", p.UnitFrame)
        holder = p.UnitFrame.HealthBarsContainer
    end
    holder.healthBar = MOCK.New("StatusBar", holder)
    holder.healthBar:SetStatusBarColor(0.9, 0.1, 0.1)
    p.UnitFrame.name = MOCK.New("FontString", p.UnitFrame)
    p.UnitFrame.BuffFrame = MOCK.New("Frame", p.UnitFrame)
    -- its debuff rows, hung off the game's name and health bar (as the game does), keeping their
    -- anchors so we can see where they end up - but, like the game, never letting an addon ask
    local bf = p.UnitFrame.BuffFrame
    bf.DebuffListFrame = MOCK.New("Frame", bf)
    bf.CrowdControlListFrame = MOCK.New("Frame", bf)
    for _, f in ipairs({ bf, bf.DebuffListFrame, bf.CrowdControlListFrame }) do
        f._points = {}
        f.SetAllPoints = function(self, to) self._points = { { "ALL", to } } end
        f.SetPoint = function(self, point, rel, relPoint, x, y) table.insert(self._points, { point, rel, relPoint, x, y }) end
        f.ClearAllPoints = function(self) self._points = {} end
        for _, ask in ipairs({ "GetNumPoints", "GetPoint", "GetWidth", "GetHeight", "GetSize", "GetRect" }) do
            f[ask] = function() error("Action[FrameMeasurement] failed because[Can't measure restricted regions]") end
        end
    end
    bf:SetAllPoints(p.UnitFrame)
    bf.DebuffListFrame:SetPoint("LEFT", holder.healthBar, "LEFT", 0, 0)
    bf.DebuffListFrame:SetPoint("BOTTOM", p.UnitFrame.name, "TOP", 0, 0)
    bf.CrowdControlListFrame:SetPoint("LEFT", holder.healthBar, "RIGHT", 5, 0)
    -- (no p.namePlateUnitToken: like the user's client, the plate doesn't say which unit it shows)
    MOCK.plates[unit] = p
    return p
end
MOCK.Plate = Plate
Plate("nameplate1")
Plate("nameplate2")
PlayerFrameFlash = MOCK.New("Texture", UIParent)
TargetFrameFlash = MOCK.New("Texture", UIParent)
C_NamePlate = {
    GetNamePlateForUnit = function(u)
        if u == "target" then return MOCK.target and MOCK.plates[MOCK.target] end
        return MOCK.plates[u]
    end,
    GetNamePlates = function() local t = {} for k, p in pairs(MOCK.plates) do t[#t + 1] = p end return t end,
}
C_UnitAuras = { GetAuraDataByIndex = function(u, i) return (MOCK.auras[u] or {})[i] end }
IsInGroup = function() return MOCK.group end
UnitCanAttack = function() return true end
UnitExists = function(u) return u == "target" and MOCK.target ~= nil end
UnitIsUnit = function(a, b) return b == "target" and MOCK.target == a end
UnitName = function(u) return u == "nameplate1" and "Ornery Galestrider" or "Dustwind Harpy" end
UnitLevel = function(u) return u == "player" and 12 or 9 end
UnitClassification = function(u) return u == "nameplate2" and "elite" or "normal" end
UnitHealth = function(u) return u == "nameplate1" and 35 or 100 end
UnitHealthMax = function() return 100 end
UnitReaction = function() return 2 end
UnitIsPlayer = function() return false end
UnitIsTapDenied = function() return false end
UnitCastingInfo = function(u) local c = MOCK.casts[u] if c then return c[1], "", c[2], 1000000, 1003000, false, 1, c[3] end end
GetRaidTargetIndex = function(u) return u == "nameplate1" and 8 or nil end
SetRaidTargetIconTexture = function(t, i) t._raid = i end
UnitDetailedThreatSituation = function(_, u)
    local t = MOCK.threat[u]
    if not t then return nil end
    return t[1], t[2], t[3], t[3], 100
end
""")
G = L.globals()
ns = L.table()
load = L.eval("""function(src, name, ns)
    local fn, err = load(src, "@" .. name)
    if not fn then return false, err end
    local ok, e = pcall(fn, "Hearthbound", ns)
    return ok, e
end""")
for f in [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]:
    ok, err = load(open(os.path.join(ADDON, f), encoding="utf-8").read(), f, ns)
    if not ok:
        print("load", f, err)
fire = L.eval("""function(event, ...)
    local args = { ... }
    for _, f in ipairs(MOCK.frames) do
        local fn = rawget(f, "_scripts") and f._scripts.OnEvent
        local ev = rawget(f, "_events")
        if type(ev) ~= "table" then ev = nil end
        if fn and (not ev or ev[event]) then
            local ok, err = pcall(fn, f, event, table.unpack(args))
            if not ok then print("event error", event, err) end
        end
    end
end""")
fire("ADDON_LOADED", "Hearthbound")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD", True, False)
for u in ("nameplate1", "nameplate2"):
    fire("NAME_PLATE_UNIT_ADDED", u)
p1, p2 = G.MOCK.plates["nameplate1"], G.MOCK.plates["nameplate2"]
d1, d2 = p1.hb, p2.hb


def rgb(c):
    return tuple(round(v, 2) for v in list(c.values())[:3])


# Hearthbound's own plate
check("Hearthbound plate drawn, the game's plate art hidden", d1 is not None and d1._shown and p1.UnitFrame._alpha == 0,
      (d1 and d1._shown, p1.UnitFrame._alpha))
print("   name line:", d1.level._text, d1.name._text, "| elite:", d2.level._text, d2.name._text)
check("name line: the level (coloured), then the name", "9" in d1.level._text and d1.name._text == "Ornery Galestrider", (d1.level._text, d1.name._text))
check("...an elite gets a +", "9+" in d2.level._text, d2.level._text)
check("health bar at 35%, hostile red, 35% shown", round(d1.hp._value, 2) == 0.35 and rgb(d1.hp._color)[0] > 0.6 and d1.hpText._text == "35%",
      (d1.hp._value, rgb(d1.hp._color), d1.hpText._text))
check("...and its health as a number on the left", d1.hpNum._text == "35", d1.hpNum._text)
check("...a full one: its number and 100%", d2.hpText._text == "100%" and d2.hpNum._text == "100", (d2.hpNum._text, d2.hpText._text))
src = open(os.path.join(ADDON, "NamePlates.lua"), encoding="utf-8").read()
check("...the number at the bar's left end, the % at its right",
      'd.hpNum:SetPoint("LEFT", d, "LEFT", 4, 0)' in src and 'd.hpText:SetPoint("RIGHT", d, "RIGHT", -4, 0)' in src)
p1.UnitFrame.SetAlpha(p1.UnitFrame, 1)
check("the game's art stays hidden when it resets its alpha", p1.UnitFrame._alpha == 0, p1.UnitFrame._alpha)
check("raid marker shown (skull)", d1.raid._shown and d1.raid._raid == 8)
check("no threat outside a fight", not d1.threat._shown)
# threat
G.MOCK.threat["nameplate1"] = L.table_from({1: True, 2: 3, 3: 100})
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
check("you have aggro: the threat line in the bar, full and red", d1.threat._shown and d1.threat._value == 1 and rgb(d1.threat._color)[0] > 0.8,
      (d1.threat._shown, d1.threat._value))
e = rgb(d1.edges[1]._color)
check("...and the plate's border goes red too", e[0] > 0.8 and e[1] < 0.3, e)
G.MOCK.threat["nameplate1"] = L.table_from({1: True, 2: 2, 3: 100})
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
check("losing it: yellow line and border, breathing", rgb(d1.threat._color)[1] > 0.6 and rgb(d1.edges[1]._color)[1] > 0.6 and d1.threat.pulse._playing)
G.MOCK.group = True
G.MOCK.threat["nameplate1"] = L.table_from({1: False, 2: 0, 3: 40})
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
check("on someone else: green, 40% filled, 40% beside it in a group", rgb(d1.threat._color)[1] > 0.7 and d1.threat._value == 0.4
      and d1.threat.text._text == "40%")
G.MOCK.group = False
# the health bar takes the threat colour too, so aggro shows at a glance
HOSTILE = (0.9, 0.22, 0.18)
for status, word in ((3, "aggro: red"), (2, "losing it: yellow"), (0, "on someone else: green")):
    G.MOCK.threat["nameplate1"] = L.table_from({1: status == 3, 2: status, 3: 100 if status else 40})
    fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
    check(f"health bar in the threat colour - {word}", rgb(d1.hp._color) == rgb(d1.threat._color),
          (rgb(d1.hp._color), rgb(d1.threat._color)))
G.MOCK.threat["nameplate1"] = None
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
check("out of the fight: back to the enemy's own colour", rgb(d1.hp._color) == HOSTILE, rgb(d1.hp._color))
ns.db.threatHealth = False
G.MOCK.threat["nameplate1"] = L.table_from({1: True, 2: 3, 3: 100})
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
check("setting off: the health bar keeps the enemy's colour, the threat line still shows", rgb(d1.hp._color) == HOSTILE
      and d1.threat._shown, rgb(d1.hp._color))
ns.db.threatHealth = True
G.MOCK.threat["nameplate1"] = L.table_from({1: False, 2: 0, 3: 40})
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
# casting
G.MOCK.casts["nameplate2"] = L.table_from({1: "Lightning Bolt", 2: 136048, 3: False})
fire("UNIT_SPELLCAST_START", "nameplate2")
check("casting: the cast bar shows the spell, in gold (interruptible)", d2.cast._shown and d2.cast.text._text == "Lightning Bolt"
      and rgb(d2.cast._color)[0] > 0.6, (d2.cast._shown, d2.cast.text._text))
G.MOCK.casts["nameplate2"] = None
fire("UNIT_SPELLCAST_STOP", "nameplate2")
check("...gone when it stops", not d2.cast._shown)
# the health going down: the bar slides, the lost chunk waits, then drains
L.execute("UnitHealth = function(u) return u == 'nameplate1' and 20 or 100 end")
fire("UNIT_HEALTH", "nameplate1")
step = d1._scripts.OnUpdate
step(d1, 0.05)
mid = d1.hp._value
check("hit for 15%: the bar slides down (not a jump)", 0.2 < mid < 0.35, mid)
for _ in range(20):
    step(d1, 0.05)
check("...and settles at 20%", abs(d1.hp._value - 0.2) < 0.01 and d1.hpText._text == "20%", (d1.hp._value, d1.hpText._text))
check("...the lost 15% still shows as a pale chunk for a moment", d1.trail._value > 0.3, d1.trail._value)
G.MOCK.time = G.MOCK.time + 1
for _ in range(10):
    step(d1, 0.05)
check("...then drains away", abs(d1.trail._value - 0.2) < 0.01, d1.trail._value)
# your target (out of a fight: the gold border)
G.MOCK.threat["nameplate1"] = None
fire("UNIT_THREAT_LIST_UPDATE", "nameplate1")
G.MOCK.target = "nameplate1"
fire("PLAYER_TARGET_CHANGED")
L.execute("for _, fn in ipairs(MOCK.timers) do fn() end MOCK.timers = {}")
e = d1.edges[1]._color
check("your target: gold border and glow", rgb(e)[0] > 0.6 and rgb(e)[2] < 0.6 and d1.glow._shown, rgb(e))
check("...the other plates dim", d2._alpha < 1 and d1._alpha == 1, (d1._alpha, d2._alpha))
# your debuffs above the name line
G.MOCK.auras["nameplate1"] = L.table_from({1: L.table_from({"icon": 136207, "applications": 3, "duration": 15, "expirationTime": 1010})})
fire("UNIT_AURA", "nameplate1")
same = L.eval("function(a, b) return a == b end")  # (two Python wrappers of one Lua table aren't ==)
bf = p1.UnitFrame.BuffFrame
at = L.eval("function(f, i) local q = f._points[i or 1] if q then return q[1], q[2], q[3], q[4], q[5] end end")
check("the game's own debuffs are moved onto our plate, and showing (its frames can't be measured)",
      same(bf._parent, d1) and bf._alpha == 1 and bf._shown, (same(bf._parent, d1), bf._alpha, bf._shown))
check("...so our own row stays out of the way", not d1.debuffs._shown)
dl, cc = bf.DebuffListFrame, bf.CrowdControlListFrame


def above(f):
    q = at(f)
    return len(f._points) == 1 and q[0] == "BOTTOMLEFT" and q[2] == "TOPLEFT" and same(q[1], d1) and q[4] >= 3 + 9 + 3


check("...the row of them above our level and name, not on the game's name text any more", above(dl), at(dl))
q = at(cc)
check("...stuns and the like straight after it", len(cc._points) == 1 and same(q[1], dl) and q[2] == "BOTTOMRIGHT", q)
dl.SetPoint(dl, "BOTTOM", p1.UnitFrame.name, "TOP", 0, 0)
check("the game hanging the row back over our name: straight back above it", above(dl), at(dl))
cc.ClearAllPoints(cc)
cc.SetPoint(cc, "LEFT", p1.UnitFrame.healthBar, "RIGHT", 5, 0)
check("...and the stuns row too", len(cc._points) == 1 and same(at(cc)[1], dl), at(cc))
before = at(dl)[4]
ns.db.plateNameSize = 14
for fn in ns.refreshers.values():
    fn()
check("a bigger name (Settings): the debuffs move up with it", at(dl)[4] == before + 5, (before, at(dl)[4]))
ns.db.plateNameSize = 9
for fn in ns.refreshers.values():
    fn()
# a client that won't have them moved: our own row instead, not nothing
L.execute("""
MOCK.Plate('nameplate6')
MOCK.plates.nameplate6.UnitFrame.BuffFrame.SetParent = function() error("can't move that") end
""")
G.MOCK.auras["nameplate6"] = L.table_from({1: L.table_from({"icon": 136207, "applications": 3, "duration": 15, "expirationTime": 1010})})
fire("NAME_PLATE_UNIT_ADDED", "nameplate6")
check("the game's debuffs can't be moved: our own row shows them", G.MOCK.plates["nameplate6"].hb.debuffs._shown)
fire("NAME_PLATE_UNIT_REMOVED", "nameplate6")
G.MOCK.plates["nameplate6"] = None
# a client with no debuff frame on its plates: our own row instead
L.execute("MOCK.Plate('nameplate5') MOCK.plates.nameplate5.UnitFrame.BuffFrame = nil")
G.MOCK.auras["nameplate5"] = L.table_from({1: L.table_from({"icon": 136207, "applications": 3, "duration": 15, "expirationTime": 1010})})
fire("NAME_PLATE_UNIT_ADDED", "nameplate5")
d5 = G.MOCK.plates["nameplate5"].hb
icons = [b for b in d5.debuffs.icons.values() if b._shown]
check("no game debuff frame: your debuff in our own row above the name, with its stacks", d5.debuffs._shown and len(icons) == 1
      and icons[0].count._text == 3)
# your unit frames
check("the game's threat glow on your player and target frames is hidden", G.PlayerFrameFlash._alpha == 0 and G.TargetFrameFlash._alpha == 0)
# the preview and debug
L.execute("MOCK.timers = {}")
ns.ThreatPlatesTest()
L.execute("local first = table.remove(MOCK.timers, 1) first()")
check("/hb plates test: the target's threat bar shows red", d1.threat._shown and rgb(d1.threat._color)[0] > 0.8)
L.execute("for _, fn in ipairs(MOCK.timers) do fn() end MOCK.timers = {}")
ok = L.eval("function(ns) return pcall(ns.ThreatPlatesDebug) end")(ns)
check("/hb plates debug runs", ok is True or (isinstance(ok, tuple) and ok[0]), ok)
# size and text from Settings: as they come, then changed, then back
check("nameplates as they come: 130 wide, 16 tall", (d1._w, d1._h) == (130, 16), (d1._w, d1._h))
L.execute("""
MOCK.sized = {}
C_NamePlate.SetNamePlateEnemySize = function(w, h) MOCK.sized = { w, h } end
""")
L.eval("""function(d)
    for _, fs in ipairs({ d.name, d.hpText }) do
        fs.SetFont = function(self, path, size) self._font, self._size = path, size return true end
        fs.GetFont = function(self) return self._font, self._size end
    end
end""")(d1)
ns.db.plateWidth, ns.db.plateHeight, ns.db.plateNameSize, ns.db.plateHealthSize = 170, 22, 12, 11
for fn in ns.refreshers.values():
    fn()
check("a new width and height: the plates take it straight away", (d1._w, d1._h) == (170, 22), (d1._w, d1._h))
check("...the name and health text at their new sizes", d1.name._size is not None and d1.hpText._size is not None
      and d1.name._size - d1.hpText._size == 1, (d1.name._size, d1.hpText._size))
check("...the game's (invisible) plates sized to match, so clicks and stacking follow",
      G.MOCK.sized[1] == 178 and G.MOCK.sized[2] == 28 + 22 + 3 + 28, list(G.MOCK.sized.values()))
ns.db.plateFont = "narrow"
for fn in ns.refreshers.values():
    fn()
check("another font: the plate's text in it", "ARIALN" in str(d1.name._font), d1.name._font)
ns.db.plateWidth, ns.db.plateHeight, ns.db.plateNameSize, ns.db.plateHealthSize, ns.db.plateFont = 130, 16, 9, 9, "addon"
for fn in ns.refreshers.values():
    fn()
check("back as they came", (d1._w, d1._h) == (130, 16) and "ARIALN" not in str(d1.name._font)
      and G.MOCK.sized[2] == 72, (d1._w, d1._h, d1.name._font))
opts = open(os.path.join(ADDON, "Options.lua"), encoding="utf-8").read()
check("Settings has the size, text and font for them", all(k in opts for k in ('"plateWidth"', '"plateHeight"', '"plateNameSize"',
      '"plateHealthSize"', "ns.db.plateFont")))
# the style off: the game's plate back, with just the threat bar under it
ns.db.hbPlates = False
G.MOCK.threat["nameplate1"] = L.table_from({1: True, 2: 3, 3: 100})
for fn in ns.refreshers.values():
    fn()
check("style off: our plate hidden, the game's art back", not d1._shown and p1.UnitFrame._alpha == 1)
dl = p1.UnitFrame.BuffFrame.DebuffListFrame
check("...and the game's debuffs handed back to its plate, hung where the game has them",
      same(p1.UnitFrame.BuffFrame._parent, p1.UnitFrame) and len(dl._points) == 2 and at(dl, 1)[0] == "LEFT"
      and at(dl, 2)[0] == "BOTTOM" and same(at(dl, 2)[1], p1.UnitFrame.name), [at(dl, i) for i in range(1, len(dl._points) + 1)])
u = p1.hbThreat
check("...with the threat bar under the game's health bar", u is not None and u._shown and rgb(u._color)[0] > 0.8)
check("...and the game's health bar never recoloured", rgb(p1.UnitFrame.healthBar._color) == (0.9, 0.1, 0.1))
ns.db.hbPlates = True
for fn in ns.refreshers.values():
    fn()
check("style on again: our plate back", d1._shown and p1.UnitFrame._alpha == 0 and not p1.hbThreat._shown)

# a plate already on screen after a /reload (the game never says it was added): the sweep finds it
L.execute("MOCK.Plate('nameplate3') MOCK.timers = {}")
fire("PLAYER_ENTERING_WORLD", False, True)
L.execute("for _, fn in ipairs(MOCK.timers) do fn() end MOCK.timers = {}")
p3 = G.MOCK.plates["nameplate3"]
check("a plate already showing after a reload: picked up and drawn", p3.hb is not None and p3.hb._shown and p3.UnitFrame._alpha == 0)

# your client: the unit's health says full, but the game's own bar on the plate has the real figure
L.execute("""
MOCK.Plate('nameplate4')
local gb = MOCK.plates.nameplate4.UnitFrame.healthBar
gb:SetMinMaxValues(0, 100)
gb:SetValue(60)
UnitHealth = function() return 100 end
""")
fire("NAME_PLATE_UNIT_ADDED", "nameplate4")
p4 = G.MOCK.plates["nameplate4"]
d4 = p4.hb
check("health copied from the game's own bar (60%), not the unit's wrong figure", d4 and round(d4.hp._value, 2) == 0.6 and d4.hpText._text == "60%",
      d4 and (d4.hp._value, d4.hpText._text))
p4.UnitFrame.healthBar.SetValue(p4.UnitFrame.healthBar, 30)
check("the game's bar drops to 30%: ours heads there straight away", round(d4.goal, 2) == 0.3 and d4.hpText._text == "30%", (d4.goal, d4.hpText._text))
for _ in range(25):
    d4._scripts.OnUpdate(d4, 0.05)
check("...and slides down to it", abs(d4.hp._value - 0.3) < 0.01, d4.hp._value)
check("the game's bar itself is hidden (not just its plate frame)", p4.UnitFrame.healthBar._alpha == 0 and p4.UnitFrame._alpha == 0)
check("the number on the left is the game's bar's figure too", d4.hpNum._text == "30", d4.hpNum._text)
p4.UnitFrame.healthBar.SetMinMaxValues(p4.UnitFrame.healthBar, 0, 24000)
p4.UnitFrame.healthBar.SetValue(p4.UnitFrame.healthBar, 15360)
check("...a big one shortened (15.4k), with its % on the right", d4.hpNum._text == "15.4k" and d4.hpText._text == "64%",
      (d4.hpNum._text, d4.hpText._text))

# the bar is 16 high; the raid marker sits above the plate, over everything on it
check("the health bar is 16 pixels tall and 130 long", d1._h == 16 and d1._w == 130, (d1._w, d1._h))
check("the raid marker is drawn above the rest of the plate", d1.raidFrame._level > d1.frame._level,
      (d1.raidFrame._level, d1.frame._level))
src = open(os.path.join(ADDON, "NamePlates.lua"), encoding="utf-8").read()
check("...left of the bar", 'd.raidFrame:SetPoint("RIGHT", d, "LEFT", -4, 0)' in src)
# a marker the game only catches up with just after telling us: it shows a moment later,
# without re-targeting
L.eval("function() GetRaidTargetIndex = function(u) return u == 'nameplate1' and 8 or nil end end")()
fire("RAID_TARGET_UPDATE")
check("(nameplate2: no marker)", not d2.raid._shown)
L.eval("function() GetRaidTargetIndex = function(u) return (u == 'nameplate1' and 8) or (u == 'nameplate2' and 7) or nil end end")()
G.MOCK.RunTimers()
check("a new marker shows a moment after it's placed, no re-targeting needed", d2.raid._shown and d2.raid._raid == 7,
      (d2.raid._shown, d2.raid._raid))
L.eval("function() GetRaidTargetIndex = function(u) return u == 'nameplate1' and 8 or nil end end")()
fire("RAID_TARGET_UPDATE")
check("...and goes when it's taken off", not d2.raid._shown)

# the game's own marker icon: it stays on the game's plate (the game shows it, hides it and
# picks the marker), seen through the faded-out game plate, kept left of our bar
L.eval("""function(ns, p1, d1)
    p1.UnitFrame.RaidTargetFrame = CreateFrame("Frame", nil, p1.UnitFrame)
    W_RTF = p1.UnitFrame.RaidTargetFrame
    W_RTF.SetPoint = function(self, ...) self._pt = { ... } end -- (where it was last put)
    W_RTF.SetIgnoreParentAlpha = function(self, v) self._ignore = v end
    W_RTF.RaidTargetIcon = W_RTF:CreateTexture()
    local was = ns.IsSecret
    ns.IsSecret = function(v) return v == "SECRET" or (was and was(v)) end
    GetRaidTargetIndex = function(u) return u == "nameplate1" and "SECRET" or nil end
end""")(ns, p1, d1)
fire("RAID_TARGET_UPDATE")
rtf = G.W_RTF
check("the game's own marker icon is used", L.eval("function(d) return W_RTF.hbOn == d end")(d1) and not d1.raid._shown,
      d1.raidSource)
check("...left on the game's plate (the game runs it)", L.eval("function(p1) return W_RTF:GetParent() == p1.UnitFrame end")(p1))
check("...seen through the game's faded-out plate", rtf._ignore is True)
check("...beside our bar, our marker's size, over our plate",
      L.eval("function(d) return W_RTF._pt[1] == 'CENTER' and W_RTF._pt[2] == d.raidFrame end")(d1)
      and rtf._w == 20 and rtf._h == 20 and L.eval("function(d) return W_RTF:GetFrameLevel() > d.frame:GetFrameLevel() end")(d1))
L.eval("function(p1) W_RTF:SetPoint('TOPLEFT', p1.UnitFrame, 'TOPLEFT', 30, -2) end")(p1)
check("the game moving it: straight back in its place, so it never wanders",
      L.eval("function(d) return W_RTF._pt[1] == 'CENTER' and W_RTF._pt[2] == d.raidFrame end")(d1))
L.eval("function() W_RTF:Hide() end")()
check("the game hiding it: hidden (showing it is the game's call)", not rtf._shown)
L.eval("function() W_RTF:Show() end")()
fire("PLAYER_TARGET_CHANGED")
G.MOCK.RunTimers()
check("clicking off a target leaves it in place and shown", rtf._shown and
      L.eval("function(d) return W_RTF._pt[2] == d.raidFrame and W_RTF.hbOn == d end")(d1))
before = len(G.MOCK.printed)
L.eval("function(ns) ns.PlateMarkersDebug() end")(ns)
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("/hb plates markers says what each plate shows", any("nameplate1" in m and "beside our bar" in m for m in said), said)
ns.db.hbPlates = False
ns.RefreshAll()
check("our style off: handed back as it was", rtf._ignore is False and
      L.eval("function(p1) return W_RTF:GetParent() == p1.UnitFrame and W_RTF.hbOn == nil end")(p1))
ns.db.hbPlates = True
ns.RefreshAll()
# a client whose icons can't ignore their plate's fade: the icon comes onto our plate instead
L.eval("""function(p2)
    p2.UnitFrame.RaidTargetFrame = CreateFrame("Frame", nil, p2.UnitFrame)
    W_RTF2 = p2.UnitFrame.RaidTargetFrame
    W_RTF2.SetIgnoreParentAlpha = function() error("not on this client") end
end""")(p2)
fire("RAID_TARGET_UPDATE")
check("...a client that can't: the game's icon comes onto our plate",
      L.eval("function(d2) return W_RTF2:GetParent() == d2.raidFrame end")(d2))

# stacking: the game's own stacking nameplates, a small gap apart, on by default; what you had comes back
L.execute("""
CV = { nameplateMotion = "0", nameplateOverlapV = "1.1", nameplateOverlapH = "0.8", nameplateSelectedScale = "1.2",
       nameplateMinScale = "0.8", nameplateMaxScale = "1" }
C_CVar = { GetCVar = function(k) return CV[k] end, SetCVar = function(k, v) CV[k] = tostring(v) return true end }
InCombatLockdown = function() return MOCK.inCombat == true end
PSIZE = { 110, 45 }
C_NamePlate.SetNamePlateEnemySize = function(w, h) PSIZE = { w, h } end
C_NamePlate.GetNamePlateEnemySize = function() return PSIZE[1], PSIZE[2] end
""")
check("stacking is on by default", ns.db.plateStacking is True)
ns.db.plateStackWas = None  # (what you had before: noted from the pretend game settings above, as on a first login)
ns.db.plateStackGap = 1.2
ns.RefreshAll()
check("on: pulled mobs' plates stack", G.CV.nameplateMotion == "1", G.CV.nameplateMotion)
check("...a small gap apart (the setting)", G.CV.nameplateOverlapV == "1.20", G.CV.nameplateOverlapV)
check("...and plates that overlap at all side to side stack, not just ones nearly on top of each other",
      G.CV.nameplateOverlapH == "1.05", G.CV.nameplateOverlapH)
check("...every plate the same size (your target's not bigger, far ones not smaller), so the column is even",
      G.CV.nameplateSelectedScale == "1" and G.CV.nameplateMinScale == "1", (G.CV.nameplateSelectedScale, G.CV.nameplateMinScale))
check("...a setting the client doesn't have is left alone", G.CV.nameplateLargerScale is None)
# the game's plates staying small (a client that won't let addons size them): the spacing is worked
# out from how big they really are, so ours still sit one above another, a small gap apart
for plate in (p1, p2):
    plate.SetSize(plate, 100, 20)
ns.RefreshAll()
check("the game's plates small (100x20): spaced by our plate's height, not theirs (1.2 x 72 / 20)",
      G.CV.nameplateOverlapV == "4.32", G.CV.nameplateOverlapV)
check("...and ours overlapping side to side stack, though the game's are narrower (140 / 100)",
      G.CV.nameplateOverlapH == "1.40", G.CV.nameplateOverlapH)
for plate in (p1, p2):
    plate.SetSize(plate, 138, 72)
ns.RefreshAll()
check("the game's plates our size: just the gap", G.CV.nameplateOverlapV == "1.20" and G.CV.nameplateOverlapH == "1.05",
      (G.CV.nameplateOverlapV, G.CV.nameplateOverlapH))
check("...the game's invisible plates sized to ours: an even stack, and a click lands on the bar you meant",
      G.PSIZE[1] == 138 and G.PSIZE[2] == 72, list(G.PSIZE.values()))
L.eval("function() NamePlateDriverFrame = NamePlateDriverFrame end")()
ns.db.hbPlates = False
ns.RefreshAll()
check("our style off: the game's own plate size back", G.PSIZE[1] == 110 and G.PSIZE[2] == 45, list(G.PSIZE.values()))
ns.db.hbPlates = True
ns.RefreshAll()
ns.db.plateStacking = False
ns.RefreshAll()
check("stacking off: what you had before comes back", G.CV.nameplateMotion == "0" and G.CV.nameplateOverlapV == "1.1"
      and G.CV.nameplateOverlapH == "0.8" and G.CV.nameplateSelectedScale == "1.2" and G.CV.nameplateMinScale == "0.8",
      (G.CV.nameplateMotion, G.CV.nameplateOverlapV, G.CV.nameplateOverlapH, G.CV.nameplateSelectedScale))
L.execute("MOCK.inCombat = true")
ns.db.plateStacking = True
ns.RefreshAll()
check("switched on in a fight: waits (the game may refuse then)", G.CV.nameplateMotion == "0")
L.execute("MOCK.inCombat = false")
fire("PLAYER_REGEN_ENABLED")
check("...and applies once the fight's over", G.CV.nameplateMotion == "1")
# a newer client (yours): no nameplateMotion - which kinds of plate stack is a set of switches in
# nameplateStackingTypes, set a switch at a time
L.execute("""
CV = { nameplateOverlapV = "1.1", nameplateOverlapH = "0.8", nameplateStackingTypes = "\001" }
BITS = {}
C_CVar.SetCVarBitfield = function(name, i, v) if name == "nameplateStackingTypes" then BITS[i] = v and true or nil end end
C_CVar.GetCVarBitfield = function(name, i) return BITS[i] == true end
Enum = Enum or {}
Enum.NamePlateStackType = { Enemy = 1, Friendly = 2 }
""")
ns.db.plateStacking = False
ns.RefreshAll()
ns.db.plateStackWas = None
ns.db.plateStacking = True
ns.RefreshAll()
check("a newer client: every kind of plate's stacking switched on (enemies' too)", G.BITS[1] is True and G.BITS[2] is True,
      list(G.BITS.keys()))
ns.db.plateStacking = False
ns.RefreshAll()
check("...and off: the setting back exactly as it was", G.CV.nameplateStackingTypes == "\001", G.CV.nameplateStackingTypes)
ns.db.plateStacking = True
ns.RefreshAll()
before = len(G.MOCK.printed)
L.eval("function(ns) ns.PlateStackDebug() end")(ns)
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("/hb plates stack says whether stacking's on, the sizes and the client's settings",
      any("stacking on" in m and "apart" in m for m in said) and any("done" in m for m in said)
      and any("the game's plates:" in m for m in said)
      and any("nameplateStackingTypes switches on" in m and "Enemy=1" in m for m in said), said)
# PvP: an enemy player's plate in their class colour - in a fight too (threat is for mobs)
L.execute("""
MOCK.Plate('nameplate7')
RAID_CLASS_COLORS = RAID_CLASS_COLORS or {}
RAID_CLASS_COLORS.MAGE = { r = 0.25, g = 0.78, b = 0.92 }
local wasPlayer, wasClass = UnitIsPlayer, UnitClass
W_PVP = { class = "MAGE" }
UnitIsPlayer = function(u) if u == "nameplate7" then return true end return wasPlayer and wasPlayer(u) end
UnitClass = function(u) if u == "nameplate7" then return "Mage", W_PVP.class end if wasClass then return wasClass(u) end end
MOCK.threat.nameplate7 = { true, 3, 100 }
UnitAffectingCombat = function() return true end
""")
fire("NAME_PLATE_UNIT_ADDED", "nameplate7")
p7 = G.MOCK.plates["nameplate7"]
d7 = p7.hb
check("PvP: an enemy player's bar is their class colour", d7 is not None and rgb(d7.hp._color) == (0.25, 0.78, 0.92),
      d7 and rgb(d7.hp._color))
check("...in a fight too: no threat for a player (no threat bar, no threat colour)", not d7.threat._shown)
# their class hidden from addons (a battleground): the colour the game's own bar has
L.execute("W_PVP.class = 'SECRET' MOCK.plates.nameplate7.UnitFrame.healthBar:SetStatusBarColor(0.67, 0.83, 0.45)")
fire("NAME_PLATE_UNIT_ADDED", "nameplate7")
check("...their class hidden from addons: the game's own bar's (class) colour", rgb(d7.hp._color) == (0.67, 0.83, 0.45),
      rgb(d7.hp._color))
check("...and the game's own plates are set to class colours for that", G.CV.ShowClassColorInNameplate == "1" or
      G.CV.ShowClassColorInNameplate is None, G.CV.ShowClassColorInNameplate)
ns.db.plateClassColours = False
fire("NAME_PLATE_UNIT_ADDED", "nameplate7")
check("class colours off: the usual enemy red", rgb(d7.hp._color)[0] > 0.6 and rgb(d7.hp._color)[2] < 0.4, rgb(d7.hp._color))
ns.db.plateClassColours = True

# leave nameplates to the game or another addon: Hearthbound doesn't touch them at all
L.execute("CV.ShowClassColorInNameplate = '0' ")
ns.db.plateClassWas = None
ns.RefreshAll()
check("(class colours: the game's setting on while Hearthbound has the plates)", G.CV.ShowClassColorInNameplate == "1")
ns.db.platesOff = True
ns.RefreshAll()
check("left to the game: no Hearthbound plate, the game's own art back", not d1._shown and p1.UnitFrame._alpha == 1,
      (d1._shown, p1.UnitFrame._alpha))
check("...no threat bar under the game's plates", not (p1.hbThreat and p1.hbThreat._shown))
check("...and the game's stacking and class colour settings back as they were",
      G.CV.nameplateStackingTypes == "\001" and G.CV.ShowClassColorInNameplate == "0",
      (G.CV.nameplateStackingTypes, G.CV.ShowClassColorInNameplate))
ns.db.platesOff = False
ns.RefreshAll()
check("switched back: Hearthbound's plates again", d1._shown and p1.UnitFrame._alpha == 0)
# another nameplate addon loaded: left to it, once, by itself
L.execute("C_AddOns = C_AddOns or {} C_AddOns.IsAddOnLoaded = function(n) return n == 'Plater' end")
check("another nameplate addon is spotted", ns.OtherNameplateAddon() == "Plater")
ns.db.platesOffNoted = None
before = len(G.MOCK.printed)
fire("PLAYER_LOGIN")
said = [str(m) for m in list(G.MOCK.printed.values())[before:]]
check("...nameplates left to it, and it says so", ns.db.platesOff is True and any("Plater" in m for m in said), said)
ns.db.platesOff = False
fire("PLAYER_LOGIN")
check("...only once: switched back, it stays yours", ns.db.platesOff is False)
L.execute("C_AddOns.IsAddOnLoaded = function() return false end")
ns.RefreshAll()

errs = [str(e)[:200] for e in list(G.MOCK.errors.values())]
check("no errors", not errs, errs[:3])

print()
print("FAILED:" if fails else "ALL PASSED", fails)
sys.exit(1 if fails else 0)
