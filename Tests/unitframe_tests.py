# Your health % on the game's own unit frames (NamePlates.lua), in the fake WoW (wowmock.lua)
# with the whole addon loaded: a % in the middle of the player, target and focus frames'
# health bars (found the newer way, frame.healthbar, or the older, TargetFrameHealthBar), kept
# current, the game's own text under it hidden, from hidden figures too, and the setting
# turning it off.
# Run: python Tests/unitframe_tests.py
import os
import sys
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
FILES = [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


L = LuaRuntime(unpack_returned_tuples=True)
L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
L.execute("""
W = { hp = { player = 570, target = 30 }, max = { player = 1000, target = 400 }, exists = { player = true, target = true } }
UnitExists = function(u) return W.exists[u] == true end
UnitHealth = function(u) return W.hp[u] end
UnitHealthMax = function(u) return W.max[u] end
-- the player frame the newer way (frame.healthbar), the target frame the older (TargetFrameHealthBar)
PlayerFrame = CreateFrame("Frame", "PlayerFrame", UIParent)
PlayerFrame.healthbar = CreateFrame("StatusBar", nil, PlayerFrame)
PlayerFrame.healthbar:SetHeight(20)
PlayerFrame.healthbar.TextString = PlayerFrame.healthbar:CreateFontString()
TargetFrame = CreateFrame("Frame", "TargetFrame", UIParent)
TargetFrameHealthBar = CreateFrame("StatusBar", nil, TargetFrame)
""")
G = L.globals()
ns = L.table()
load = L.eval("""function(src, name, ns)
    local fn, err = load(src, "@" .. name)
    if not fn then return false, err end
    local ok, e = pcall(fn, "Hearthbound", ns)
    return ok, tostring(e)
end""")
errors = []
for f in FILES:
    ok, err = load(open(os.path.join(ADDON, f), encoding="utf-8").read(), f, ns)
    if not ok:
        errors.append(f"{f}: {err}")
check("the addon loads", not errors, errors)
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
fire("PLAYER_ENTERING_WORLD")
G.MOCK.RunTimers()


def text_on(bar):
    """the % text added to a bar: a font string on the frame laid over it"""
    for child in bar._children.values():
        for r in child._children.values():
            if r._kind == "FontString" and r._text is not None:
                return str(r._text), r
    return None, None


check("off by default (the game's own frames left as they are)", ns.db.unitFramePercent is False)
ns.db.unitFramePercent = True
ns.RefreshAll()
txt, pfs = text_on(G.PlayerFrame.healthbar)
check("your health % in the middle of the player frame's bar", txt == "57%", txt)
check("...the game's own text under it hidden", G.PlayerFrame.healthbar.TextString._alpha == 0)
txt, tfs = text_on(G.TargetFrameHealthBar)
check("...and the target's (an older client's frame)", txt == "7%", txt)
G.W.hp.player = 1000
fire("UNIT_HEALTH", "player")
check("kept current as health changes", text_on(G.PlayerFrame.healthbar)[0] == "100%", text_on(G.PlayerFrame.healthbar)[0])
G.W.hp.target = 1
fire("UNIT_HEALTH", "target")
check("a sliver left reads 1%, not 0%", text_on(G.TargetFrameHealthBar)[0] == "1%", text_on(G.TargetFrameHealthBar)[0])
G.W.hp.target = 0
fire("UNIT_HEALTH", "target")
check("dead: nothing (the frame says so itself)", text_on(G.TargetFrameHealthBar)[0] == "", text_on(G.TargetFrameHealthBar)[0])
G.W.exists.target = False
fire("PLAYER_TARGET_CHANGED")
check("no target: nothing", text_on(G.TargetFrameHealthBar)[0] == "")
# figures the client hides from addons: the game's own formatted %
L.eval("""function(ns, fs)
    W.exists.target, W.hp.target = true, 200
    ns.IsSecret = function(v) return v == 200 or v == 400 end
    UnitHealthPercent = function(u) return 50 end
    CurveConstants = { ScaleTo100 = 1 }
    fs.SetFormattedText = function(self, fmt, v) self._text = string.format(fmt, v) end
end""")(ns, tfs)
fire("PLAYER_TARGET_CHANGED")
check("hidden figures: the % as the game formats it", text_on(G.TargetFrameHealthBar)[0] == "50%", text_on(G.TargetFrameHealthBar)[0])
# the setting off: gone, and the game's own text back
ns.db.unitFramePercent = False
ns.RefreshAll()
check("switched off: no % shown", not pfs._shown and not tfs._shown)
check("...and the game's own text back", G.PlayerFrame.healthbar.TextString._alpha == 1)
ns.db.unitFramePercent = True
ns.RefreshAll()
check("switched back on: there again", pfs._shown and text_on(G.PlayerFrame.healthbar)[0] == "100%")
errs = [str(e)[:200] for e in list(G.MOCK.errors.values())]
check("no errors", not errs, errs[:3])

print()
print("ALL PASS" if not fails else f"{len(fails)} FAILED: {fails}")
sys.exit(1 if fails else 0)
