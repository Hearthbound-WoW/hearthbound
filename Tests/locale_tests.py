# The language setting: Hearthbound in French (Locales/frFR.lua for its own
# words, Locales/frFR_Route.lua for the route's), English when that's chosen
# or the game's language has no translation, the languages not chosen dropped
# once the saved settings are read, and the guide's steps put into French.
# Run: python Tests/locale_tests.py
import os
import re
from lupa import LuaRuntime

HERE = os.path.dirname(os.path.abspath(__file__)).replace(os.sep, "/") + "/"
ADDON = HERE + "../"
fails = []


def check(name, cond, info=""):
    print(("PASS " if cond else "FAIL ") + name + ("" if cond else "   " + str(info)))
    if not cond:
        fails.append(name)


TOC = [l.strip() for l in open(ADDON + "Hearthbound.toc", encoding="utf-8") if l.strip() and not l.startswith("#")]


# 1. the whole addon, with a saved language and a game language
def whole_addon(language=None, locale="enUS", record=False):
    L = LuaRuntime(unpack_returned_tuples=True)
    L.execute(open(HERE + "wowmock.lua", encoding="utf-8").read())
    L.execute(f'function GetLocale() return "{locale}" end')
    if language:
        L.execute(f'HearthboundDB = {{ language = "{language}" }}')
    ns = L.table()
    load = L.eval("""function(src, name, ns)
        local fn, err = load(src, "@" .. name)
        if not fn then return false, err end
        local ok, e = pcall(fn, "Hearthbound", ns)
        return ok, e
    end""")
    errors = []
    for f in TOC:
        src = open(ADDON + f.replace("\\", "/"), encoding="utf-8").read()
        if f == "Setup.lua":
            src += "\nns._setupPages = PAGES\n"
        ok, err = load(src, f, ns)
        if not ok:
            errors.append((f, err))
    seen = L.table()
    L.eval("""function(ns, seen)
        local real = ns.L
        ns.L = function(t) if type(t) == "string" and t ~= "" then seen[t] = true end return real(t) end
    end""")(ns, seen)
    L.execute("""for _, f in ipairs(MOCK.frames) do
        local fn = rawget(f, "_scripts") and f._scripts.OnEvent
        if fn then pcall(fn, f, "ADDON_LOADED", "Hearthbound") end
    end""")
    return L, ns, errors, seen


L, ns, errors, _ = whole_addon("frFR")
check("the whole addon loads with French chosen", not errors, errors[:3])
check("...French is the language", ns.language == "frFR", ns.language)
check("...its own words are in French", ns.L("Settings") == "Paramètres" and ns.L("Accept") == "Accepter", ns.L("Settings"))
check("...a text with no French stays as it is", ns.L("Not a real setting") == "Not a real setting")
check("...the route's texts are built", ns.routeText and len(list(ns.routeText.text.keys())) > 5000)
check("...with the quests' French names", ns.routeText and ns.routeText.quest[4641] is not None, ns.routeText and ns.routeText.quest[4641])
check("...and the unbuilt languages dropped", ns.LocaleText is None and ns.LocaleRoute is None)

L, ns, errors, _ = whole_addon(None, "frFR")
check("a French game, nothing chosen: French", not errors and ns.language == "frFR" and ns.L("Language") == "Langue", (errors[:3], ns.language))
L, ns, errors, _ = whole_addon("auto", "frFR")
check("a French game, Automatic chosen: French", ns.language == "frFR")
L, ns, errors, _ = whole_addon("enUS", "frFR")
check("a French game with English chosen: English", ns.language == "enUS" and ns.L("Settings") == "Settings", ns.language)
check("...no route texts built", ns.routeText is None)
check("...and the French dropped all the same", ns.LocaleText is None and ns.LocaleRoute is None)
L, ns, errors, _ = whole_addon(None, "deDE")
check("a game language with no translation: English", not errors and ns.language == "enUS" and ns.routeText is None, ns.language)
L, ns, errors, _ = whole_addon(None, "enUS")
check("an English game: English", ns.language == "enUS" and ns.L("Accept") == "Accept")

# 2. the settings, setup and menu in French: every text of Hearthbound's own
# that they show has its French
L, ns, errors, seen = whole_addon("frFR", record=True)
L.execute("""for _, f in ipairs(MOCK.frames) do
    local fn = rawget(f, "_scripts") and f._scripts.OnEvent
    if fn then pcall(fn, f, "PLAYER_LOGIN") end
end
for _ = 1, 50 do MOCK.time = MOCK.time + 0.5 MOCK.RunTimers() end""")
opened = all(L.eval("function(ns, k) return (pcall(ns.ShellOpen, k)) end")(ns, k)
             for k in ("settings", "quests", "dungeons", "character", "achievements", "guide", "cards"))
check("every page of the window opens in French", opened)
L.eval("""function(ns)
    for _, p in ipairs(ns._setupPages) do
        ns.L(p.title)
        for _, c in ipairs(p.checks or {}) do ns.L(c[1]) ns.L(c[3]) end
    end
    pcall(ns.ShowSetup)
end""")(ns)
french = L.eval("function(ns, t) return ns.L(t) end")
sources = "".join(open(ADDON + f, encoding="utf-8").read() for f in ("Options.lua", "Setup.lua", "Shell.lua", "Core.lua"))


def literal(text):
    """the text as written in a Lua string in the source"""
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


own = [t for t in seen.keys() if literal(t) in sources]
SAME = ("Hearthbound", "Version", "Extras", "English", "Français", "Arial Narrow", "Morpheus", "Skurri") # the same in French
untranslated = sorted(t for t in own if french(ns, t) == t and t not in SAME)
check("the settings, setup and menu show their own words", len(own) > 300, len(own))
check("...every one of them in French", not untranslated, untranslated[:10])
check("the language setting is among the settings", "Language" in list(seen.keys()))

# 3. the guide (harness.lua) in French: the step's quest, who it sends you to
# and its notes, the verbs, the zone names the game gives
lr = LuaRuntime(unpack_returned_tuples=True)
lr.execute(open(HERE + "harness.lua", encoding="utf-8").read())
W, hns = lr.globals().W, lr.globals().HARNESS_NS
W.race, W.raceFile, W.raceId, W.classFile, W.classId, W.level = "Orc", "Orc", 2, "WARRIOR", 1, 1
hns.LocaleText, hns.LocaleRoute = lr.table(), lr.table()
W.load(ADDON + "Locales/frFR.lua")
W.load(ADDON + "Locales/frFR_Route.lua")
lr.execute("""local ui = HARNESS_NS.LocaleText.frFR()
HARNESS_NS.L = function(t) return t and ui[t] or t end
HARNESS_NS.routeText = HARNESS_NS.LocaleRoute.frFR()
HARNESS_G.C_Map.GetMapInfo = function(id) if id == 1411 then return { name = "Durotar (fr)" } end end""")
route = hns.routeText
W.load(ADDON + "GuideData.lua")
W.load(ADDON + "GuideExtras.lua")
W.load(ADDON + "Guide.lua")
for fn in hns.inits.values():
    fn()
W.fire("PLAYER_LOGIN")
W.runTimers()
W.fire("QUEST_LOG_UPDATE")
W.runTimers()
W.tick()
s = hns.GuideCurrent()[0]
title = hns.GuideStepTitle(s)
check("the first step is in French", s and s.q and s.name == route.quest[s.q], (s and s.q, s and s.name))
check("...with its French verb", s and (s.t != "A" or "Accepter" in title), title)
steps = list(hns._dbg.list().values())
english, texts = {}, {}
for line in open(ADDON + "GuideData.lua", encoding="utf-8"):
    for m in re.finditer(r'\bnote="((?:[^"\\]|\\.)*)"', line):
        english[m.group(1)] = True
    for m in re.finditer(r'\btext="((?:[^"\\]|\\.)*)"', line):
        texts[m.group(1)] = True
notes = [st.note for st in steps if st.note]
put = sum(1 for n in notes if n not in english)
check("the route's notes are put into French", notes and put > len(notes) / 3, (put, len(notes)))
check("a zone in a text: the game's name for it", "{zone:" not in "".join(str(n) for n in notes))
check("...as the game gives it", hns.GuideText("Durotar") in ("Durotar (fr)", "Durotar"), hns.GuideText("Durotar"))
targets = [st.target for st in steps if st.target and st.target.kind == "npc" and route.npc[st.target.id]]
check("who a step sends you to: their French name",
      targets and all(t.name == route.npc[t.id] for t in targets), len(targets))
check("town names stay English (the hearth and flight checks match them)",
      all(st.text in texts for st in steps if st.t in ("H", "SH", "F") and st.text),
      [st.text for st in steps if st.t in ("H", "SH", "F") and st.text and st.text not in texts][:5])

print("ALL PASSED" if not fails else "FAILED: " + str(fails))
