# The guide window in the fake WoW (wowmock.lua): dragging its corner makes it
# wider or narrower (and Settings' width does the same), its lines and links
# follow the width, the old list layout keeps its own, closing it leaves a
# small button in its place that opens it again, and the arrow can stay with
# the window closed.
# Run: python Tests/guide_window_tests.py
import os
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
G = L.globals()
ns = L.table()
load = L.eval("""function(src, name, ns)
    local fn, err = load(src, "@" .. name)
    if not fn then return false, err end
    local ok, e = pcall(fn, "Hearthbound", ns)
    return ok, e
end""")
for f in [l.strip() for l in open(os.path.join(ADDON, "Hearthbound.toc"), encoding="utf-8") if l.strip() and not l.startswith("#")]:
    ok, err = load(open(os.path.join(ADDON, f.replace("\\", "/")), encoding="utf-8").read(), f, ns)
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
L.execute("for _ = 1, 50 do MOCK.time = MOCK.time + 0.5 MOCK.RunTimers() end")
script = L.eval("""function(f, k, ...)
    local fn = f._scripts[k]
    if not fn then return false, "no " .. k end
    local ok, e = pcall(fn, f, ...)
    return ok, e
end""")
printed = L.eval("function() local p = MOCK.printed return p[#p] or '' end")
ns.db.guide = True
ns.RefreshAll()
frame = G.HearthboundGuideFrame
check("the guide window is built and shown", frame is not None and frame._shown, frame and frame._shown)
cv, grip = frame.cv, frame.grip

# 1. the width
check("it comes 320 wide", frame._w == 320, frame._w)
check("...with the corner grip to resize it", grip is not None and grip._shown)
ns.db.guideWidth = 450
ns.RefreshAll()
links = list(frame.links.values())
check("a width set in Settings: the window takes it", frame._w == 450, frame._w)
check("...the step's lines follow it", cv.place._w == 450 - 46 and cv.tip.text._w == 450 - 28 and cv.bar._w == 450 - 20,
      (cv.place._w, cv.tip.text._w, cv.bar._w))
check("...and the links along the bottom share it", all(abs(b._w - (450 - 2) / len(links)) < 0.01 for b in links),
      [b._w for b in links])
ns.db.guideWidth = 5000
ns.RefreshAll()
check("too wide: kept to the widest it goes", frame._w == 640, frame._w)
ns.db.guideWidth = 10
ns.RefreshAll()
check("too narrow: kept to the narrowest", frame._w == 260, frame._w)
ns.db.guideWidth = 320
ns.RefreshAll()

# 2. dragging the corner
ok, err = script(grip, "OnMouseDown", "LeftButton")
check("pressing the grip starts sizing", ok and frame.sizing, err)
frame._w = 512.4  # (the game widens the window as the mouse moves)
ok, err = script(frame, "OnSizeChanged")
check("...the step follows the window as it widens", ok and cv.place._w == 512 - 46, (err, cv.place._w))
ok, err = script(grip, "OnMouseUp", "LeftButton")
check("letting go keeps the width", ok and not frame.sizing and ns.db.guideWidth == 512 and frame._w == 512,
      (err, ns.db.guideWidth, frame._w))
check("...and the window's place", ns.db.positions.guide is not None)
ok, err = script(grip, "OnClick", "RightButton")
check("right-clicking the grip: back to the usual width", ok and ns.db.guideWidth == 320 and frame._w == 320,
      (err, ns.db.guideWidth, frame._w))
ok, err = script(grip, "OnEnter")
check("the grip says what it does", ok, err)

# 3. the old list layout keeps its width
ns.db.guideWidth = 480
ns.db.guideListLayout = True
ns.RefreshAll()
check("the old list layout: 320 wide, no grip", frame._w == 320 and not grip._shown, (frame._w, grip._shown))
ns.db.guideListLayout = False
ns.RefreshAll()
check("...back to the card: its own width again, and the grip", frame._w == 480 and grip._shown, (frame._w, grip._shown))
ns.db.guideWidth = 320
ns.RefreshAll()

# 4. closed: a button to open it again
ok, err = script(cv.close, "OnClick", "LeftButton")
button = G.HearthboundGuideButton
check("closing the guide hides it", ok and ns.db.guide is False and not frame._shown, (err, ns.db.guide, frame._shown))
check("...and leaves a button in its place", button is not None and button._shown)
check("...a small one that says Show guide", button.text._text == "SHOW GUIDE" and button._h <= 24
      and 0 < button._w < 140, (button.text._text, button._w, button._h))
check("...which the message names", "button" in printed(), printed())
ok, err = script(button, "OnEnter")
check("the button says what it does", ok, err)
ok, err = script(button, "OnDragStop")
check("moving the button keeps its place", ok and ns.db.positions.guideButton is not None, err)
ok, err = script(button, "OnClick", "LeftButton")
check("clicking it opens the guide again", ok and ns.db.guide is True and frame._shown, (err, ns.db.guide, frame._shown))
check("...and the button goes", not button._shown)
ns.db.guide = False
ns.RefreshAll()
check("closed another way (/hb guide, Settings): the button too", button._shown)
ns.db.guideReopen = False
ns.RefreshAll()
check("the button switched off in Settings: none", not button._shown)
ns.db.guide = True
ns.RefreshAll()
ok, err = script(cv.close, "OnClick", "LeftButton")
check("...closing then says /hb guide brings it back", ok and not button._shown and "/hb guide" in printed()
      and "button" not in printed(), printed())


# 5. the arrow with the guide closed: gone (as it comes), or kept pointing at your steps
ns.db.guideReopen = True
ns.db.guide, ns.db.guideArrow = True, True
ns.RefreshAll()
arrow = G.HearthboundGuideArrow
check("the arrow is up with the guide", arrow is not None and arrow._shown, arrow and arrow._shown)
ns.db.guide = False
ns.RefreshAll()
check("the guide closed: the arrow goes too (as it comes)", not arrow._shown)
ns.db.guideArrowAlone = True
ns.RefreshAll()
check("set to stay: the arrow is back with the guide still closed", arrow._shown and not frame._shown, (arrow._shown, frame._shown))
first = ns.GuideCurrent()[0]
ns.GuideNext()
ns.RefreshAll()
moved = ns.GuideCurrent()[0]
check("...and it follows the guide as it moves on", arrow._shown and moved is not None and moved != first
      and L.eval("function(a) return a.label and a.label._text end")(arrow) is not None)
ns.db.guideArrow = False
ns.RefreshAll()
check("the arrow itself switched off: none", not arrow._shown)

print("ALL PASSED" if not fails else "FAILED: " + str(fails))
