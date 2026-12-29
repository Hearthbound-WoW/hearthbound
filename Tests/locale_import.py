# Builds Locales/<lang>_Route.lua: the levelling routes' texts (GuideData.lua and
# GuideDataAlliance.lua) in another language, for the guide when that language is
# chosen (Settings > Look & minimap > Language).
#
#   python Tests/locale_import.py <upstream checkout> [frFR|ruRU] [--write]
#
# The upstream's guide translations (guides/locales/<lang>/forever, GPL-3.0) give
# each text of its .guide files in the language, with the game's names inside as
# tokens ({npc:3143}); the comment above each line lists the tokens' English
# names, so the English text the route import wrote can be found again. The
# names: NPCs, objects, items and quests from the upstream's names pack
# (addon/Polestar_<lang>/Names.lua - the game's own names); zones, areas, spells
# and factions are left as tokens for the game to name ({zone:1411:Durotar},
# the English after the second colon for when it can't).
#
# What the route import writes itself ("Kill Mottled Boar", "Collect 8 Cactus
# Apple", "Reach level 12"...) is put into the language here, with the names in it.
#
# Read as data only. Run after route_import.py.
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, "..")
args = [a for a in sys.argv[1:] if not a.startswith("--")]
WRITE = "--write" in sys.argv
if not args:
    sys.exit("usage: locale_import.py <upstream checkout> [frFR|ruRU] [--write]")
SRC = args[0]
LANG = args[1] if len(args) > 1 else "frFR"
GUIDES = os.path.join(SRC, "guides", "locales", LANG, "forever")
NAMES = os.path.join(SRC, "addon", "Polestar_" + LANG, "Names.lua")
OUT = os.path.join(ADDON, "Locales", LANG + "_Route.lua")
warnings = []

# ------------------------------------------------------------------ the upstream's translations


def lua_string(s, i):
    """the Lua string literal starting at s[i] (a quote): (its text, the index after it)"""
    q, out, i = s[i], [], i + 1
    while s[i] != q:
        c = s[i]
        if c == "\\":
            n = s[i + 1]
            out.append({"n": "\n", "t": "\t", "\\": "\\", '"': '"', "'": "'"}.get(n, n))
            i += 2
        else:
            out.append(c)
            i += 1
    return "".join(out), i + 1


TOKEN = re.compile(r"\{(\w+):(\d+)\}")
english_of = {}   # (kind, id) -> its English name, from the comments
translated = {}   # tokened English -> tokened translation


def read_translations():
    for root, _, files in os.walk(GUIDES):
        for f in files:
            if not f.endswith(".lua"):
                continue
            for line in open(os.path.join(root, f), encoding="utf-8"):
                body = line.strip()
                if body.startswith("-- {") and not body.startswith("-- {\""):
                    for part in body[3:].split(" · "):
                        m = re.match(r"\{(\w+):(\d+)\} (.+?)( \(no name in this language.*\))?$", part)
                        if m:
                            english_of.setdefault((m.group(1), int(m.group(2))), m.group(3))
                    continue
                if not body.startswith('["'):
                    continue  # (comments: a line no longer in the guide, "was:" ones)
                key, i = lua_string(body, 1)
                rest = body[i:].lstrip("] =")
                if not rest.startswith('"'):
                    continue
                value, _ = lua_string(rest, 0)
                if value:
                    translated[key] = value


def detoken(text):
    """a tokened text in English, as the .guide file has it"""
    return TOKEN.sub(lambda m: english_of.get((m.group(1), int(m.group(2))), m.group(0)), text)


# ------------------------------------------------------------------ the game's names in the language
names = {}  # kind -> {id: name}


def read_names():
    text = open(NAMES, encoding="utf-8").read()
    for m in re.finditer(r'R\("(\w+)", \d+, \d+, \[\[(.*?)\]\]\)', text, re.S):
        into = names.setdefault(m.group(1), {})
        for line in m.group(2).splitlines():
            if "\t" in line:
                ident, name = line.split("\t", 1)
                if ident.isdigit():
                    into[int(ident)] = re.sub(r"%([0-9A-Fa-f]{2})", lambda h: chr(int(h.group(1), 16)), name)


DB = json.load(open(os.path.join(HERE, "questiedb.json")))
by_english = {}  # an English name -> [(kind, id)] (the names the route import wrote)
for kind, table in (("npc", DB["Npc"]), ("object", DB["Object"]), ("item", DB["Item"])):
    for ident, rec in table.items():
        if rec.get("name"):
            by_english.setdefault(rec["name"], []).append((kind, int(ident)))
for (kind, ident), name in english_of.items():
    if kind in ("npc", "object", "item"):
        by_english.setdefault(name, []).insert(0, (kind, ident))

ROUTE_ZONES = {}  # an English zone name -> its uiMap (for the game to name)
guide_lua = open(os.path.join(ADDON, "Guide.lua"), encoding="utf-8").read()
block = guide_lua[guide_lua.index("local ZONE_MAPS = {"):]
AREA_UIMAP = {int(a): int(u) for a, u in re.findall(r"\[(\d+)\] = (\d+)", block[:block.index("}")])}


# skills: the game has no way to name one from its ID (the professions the routes name)
SKILLS = {"frFR": {129: "Secourisme", 164: "Forge", 165: "Travail du cuir", 171: "Alchimie", 182: "Herboristerie",
                   186: "Minage", 185: "Cuisine", 197: "Couture", 202: "Ingénierie", 333: "Enchantement",
                   356: "Pêche", 393: "Dépeçage"},
          "ruRU": {129: "Первая помощь", 164: "Кузнечное дело", 165: "Кожевничество", 171: "Алхимия",
                   182: "Травничество", 186: "Горное дело", 185: "Кулинария", 197: "Портняжное дело",
                   202: "Инженерное дело", 333: "Наложение чар", 356: "Рыбная ловля", 393: "Снятие шкур"}}


def named(kind, ident, english):
    """a name in the text: the language's, the game's token, or the English"""
    if kind in ("npc", "object", "item", "quest"):
        return names.get(kind, {}).get(ident) or english
    if kind == "skill":
        return SKILLS.get(LANG, {}).get(ident) or english
    return "{%s:%d:%s}" % (kind, ident, english)  # (Guide.lua asks the game)


def retoken(text):
    """a tokened translation, with the names in it"""
    return TOKEN.sub(lambda m: named(m.group(1), int(m.group(2)),
                                     english_of.get((m.group(1), int(m.group(2))), "?")), text)


def name_in(english):
    """an English name of an NPC, object or item in the language (None if none is known)"""
    for kind, ident in by_english.get(english, []):
        n = names.get(kind, {}).get(ident)
        if n:
            return n
    return None


# ------------------------------------------------------------------ what the route import writes itself
PHRASES = {
    "frFR": {
        "Kill %s": "Tuer %s", "Talk to %s": "Parler à %s", "Click the %s": "Cliquer sur %s",
        "Collect %s": "Ramasser %s", "Use the %s": "Utiliser %s", "Train with %s": "Apprendre auprès de %s",
        "Buy %s": "Acheter %s", "Abandon %s": "Abandonner %s", "%s flight path": "trajet aérien de %s",
        "Reach level %s": "Atteindre le niveau %s",
        "Train at your class trainer": "Aller voir votre maître de classe",
        "Visit the trainer": "Aller voir le maître",
        "Sell junk and repair": "Vendre les objets inutiles et réparer",
        "Buy supplies": "Acheter des provisions",
        "Set your hearthstone at the nearest inn": "Lier votre pierre de foyer à l'auberge la plus proche",
        "Collect the item": "Ramasser l'objet",
    },
    # (Russian: the name after a colon, as the upstream's translators write them, so it needn't be declined)
    "ruRU": {
        "Kill %s": "Убейте: %s", "Talk to %s": "Поговорите: %s", "Click the %s": "Щелкните: %s",
        "Collect %s": "Соберите: %s", "Use the %s": "Используйте: %s", "Train with %s": "Учитель: %s",
        "Buy %s": "Купите: %s", "Abandon %s": "Откажитесь от задания: %s", "%s flight path": "Маршрут полета: %s",
        "Reach level %s": "Достигните уровня %s",
        "Train at your class trainer": "Посетите учителя своего класса",
        "Visit the trainer": "Посетите учителя",
        "Sell junk and repair": "Продайте хлам и почините снаряжение",
        "Buy supplies": "Купите припасы",
        "Set your hearthstone at the nearest inn": "Привяжите камень возвращения в ближайшей таверне",
        "Collect the item": "Подберите предмет",
    },
}
AND = {"frFR": " et ", "ruRU": " и "}
if LANG not in PHRASES:
    sys.exit("no phrases for %s yet: add them to PHRASES and AND" % LANG)
OWN = PHRASES[LANG]  # the route import's own phrases, in the language
PATTERNS = [(re.compile("^" + re.escape(k).replace("%s", "(.+)") + "$"), v) for k, v in OWN.items() if "%s" in k]
quest_by_english = {}  # an English quest name -> its quests (for "Abandon ...")


def quest_name(english):
    for q in quest_by_english.get(english, []):
        n = names.get("quest", {}).get(q)
        if n:
            return n
    return None


def place_name(english):
    """an area or zone the upstream names: a token for the game to name"""
    kind, ident = area_by_english.get(english, (None, None))
    return kind and "{%s:%d:%s}" % (kind, ident, english)


def thing(words):
    """"8 Cactus Apple" / "Mottled Boar" / a quest or a place -> in the language (the
    English name if the language has none: the phrase around it is still translated)"""
    m = re.match(r"^(\d+) (.+)$", words)
    count, name = (m.group(1) + " ", m.group(2)) if m else ("", words)
    return count + (name_in(name) or quest_name(name) or place_name(name) or name)


def translate(english, section_title=False):
    """an English text of the route in the language, or None"""
    if not english:
        return None
    key = tokened.get(english)
    if key is not None:
        return retoken(translated[key])
    if english in OWN:
        return OWN[english]
    for pat, fr in PATTERNS:
        m = pat.match(english)
        if m:
            t = thing(m.group(1))
            if t:
                return fr % t
    if "; " in english:  # merged goals: "Kill X; Collect Y"
        parts = [translate(p) for p in english.split("; ")]
        if all(parts):
            return "; ".join(parts)
    if section_title:  # a guide's title: its zones ("Loch Modan, Redridge Mountains & Westfall")
        parts = re.split(r"(, | & )", english)
        out, any_named = [], False
        for p in parts:
            if p in (", ", " & "):
                out.append(AND[LANG] if p == " & " else ", ")
            elif p in ZONE_ID and ZONE_ID[p] in AREA_UIMAP:
                out.append("{zone:%d:%s}" % (AREA_UIMAP[ZONE_ID[p]], p))
                any_named = True
            else:
                t = translate(p)
                out.append(t or p)
                any_named = any_named or t is not None
        return "".join(out) if any_named else None
    return name_in(english) or quest_name(english) or place_name(english)


# zone names (the route import's own list)
ZONE_ID = {}
ri = open(os.path.join(HERE, "route_import.py"), encoding="utf-8").read()
zb = ri[ri.index("ZONE_ID.update({"):]
for name, ident in re.findall(r'"([^"]+)": (\d+)', zb[:zb.index("})")]):
    ZONE_ID[name] = int(ident)

# ------------------------------------------------------------------ the routes' texts
read_translations()
read_names()
area_by_english = {name: (kind, ident) for (kind, ident), name in english_of.items() if kind in ("area", "zone")}
tokened = {}  # English as the route has it -> the tokened key
for key in translated:
    tokened.setdefault(detoken(key), key)

STR = r'"((?:[^"\\]|\\.)*)"'


def unescape(s):
    return re.sub(r"\\(.)", lambda m: {"n": "\n"}.get(m.group(1), m.group(1)), s)


texts, quests, targets = {}, {}, {}
seen, missing, tried = 0, {}, set()
for route in ("GuideData.lua", "GuideDataAlliance.lua"):
    for line in open(os.path.join(ADDON, route), encoding="utf-8"):
        if not line.startswith("  {t="):
            continue
        q = re.search(r"\bq=(\d+)", line)
        nm = re.search(r"\bname=" + STR, line.split("target=")[0])
        if q and nm:
            quest_by_english.setdefault(unescape(nm.group(1)), []).append(int(q.group(1)))
for route in ("GuideData.lua", "GuideDataAlliance.lua"):
    for line in open(os.path.join(ADDON, route), encoding="utf-8"):
        if not line.startswith("  {t="):
            continue
        q = re.search(r"\bq=(\d+)", line)
        if q and int(q.group(1)) in names.get("quest", {}):
            quests[int(q.group(1))] = names["quest"][int(q.group(1))]
        tg = re.search(r'target=\{kind="(\w+)", id=(\d+)', line)
        if tg and int(tg.group(2)) in names.get(tg.group(1), {}):
            targets.setdefault(tg.group(1), {})[int(tg.group(2))] = names[tg.group(1)][int(tg.group(2))]
        t = re.search(r'\{t="(\w+)"', line).group(1)
        for field in ("text", "note", "tip", "place", "gw", "section"):
            m = re.search(r"\b" + field + "=" + STR, line)
            if not m:
                continue
            english = unescape(m.group(1))
            if field == "text" and t in ("SH", "H", "F"):
                continue  # town names, matched against the game's
            if (field, english) in tried:
                continue
            tried.add((field, english))
            seen += 1
            if field == "section":
                sm = re.match(r"^(.*) \(([^()]*)\)$", english)
                title, levels = (sm.group(1), sm.group(2)) if sm else (english, None)
                fr = translate(title, section_title=True)
                fr = fr and (fr + (" (%s)" % levels if levels else ""))
            else:
                fr = translate(english)
            if fr and fr != english:
                texts[english] = fr
            elif not fr:
                missing[field] = missing.get(field, 0) + 1

print("%s: %d upstream lines, %d names (%s)" % (LANG, len(translated), sum(len(v) for v in names.values()),
                                              ", ".join("%s %d" % (k, len(v)) for k, v in sorted(names.items()))))
print("route texts: %d, in %s: %d; quest names %d, targets %d" % (
    seen, LANG, len(texts), len(quests), sum(len(v) for v in targets.values())))
print("left in English, by field:", missing)
for w in warnings:
    print("warning:", w)


def lua(v):
    return '"' + v.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


if WRITE:
    pack = os.path.join(SRC, "guides", "pack.json")
    version = "v" + json.load(open(pack))["version"] if os.path.exists(pack) else "(version not known)"
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("-- The levelling routes' texts in %s, for the guide when that language is chosen.\n" % LANG)
        f.write("-- Translations from github.com/fitzforge/polestar %s (guides/locales/%s), GPL-3.0-only;\n" % (version, LANG))
        f.write("-- names of NPCs, objects, items and quests from its Polestar_%s/Names.lua (the game's own\n" % LANG)
        f.write("-- names: names and texts of the game belong to Blizzard Entertainment).\n")
        f.write("-- Built by Tests/locale_import.py - don't edit by hand. {zone:1411:Durotar}: the game names\n")
        f.write("-- it (a zone's map, an area, a spell, a faction), the English after the colon if it can't.\n")
        f.write("-- Read once the saved settings say which language (Core.lua): otherwise dropped unread.\n")
        f.write("local _, ns = ...\n")
        f.write("ns.LocaleRoute = ns.LocaleRoute or {}\n")
        f.write("ns.LocaleRoute.%s = function() return {\n" % LANG)
        f.write("  text = {\n")
        for k in sorted(texts):
            f.write("    [%s] = %s,\n" % (lua(k), lua(texts[k])))
        f.write("  },\n  quest = {\n")
        for k in sorted(quests):
            f.write("    [%d] = %s,\n" % (k, lua(quests[k])))
        f.write("  },\n")
        for kind in sorted(targets):
            f.write("  %s = {\n" % kind)
            for k in sorted(targets[kind]):
                f.write("    [%d] = %s,\n" % (k, lua(targets[kind][k])))
            f.write("  },\n")
        f.write("} end\n")
    print("wrote", OUT)
