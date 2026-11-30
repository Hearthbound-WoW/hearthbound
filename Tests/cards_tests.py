# Enemy cards (Cards.lua) in the fake WoW (wowmock.lua) with the whole addon loaded:
# cards are collected quietly - no pop-up, chat line or sound when one drops - for new
# settings and, once, for existing ones that had them on; switching one back on keeps it on.
# Run: python Tests/cards_tests.py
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


def boot(saved):
    """the whole addon, logging in with these saved settings (Lua table text, or None)"""
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(os.path.join(HERE, "wowmock.lua"), encoding="utf-8").read())
    if saved:
        L.execute("HearthboundDB = " + saved)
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
    L.globals().MOCK.RunTimers()
    return L, ns, errors


# new settings: collected, quietly
L, ns, errors = boot(None)
check("the addon loads", not errors, errors)
check("new settings: cards collected", ns.db.cards is True)
check("...with no pop-up, chat line or sound", ns.db.cardPopups is False and ns.db.cardChat is False
      and ns.db.cardSounds is False)

# existing settings that had them all on: off, once; collecting stays on
L, ns, errors = boot("{ cards = true, cardPopups = true, cardChat = true, cardSounds = true }")
check("existing settings: the pop-up, chat line and sound are switched off",
      ns.db.cardPopups is False and ns.db.cardChat is False and ns.db.cardSounds is False)
check("...and cards are still collected", ns.db.cards is True)
G = L.globals()
printed_before = len(G.MOCK.printed)
ns.CollectCard("Mottled Boar", "xp")
G.MOCK.RunTimers()
got = ns.cdb.cards and ns.cdb.cards["Mottled Boar"]
check("killing a new enemy collects its card", got is not None)
popup = G.HearthboundCardPopup
check("...with no pop-up", popup is None or not popup._shown)
said = [str(m) for m in list(G.MOCK.printed.values())[printed_before:]]
check("...and no chat line", not any("New card" in m for m in said), said)

# (nameplate stacking: on by default now, and switched on once for settings that had it off)
L, ns, errors = boot("{ plateStacking = false }")
check("existing settings with nameplate stacking off: switched on once", ns.db.plateStacking is True)
L, ns, errors = boot("{ plateStacking = false, plateStackOnApplied = true }")
check("...and off again if you turn it off after that", ns.db.plateStacking is False)

# the "don't leave yet" alert: off by default now, and switched off once for settings that had it on
L, ns, errors = boot(None)
check("new settings: no alert for quests you leave behind", ns.db.leaveTownAlert is False)
L, ns, errors = boot("{ leaveTownAlert = true }")
check("existing settings with it on: switched off once", ns.db.leaveTownAlert is False)
L, ns, errors = boot("{ leaveTownAlert = true, leaveAlertOffApplied = true }")
check("...and on again if you turn it on after that", ns.db.leaveTownAlert is True)

# switched back on: it stays on next time
L, ns, errors = boot("{ cards = true, cardPopups = true, cardsQuietApplied = true }")
check("one you switch back on stays on", ns.db.cardPopups is True)
errs = [str(e)[:200] for e in list(L.globals().MOCK.errors.values())]
check("no errors", not errs, errs[:3])

print()
print("ALL PASS" if not fails else f"{len(fails)} FAILED: {fails}")
sys.exit(1 if fails else 0)
