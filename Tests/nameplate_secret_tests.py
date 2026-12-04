# Nameplates on a client that hides figures from addons ("secret" values: an enemy's
# health, its name...). Like the game, a hidden value here errors on any sum,
# comparison or join - it can only go straight into a bar or a text.
# Run: python Tests/nameplate_secret_tests.py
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
local function no() error("attempt to use a secret value") end
local SecretMT = { __lt = no, __le = no, __add = no, __sub = no, __mul = no, __div = no, __mod = no,
                   __pow = no, __unm = no, __concat = no, __len = no }
function MakeSecret(v) return setmetatable({ v = v }, SecretMT) end
issecretvalue = function(v) return type(v) == "table" and getmetatable(v) == SecretMT end
MOCK.errors = {}
MOCK.hp = 40
MOCK.plates = {}
local p = MOCK.New("Frame", UIParent)
p.UnitFrame = MOCK.New("Button", p)
p.UnitFrame.healthBar = MOCK.New("StatusBar", p.UnitFrame)
p.UnitFrame.healthBar:SetMinMaxValues(0, MakeSecret(100))
p.UnitFrame.healthBar:SetValue(MakeSecret(40))
p.UnitFrame.name = MOCK.New("FontString", p.UnitFrame)
MOCK.plates.nameplate1 = p
C_NamePlate = {
    GetNamePlateForUnit = function(u) return MOCK.plates[u] end,
    GetNamePlates = function() return { p } end,
}
UnitCanAttack = function() return true end
UnitExists = function() return false end
UnitIsUnit = function() return false end
local function Plate(u) return type(u) == "string" and u:find("^nameplate") ~= nil end
UnitName = function(u) if Plate(u) then return MakeSecret("Ornery Galestrider") end return "Testchar" end
UnitLevel = function(u) return u == "player" and 12 or 9 end
UnitClassification = function() return "normal" end
UnitHealth = function(u) if Plate(u) then return MakeSecret(MOCK.hp) end return 100 end
UnitHealthMax = function(u) if Plate(u) then return MakeSecret(100) end return 100 end
UnitHealthPercent = function() return MakeSecret(MOCK.hp) end
CurveConstants = { ScaleTo100 = 1 }
Enum = { StatusBarInterpolation = { ExponentialEaseOut = 1 } }
UnitReaction = function() return 2 end
UnitIsPlayer = function() return false end
UnitIsTapDenied = function() return false end
UnitDetailedThreatSituation = function() return nil end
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
            if not ok then table.insert(MOCK.errors, event .. ": " .. tostring(err)) end
        end
    end
end""")
fire("ADDON_LOADED", "Hearthbound")
fire("PLAYER_LOGIN")
for e in list(G.MOCK.errors.values())[:3]:
    print("   login error:", str(e)[:300])
ns.db.debugPlates = True  # (any part of an update that fails says so)
fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
p = G.MOCK.plates["nameplate1"]
d = p.hb
is_secret = G.issecretvalue
plate_errors = [m for m in G.MOCK.printed.values() if "plates" in str(m)]
check("hidden figures: the plate is drawn with no errors", d is not None and d._shown and not plate_errors and not list(G.MOCK.errors.values()),
      (plate_errors, list(G.MOCK.errors.values())))
c = d.hp._color
check("the health bar is coloured (hostile red), not left white", c is not None and c[1] > 0.6 and c[2] < 0.4, c and tuple(c.values()))
check("the hidden health goes straight into the bar", is_secret(d.hp._value) and d.hp._value.v == 40 and d.secret, d.hp._value)
check("the hidden name goes straight into its text", is_secret(d.name._text) and d.name._text.v == "Ornery Galestrider", d.name._text)
check("the level still shows", d.level._text is not None and "9" in d.level._text, d.level._text)
# a hit: the hidden health drops
G.MOCK.hp = 15
fire("UNIT_HEALTH", "nameplate1")
check("hit: the bar takes the new hidden health", is_secret(d.hp._value) and d.hp._value.v == 15, d.hp._value)
d._scripts.OnUpdate(d, 0.05)  # (our own slide stays out of it - the game smooths the bar)
check("...our own slide leaves it alone (no error)", is_secret(d.hp._value) and d.hp._value.v == 15)
ok = L.eval("function(ns) return pcall(ns.ThreatPlatesDebug) end")(ns)
check("/hb plates debug copes with hidden figures", ok is True or (isinstance(ok, tuple) and ok[0]), ok)
# casting, with the spell and its times hidden: the cast bar still shows
L.execute("""
MOCK.now = 1000
GetTime = function() return MOCK.now end
UnitCastingInfo = function(u)
    local c = MOCK.cast
    if c and u == "nameplate1" and not c.channel then
        return MakeSecret(c.name), MakeSecret(c.name), MakeSecret(136048), MakeSecret(1000000), MakeSecret(1003000), false,
            MakeSecret("guid"), MakeSecret(c.shielded)
    end
end
UnitChannelInfo = function(u)
    local c = MOCK.cast
    if c and u == "nameplate1" and c.channel then
        return MakeSecret(c.name), MakeSecret(c.name), MakeSecret(136048), MakeSecret(1000000), MakeSecret(1003000), false,
            MakeSecret(c.shielded)
    end
end
CreateColor = function(r, g, b, a) return { r = r, g = g, b = b, a = a } end
function Picked(bar)
    bar.GetStatusBarTexture = function()
        return { SetVertexColorFromBoolean = function(_, v, yes, no) bar._picked = v.v and yes or no end }
    end
end
MOCK.cast = { name = "Shadow Bolt", shielded = false }
""")
L.globals().Picked(d.cast)
G.MOCK.printed = L.table()


def quiet():
    return not [m for m in G.MOCK.printed.values() if "|cff999999plates|r" in str(m)] and not list(G.MOCK.errors.values())


fire("UNIT_SPELLCAST_START", "nameplate1")
check("a hidden cast: the cast bar shows, with its spell, and no errors",
      d.cast._shown and is_secret(d.cast.text._text) and d.cast.text._text.v == "Shadow Bolt" and is_secret(d.cast.icon._texture) and quiet(),
      (d.cast._shown, list(G.MOCK.printed.values()), list(G.MOCK.errors.values())))
check("...gold, as it can be interrupted", d.cast._picked is not None and d.cast._picked.r > 0.6, d.cast._picked)
G.MOCK.now = 1001.5
d.cast._scripts.OnUpdate(d.cast, 0.05)
check("...with no timer from the game, the clock fills it between its hidden start and end",
      d.cast.hidden == "clock" and d.cast._min.v == 1000000 and d.cast._max.v == 1003000 and d.cast._value == 1001500,
      (d.cast.hidden, d.cast._value))
G.MOCK.cast.shielded = True
fire("UNIT_SPELLCAST_NOT_INTERRUPTIBLE", "nameplate1")
check("...grey when it can't be", d.cast._picked.r < 0.6, d.cast._picked.r)
G.MOCK.cast = None
fire("UNIT_SPELLCAST_STOP", "nameplate1")
check("...gone when it stops", not d.cast._shown)
L.execute("""
Enum.StatusBarInterpolation.Immediate = 0
Enum.StatusBarTimerDirection = { ElapsedTime = 0, RemainingTime = 1 }
UnitCastingDuration = function() return { of = "cast" } end
UnitChannelDuration = function() return { of = "channel" } end
MOCK.cast = { name = "Drain Life", channel = true, shielded = false }
""")
L.eval("function(bar) bar.SetTimerDuration = function(self, dur, _, way) if type(dur) ~= 'table' then error('no duration') end self._timer = { dur.of, way } end end")(d.cast)
fire("UNIT_SPELLCAST_CHANNEL_START", "nameplate1")
check("a hidden channel: the game runs the bar, draining", d.cast._shown and d.cast.hidden == "game" and d.cast._timer[1] == "channel"
      and d.cast._timer[2] == 1 and quiet(), d.cast.hidden)
d.cast._scripts.OnUpdate(d.cast, 0.25)
check("...still there while it goes on", d.cast._shown)
G.MOCK.cast = None
d.cast._scripts.OnUpdate(d.cast, 0.25)
check("...and gone soon after, even if the game doesn't say it stopped", not d.cast._shown)
G.MOCK.cast = L.table_from({"name": "Shadow Bolt", "shielded": False})
fire("UNIT_SPELLCAST_START", G.MakeSecret("nameplate1"))
check("who's casting hidden too: every plate is looked at", d.cast._shown and d.cast._timer[1] == "cast" and d.cast._timer[2] == 0 and quiet())
d.cast._shown = False
fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
check("already casting when its plate comes up: the bar shows", d.cast._shown and quiet())
# no debuff frame on the game's plate, and your debuff hidden in its parts: our own row shows it
L.execute("""
MOCK.auras = { nameplate1 = { { icon = MakeSecret(136207), applications = MakeSecret(3), duration = MakeSecret(15),
                                expirationTime = MakeSecret(1010) } } }
C_UnitAuras = C_UnitAuras or {}
C_UnitAuras.GetAuraDataByIndex = function(unit, i) return MOCK.auras[unit] and MOCK.auras[unit][i] end
""")
G.MOCK.printed = L.table()
fire("UNIT_AURA", "nameplate1")
plate_errors = [m for m in G.MOCK.printed.values() if "plates" in str(m)]
icons = [b for b in d.debuffs.icons.values() if b._shown]
check("a hidden debuff shows in our own row, with no errors",
      d.debuffs._shown and len(icons) == 1 and not plate_errors and not list(G.MOCK.errors.values()),
      (d.debuffs._shown, len(icons), plate_errors, list(G.MOCK.errors.values())))
check("...its hidden icon straight onto the icon (no stack count or timer it can't read)",
      is_secret(icons[0].tex._texture if icons else None) and icons[0].count._text == "", icons and icons[0].tex._texture)
L.execute("""
UnitExists = function(u) return u == "target" end
UnitIsUnit = function(a, b) return (a == "target" and b == "nameplate1") or (a == "nameplate1" and b == "target") end
""")
G.MOCK.printed = L.table()
ok = L.eval("function(ns) return pcall(ns.ThreatPlatesDebug) end")(ns)
said = " ".join(str(m) for m in G.MOCK.printed.values())
check("/hb plates debug says what's being cast, and how our bar runs",
      "cast bar: casting hidden (its times hidden); ours showing, run by the game" in said, said[-900:])
check("/hb plates debug says how many of your debuffs the game lists, and the last error",
      "debuffs: the game lists 1 of yours" in said and "last error on a plate: none" in said, said[-600:])

print()
print("FAILED:" if fails else "ALL PASSED", fails)
sys.exit(1 if fails else 0)
