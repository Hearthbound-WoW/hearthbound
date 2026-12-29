local ADDON_NAME, ns = ...

-- What's new: the first time you load a new version, one window of what
-- changed, with a link to each new setting. /hb new shows it again.
--
-- Each release adds an entry at the top of ns.WHATS_NEW: its version and a few
-- items, each { title, text, settings = the Settings category to open }.
-- (Tests/build_release.py won't pack a version that has no entry here.)

local format = string.format

ns.WHATS_NEW = {
    { version = "0.20.1", items = {
        { "No more double quest markers on the minimap",
          "The game already marks the quest givers near you on the minimap, so Hearthbound's own ! and ? there doubled them. Hearthbound's now stay on the world map; turn on Quest pins on the minimap too in Settings if you'd rather have them there as well.",
          settings = "quests" },
    } },
    { version = "0.20.0", items = {
        { "Hearthbound in Russian",
          "Settings > Language now has Russian too. The settings, setup and menu are translated, and so are the guide's steps: quest, NPC and item names in the game's Russian, and most of the route's instructions. On a game in another language it uses the game's Cyrillic font. A reload switches it.",
          settings = "layout" },
        { "Resize the guide window",
          "Drag the guide's bottom-right corner to make it wider or narrower (right-click the corner for the usual width), or set Guide width in Settings. The window's height still fits the step.",
          settings = "guide" },
        { "A Show guide button when it's closed",
          "Closing the guide leaves a small Show guide box in its place: click it to open the guide again, drag it anywhere. It can be switched off in Settings.",
          settings = "guide" },
        { "The arrow can stay when the guide is closed",
          "Turn on Keep the arrow when the guide is closed, and the arrow stays on screen with the window shut, still pointing at your next step as you quest.",
          settings = "guide" },
    } },
    { version = "0.19.0", items = {
        { "Hearthbound in French",
          "Choose the language in Settings: Automatic (your game's language), English or Fran\195\167ais. In French the settings, setup and menu are translated, and so are the guide's steps: quest, NPC and item names in the game's French, and most of the route's instructions. A reload switches it.",
          settings = "layout" },
    } },
    { version = "0.18.0", items = {
        { "The Alliance has a levelling guide",
          "A step-by-step route from 1 to 60 for every Alliance race, from your starting zone to Silithus. Each character gets their own faction's guide by itself: there's nothing to choose.",
          settings = "guide" },
        { "Alliance dungeon guides",
          "The Deadmines, the Stockade, Gnomeregan and the other dungeons have their Alliance quests, and the attunements use the Alliance's own chains.",
          settings = "dungeons" },
        { "Less memory again",
          "Quests the guide keeps reading stay kept through the game's memory clean-ups, instead of being read in again after each one.",
          settings = "guide" },
    } },
    { version = "0.17.3", items = {
        { "Less memory on long sessions",
          "The addon's memory no longer climbs so far between the game's clean-ups: the guide, the quest targets and the achievements make much less garbage as you play.",
          settings = "guide" },
    } },
    { version = "0.17.2", items = {
        { "Completed quests by continent",
          "The quest log's Completed section groups its quests by the continent they're handed in on: yours first, then the others.",
          settings = "quests" },
        { "No more repeated \"Go to\" steps",
          "Steps where you gather or kill around an area showed the same \"Go to\" place several times over. Now the guide shows the one task, with the area's path as a tip. Your place in the guide carries over.",
          settings = "guide" },
        { "Route fixes from 40 to 60",
          "The Riverglades' Twilight camp quests point at the right map, Bloodscalp Ears is done alongside Zimmix's key in Stranglethorn, and Mount Hyjal has better herb spots and the way into Deadwood Den.",
          settings = "guide" },
    } },
    { version = "0.17.1", items = {
        { "Completed quests in your quest log",
          "The quest log beside the map has a Completed section after your quests: the ones that are done and ready to hand in, with who takes each. Click one to open it, right-click to mark where it's handed in.",
          settings = "quests" },
    } },
    { version = "0.17.0", items = {
        { "A reworked levelling route",
          "From level 15 up the route has over a hundred more quests, among them Forever's own in Azshara, Booty Bay, Tanaris, Alterac, the Blasted Lands and Mount Hyjal, and every part of it is re-levelled. Your place in the guide carries over.",
          settings = "guide" },
        { "Fuller dungeon guides",
          "Maraudon's guide has the new quests around it, and the level 60 dungeons include Lord Valthalak's amulet chain. The Molten Core attunement is gone for now: the game doesn't offer it yet.",
          settings = "dungeons" },
        { "More quests known",
          "About a hundred more quests, with their givers and where things are, for the map pins and the guide.",
          settings = "quests" },
    } },
    { version = "0.16.5", items = {
        { "The levelling panel is off until you want it",
          "The window with your XP per hour and time to level is now hidden unless you turn it on. If you used it, switch it back on under Levelling panel, or type /hb panel show. It stays on after that.",
          settings = "panel" },
        { "The setup asks about the panel",
          "The first-time setup has a page for the levelling panel: whether to show it, its compact size, and hiding it in combat. /hb setup runs it again.",
          settings = "panel" },
    } },
    { version = "0.16.4", items = {
        { "The guide stays put when you take a quest",
          "Accepting a quest could send the guide leaping far ahead to whatever was close by. Now it keeps your place and moves to the next step you still need. Pick-ups come before quests to do, and a finished quest is still handed in when you're near.",
          settings = "guide" },
        { "Hearth and flight path steps aren't skipped",
          "Taking the next quest early could skip setting your hearth or getting a flight path. Those steps now stay while you're standing by them.",
          settings = "guide" },
    } },
    { version = "0.16.3", items = {
        { "The game's own boss portraits",
          "The dungeon run window shows each boss's portrait as the game draws it, and 12 more bosses have one from the start. Some bosses in the new dungeons show a skull until you've seen them.",
          settings = "dungeons" },
        { "Boss kills at level 60",
          "A boss is crossed off when you or your party see it dead, so one that gives no XP and has no boss event counts too.",
          settings = "dungeons" },
    } },
    { version = "0.16.2", items = {
        { "Another fix for stuck loading screens",
          "Leaving a dungeon, or hearthing out, could still leave you stuck on the loading screen. The run window's boss faces are flat pictures now instead of live 3D models, the likely cause. A few bosses may show a skull until you've seen them.",
          settings = "dungeons" },
        { "The right face for each boss",
          "Some bosses in the run window had been remembered with another boss's face.",
          settings = "dungeons" },
    } },
    { version = "0.16.1", items = {
        { "No more stuck loading screens",
          "Leaving a dungeon with the run window open could hang the loading screen for good. The window's boss faces now let go before the loading screen and come back after it.",
          settings = "dungeons" },
        { "Quest markers on OpenMap's map",
          "With OpenMap, the ! and ? markers show on its big map straight away, above its art and icons, and stay put as you pan and zoom.",
          settings = "quests" },
    } },
    { version = "0.16.0", items = {
        { "A guide for every dungeon and key",
          "Each dungeon has a guide of its own: pick up its quests (and the ones they need first), go in, do them, hand them in. So do the attunements and keys - the Shadowforge Key, Molten Core, Onyxia and more. Open one from the guide's ... menu; << Route takes you back to the step you left.",
          settings = "guide" },
        { "The route follows the dungeon's guide",
          "When the levelling route reaches a dungeon, it switches to that dungeon's guide, and comes back to the route once its quests are handed in.",
          settings = "guide" },
        { "Quest markers on your maps",
          "! where a quest you can take is given, ? where one's ready to hand in, on the world map and the minimap. Hover one for each quest's name and level; click it to set a marker.",
          settings = "quests" },
        { "Nothing else to install",
          "Hearthbound carries its own quest database now: givers, hand-ins, chains and dungeon quests all work with no other quest addon." },
        { "The training plan is gone",
          "The list beside the class trainer has been taken out." },
    } },
    { version = "0.15.0", items = {
        { "A training plan at your trainer",
          "Beside the class trainer window: what's worth buying now, what can wait (a new rank of a spell you don't keep on your bars), and what your next three visits will cost - with a warning when your gold won't stretch. Click a skill to move it between the two.",
          settings = "panel" },
        { "No needless side trips",
          "The route skips a detour when you don't hold the quest it's for, and the levelling route is refreshed all the way to 60.",
          settings = "guide" },
        { "Rewards picked for your level",
          "The quest reward picker weighs stats for your level as well as your spec, so what's best at 15 isn't judged by what's best at 60." },
        { "A dungeon instead of a long grind",
          "When the grind to your next level would take over an hour, Grind spots names the dungeon at your level whose quests give the most XP. Hover for its quests and rewards, click to open it in the journal.",
          settings = "panel" },
    } },
    { version = "0.14.10", items = {
        { "A fresher route",
          "Dozens of fixes along the way to 60: Carnage's flesh before his head, the Soul Gem on Yenniku while he's alive, each Remote Explosive Charge naming its ship, the Darrowshire ghouls named, Andorhal's silos for A Matter of Time, and Mount Hyjal's bonfires and Malorne's Retreat reworked.",
          settings = "guide" },
        { "More quests on the way",
          "Whelps are the Worst!, Dragon Scales, Post Burnt Tails and Active Ingredient in Dustwallow Marsh, Another Power Source? in Tanaris, The Swarm Grows, Forsaken Aid and more. The start camps' Camping 101 quests show for every profession you've learned.",
          settings = "guide" },
        { "Dungeon Set 2 for every class",
          "At 58-60 the class quest notes include the long chain that upgrades your first dungeon set." },
    } },
    { version = "0.14.9", items = {
        { "See what enemies are casting",
          "The cast bar under each enemy's nameplate works now: the spell's icon and name, filling as they cast and draining as they channel. Gold - you can interrupt it; grey - you can't.",
          settings = "plates" },
    } },
    { version = "0.14.8", items = {
        { "Dungeon journal and settings, from the guide",
          "Two buttons along the bottom of the guide window open the dungeon journal and Hearthbound's settings. Click again to close them.",
          settings = "guide" },
    } },
    { version = "0.14.7", items = {
        { "Your debuffs are back on nameplates",
          "Serpent Sting, Hunter's Mark and the rest had stopped showing on enemies' nameplates since 0.14.5. They're back, with their timers and stacks - in a row above the enemy's level and name now, so they no longer cover them.",
          settings = "plates" },
    } },
    { version = "0.14.6", items = {
        { "Boss pictures, for real this time",
          "The dungeon run window and the dungeon timer were keeping their notes in the same place and tripping each other up - so the run window could miss you going in, keep an old run, and show no pictures. They're apart now, and a run from before picks up its bosses' pictures (with what you'd killed still crossed off).",
          settings = "dungeons" },
    } },
    { version = "0.14.5", items = {
        { "A face for every boss",
          "The dungeon run window shows a picture of each boss's face from the moment you go in - every classic dungeon's bosses, met or not. Scarlet Monastery, Blackrock Spire, Dire Maul and Stratholme show the wing you're in, and their bosses are crossed off properly now. (Forever's new dungeons: a boss's face once you've seen it.)",
          settings = "dungeons" },
        { "End the run, tell the party",
          "End run & post to party, at the bottom of the run window: the clock, XP and gold stop where they are, and the run's stats go to your group's chat. Going in again is a fresh run.",
          settings = "dungeons" },
        { "Nameplates your size",
          "Set the nameplates' width, height, name and health text size and font in Settings - they come as they were. Your debuffs (Serpent Sting, Hunter's Mark...) now sit right of the bar, clear of the level and name.",
          settings = "plates" },
    } },
    { version = "0.14.4", items = {
        { "Faces on the dungeon run portraits",
          "Boss portraits show the boss's face instead of a skull: the game's own model when it has one, otherwise the boss itself once you've seen it - remembered for next time, on every character. /hb run faces says where each one comes from.",
          settings = "dungeons" },
        { "Rare bosses marked",
          "Bosses that are rare spawns sit in a row of their own, \"not always there\", with the rares you meet. They don't count against you in the run's summary until you kill one." },
    } },
    { version = "0.14.3", items = {
        { "Quieter when you move on",
          "The pop-up and chat list of quests you walk away from is now off. Want it back? Turn on Warn me about quests I leave behind.",
          settings = "quests" },
    } },
    { version = "0.14.2", items = {
        { "Class colours in PvP",
          "Enemy players' nameplates show their class colour - in a fight too, as threat colours are only for mobs. Class colours for enemy players switches it off.",
          settings = "plates" },
        { "Your nameplates, your choice",
          "Leave nameplates to the game or another addon: Hearthbound stops touching nameplates altogether, and the game's own settings come back. If you use a nameplate addon like Plater, Hearthbound steps aside by itself.",
          settings = "plates" },
    } },
    { version = "0.14.1", items = {
        { "Settings grouped by feature",
          "Settings now go by what they're for: the levelling panel and its sections, the guide and questing, nameplates and dungeons, cards and pop-ups. The dungeon run window has its switch on the new Dungeons page. Everything you'd set stays as it was.",
          settings = "dungeons" },
    } },
    { version = "0.14.0", items = {
        { "A window for each dungeon run",
          "Go into a dungeon and a small window shows how long the run has taken, the XP from your kills and the gold you've made, with the dungeon's bosses as portraits, crossed off as they die - and a row for any rares you meet. Click a portrait to target that boss and mark it with a skull. Leaving prints the run's summary; a reset starts a fresh run. /hb run brings it back after closing it.",
          settings = "dungeons" },
    } },
    { version = "0.13.4", items = {
        { "Your unit frames left alone",
          "The optional health % on your own player, target and focus frames is gone: the health number and % belong on the nameplates, and that's where they stay." },
    } },
    { version = "0.13.3", items = {
        { "Nameplates that stack",
          "When more than one enemy is pulled, Hearthbound's nameplates now sit one above another, a small gap apart, all the same size - click any one to target that enemy. On by default; Space between stacked nameplates sets the gap.",
          settings = "plates" },
        { "Bigger, clearer nameplates",
          "The nameplate bar is longer and taller, shows the enemy's health as a number on the left and a % on the right, and the raid marker sits left of the bar - the game's own marker, so it's always right and stays put." },
    } },
    { version = "0.13.2", items = {
        { "A mini levelling panel",
          "The panel now comes in three sizes: full, compact, and mini - one slim row with your level, the XP bar and how far through it you are (hover the bar for the numbers). Switch with the button in the panel's corner, the Mini panel setting or /hb panel; /hb panel hide turns it off.",
          settings = "panel" },
        { "Cards are collected quietly",
          "Defeating a new enemy still adds its card to your collection (/hb cards), but without the pop-up, chat line or sound. Want any of them back? Switch them on in the card settings." },
    } },
    { version = "0.13.1", items = {
        { "Find the quest you're missing",
          "A guide step you can't take yet because it needs another quest first: click it, and the quest you're missing is marked on your map and minimap, with the arrow pointing there (its giver, where to do it, or its hand-in). The guide card shows it on a Missing first line, and right-clicking the step lists the whole chain to choose from." },
    } },
    { version = "0.13.0", items = {
        { "Dungeon pick-ups",
          "A guide of its own for collecting a dungeon's quests, in a window beside your levelling guide: everything each quest needs done first, in order, nearest stop first, then the entrance. The arrow follows it while it's open, and your place in the levelling guide never moves. Open it from a dungeon's page (Open the pick-up guide), the guide's ... menu, or /hb pickup." },
        { "Mount Hyjal, and a refreshed route",
          "Forever's new endgame zone is on the route at 56-58, between the Eastern Plaguelands and Silithus. About fifty more quests across the levels, Timbermaw steps that wait for the standing they need, and cooking quests for cooks. Your place, skips and bookmarks carry over." },
    } },
    { version = "0.12.0", items = {
        { "A new look",
          "Every Hearthbound window has a fresh, sleeker style: smoked-glass panels with a soft shadow, a glowing accent line along the top, a clean modern font, shaded bars, and buttons that light up in your theme's colour as you point at them. Prefer the game's own font? Turn off Modern font under Colours.",
          settings = "layout" },
    } },
    { version = "0.11.0", items = {
        { "Rares in your quest targets",
          "A rare or rare elite enemy near you - one the game puts on your minimap, or whose nameplate, target or mouseover says it's rare - now goes to the top of the quest targets window, with the skull marker. Click it to target and mark it. Rares on your side and faction leaders are left out.",
          settings = "quests" },
        { "Where a dungeon quest's chain starts",
          "In the dungeon journal, a quest that needs others first now lists the whole chain before it: each quest in order, who gives it and where, the ones you've done ticked and the one to do next marked, with any optional lead-in first. Pick up first sends you to the start of the chain for a quest you can't take yet, and quests whose giver isn't known are listed too." },
        { "Route fixes",
          "A round of small fixes to the levelling route: hand-ins wait until the work is done and send you to the right spot, and a few quests are done on fewer trips." },
    } },
    { version = "0.10.2", items = {
        { "The guide only moves when you say",
          "Changing zones no longer moves the guide: it stays on your place. It still remembers where you were in each zone, so Choose a zone, Back to the previous zone and the prompt when you arrive somewhere new pick up there - nothing moves unless you press Switch. Want the old way? Turn Follow the zone I'm in back on.",
          settings = "guide" },
    } },
    { version = "0.10.1", items = {
        { "The guide stays put as you travel",
          "Walking or flying through a zone the route had an earlier part in no longer sends the guide back there. Following your zone by itself only moves the guide on along the route, or back to a zone you left in the last 20 minutes, and never to a part more than 2 levels above you. Choose a zone or Back to the previous zone still take you anywhere you like.",
          settings = "guide" },
    } },
    { version = "0.10.0", items = {
        { "The Riverglades and Shen'dralas",
          "Forever's two new zones are now part of the levelling route: the Riverglades from Rog'mar at about 41-44, and Shen'dralas at about 46-47. The guide takes you in by flight or boat, whichever you can use." },
        { "A better route to 60",
          "Every zone was looked at again: about 75 more quests on the way, a quarter less grinding, fewer walks back over ground you've just left, and a reworked 50-60. Your place, skips and bookmarks carry over." },
        { "Steps that know your flight paths",
          "Where the route can fly or walk, it picks by the flight paths you have (from the flight maps you've opened and the ones it took you to)." },
    } },
    { version = "0.9.9", items = {
        { "Refreshed levelling route",
          "Tonga's seed test and the oases in the Barrens no longer cross back and forth, Seer Graytongue comes during the Mulgore cougar hunt, Ashenvale Outrunners waits for your second Ashenvale visit, and the Dalaran traitors' chain (Prison Break In, Key to the City) is now on the route. Your place, skips and bookmarks carry over." },
        { "Camping 101 for your professions",
          "In the starting zones, the guide now offers each profession's Camping 101 quest, only if you have that profession and don't know its camp recipe yet." },
        { "Skyborne Druids",
          "The route now takes Skyborne Druids through the druid class quests the other druids get: Aquatic Form and Cure Poison." },
        { "Quests handed in on the spot",
          "Cloth donations, Scourgestones, Timbermaw feathers and other quests the game hands in straight from the giver's window now show as hand-in steps, instead of being passed by." },
    } },
    { version = "0.9.8", items = {
        { "Quests for every new dungeon",
          "The dungeon journal now lists the quests for The Drowned City, Krol'dok Stronghold, Alcaz Island Prison and Blackmaw Hold, and the missing ones for Excavation Site and Dalaran: who gives each one, where, and the rewards. A few givers aren't known yet and say so." },
        { "All of Ruins of Lordaeron in the guide",
          "The guide now runs Ruins of Lordaeron at 21, when the route is back by the Undercity, with The New Plague and (for the Undead) The Wrath of Rath'mael: the route picks up the quests they need first on the way, A Recipe For Death in Silverpine and Rear Guard Patrol in Tirisfal. The dungeon journal also says where a quest's \"do first\" chain starts." },
        { "Wailing Caverns with Leaders of the Fang",
          "The guide now waits for the Crossroads hand-in that opens Hamuul Runetotem's chain, so the Wailing Caverns run takes in Nara Wildmane and Leaders of the Fang too." },
    } },
    { version = "0.9.7", items = {
        { "Achievements in party and guild chat",
          "Each achievement you unlock can go to party chat while you're grouped, and to guild chat. Turn either one on or off in Pop-ups & extras.",
          settings = "extras" },
        { "Mischief achievements",
          "A new category for \"helping\" your party and guildmates: Blessing of Protection on someone who wanted to fight, Innervate on a warrior, Levitate on a party member, fearing the pull in a dungeon, a quick Vanish, rude emotes and duels won against your own guild. The post names who it was done to." },
    } },
    { version = "0.9.6", items = {
        { "Party guide sync",
          "Party members who have Hearthbound now see which guide step each other is on. The party leader gets a Sync button on the guide to bring everyone to the leader's step. Members are asked before their guide moves, or can choose to follow the leader without asking.",
          settings = "guide" },
        { "A new Horde route from 12 to 60",
          "Every starting zone now leads on to Silverpine Forest, then The Barrens. From 30 to 40 the route runs through Hillsbrad, Thousand Needles, Stranglethorn, Dustwallow, Arathi and the Badlands. There are more quests and less grinding, and your place in the guide carries over." },
        { "Dungeons in the guide",
          "The guide picks up dungeon quests on the way, sends you in at the right level and hands the quests in afterwards. Leave out a dungeon by right-clicking its step, or all of them with Skip dungeons.",
          settings = "dungeons" },
        { "Steadier zone changes",
          "Walking into a zone no longer moves the guide to a part of it well above your level." },
        { "Quieter card drops",
          "The \"New card\" line in chat can now be turned off.",
          settings = "cards" },
        { "This window",
          "After each update it shows once, with what's new. /hb new opens it again.",
          settings = "extras" },
    } },
}

local WIDTH = 440
local MAX_VERSIONS = 2 -- updating past several versions at once: the latest two
local frame

-- "0.9.6" -> is a newer than b? (anything that isn't a version counts as 0)
local function Parts(v)
    local out = {}
    for n in tostring(v or ""):gmatch("%d+") do out[#out + 1] = tonumber(n) end
    return out
end
local function Newer(a, b)
    local x, y = Parts(a), Parts(b)
    for k = 1, math.max(#x, #y) do
        local p, q = x[k] or 0, y[k] or 0
        if p ~= q then return p > q end
    end
    return false
end
ns.VersionNewer = Newer

local function IsVersion(v) return type(v) == "string" and v:match("^%d+%.%d+") ~= nil end

-- the entries to show: newer than seen, up to the running version (newest first)
function ns.WhatsNewEntries(seen, current)
    local out = {}
    for _, e in ipairs(ns.WHATS_NEW) do
        if (not seen or Newer(e.version, seen)) and not Newer(e.version, current) then
            out[#out + 1] = e
        end
    end
    table.sort(out, function(a, b) return Newer(a.version, b.version) end)
    while #out > MAX_VERSIONS do table.remove(out) end
    return out
end

local function Build()
    frame = CreateFrame("Frame", "HearthboundWhatsNew", UIParent, ns.BACKDROP)
    frame:SetWidth(WIDTH)
    frame:SetPoint("CENTER", 0, 60)
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    ns.Window(frame, { ns.color.bg[1], ns.color.bg[2], ns.color.bg[3], 0.97 })
    frame.title = ns.Text(frame, 15, ns.color.gold, nil, nil, true)
    frame.title:SetPoint("TOPLEFT", 14, -14)
    frame.lines = {}
    frame.ok = ns.CreateButton(frame, "Got it", 100, 24, function() frame:Hide() end)
    frame.ok:SetPoint("BOTTOMRIGHT", -12, 12)
    frame.hint = ns.Text(frame, 10, ns.color.dim)
    frame.hint:SetPoint("BOTTOMLEFT", 14, 19)
    frame.hint:SetText("/hb new shows this again")
    table.insert(UISpecialFrames, "HearthboundWhatsNew") -- Escape closes it
    frame:Hide()
end

-- one line of the window: a heading, or an item's title (with its Settings
-- link) and text
local function Line(k)
    local l = frame.lines[k]
    if l then return l end
    l = {}
    l.title = ns.Text(frame, 12, ns.color.gold)
    l.title:SetJustifyH("LEFT")
    l.text = ns.Text(frame, 11, ns.color.text)
    l.text:SetWidth(WIDTH - 40)
    l.text:SetJustifyH("LEFT")
    l.link = CreateFrame("Button", nil, frame)
    l.link.text = ns.Text(l.link, 10, { 0.4, 0.8, 1, 1 })
    l.link.text:SetPoint("LEFT")
    l.link.text:SetText("Settings >")
    l.link:SetSize(l.link.text:GetStringWidth() + 4, 14)
    l.link:SetScript("OnClick", function(self)
        if self.key and ns.ShellOpen then ns.ShellOpen("settings", self.key) end
    end)
    frame.lines[k] = l
    return l
end

local function Show(entries)
    if not frame then Build() end
    frame.title:SetText(format("What's new in Hearthbound %s", entries[1].version))
    local y, k = 44, 0
    for n, e in ipairs(entries) do
        if n > 1 then
            k = k + 1
            local l = Line(k)
            l.title:ClearAllPoints()
            l.title:SetPoint("TOPLEFT", 14, -y)
            l.title:SetText("|cff999999Also in " .. e.version .. "|r")
            l.title:Show()
            l.text:Hide()
            l.link:Hide()
            y = y + 20
        end
        for _, item in ipairs(e.items) do
            k = k + 1
            local l = Line(k)
            l.title:ClearAllPoints()
            l.title:SetPoint("TOPLEFT", 14, -y)
            l.title:SetText("- " .. item[1])
            l.title:Show()
            l.link.key = item.settings
            l.link:ClearAllPoints()
            l.link:SetPoint("LEFT", l.title, "RIGHT", 8, 0)
            l.link:SetShown(item.settings ~= nil)
            l.text:ClearAllPoints()
            l.text:SetPoint("TOPLEFT", l.title, "BOTTOMLEFT", 9, -3)
            l.text:SetText(item[2] or "")
            l.text:Show()
            y = y + l.title:GetStringHeight() + 3 + l.text:GetStringHeight() + 10
        end
    end
    for n = k + 1, #frame.lines do
        local l = frame.lines[n]
        l.title:Hide()
        l.text:Hide()
        l.link:Hide()
    end
    frame:SetHeight(y + 44)
    frame:Show()
end

-- always: /hb new - this version's notes, even if they've been seen
function ns.ShowWhatsNew(always)
    local current = ns.version
    local entries
    if always then
        entries = ns.WhatsNewEntries(nil, IsVersion(current) and current or "999")
        while #entries > 1 do table.remove(entries) end
        if #entries == 0 then return ns.Print("Nothing new to show for this version.") end
    else
        if not (ns.db.whatsNew and IsVersion(current)) then return end
        entries = ns.WhatsNewEntries(ns.db.whatsNewSeen, current)
        ns.db.whatsNewSeen = current
        if #entries == 0 then return end
    end
    Show(entries)
end

-- after the other login windows, out of combat and away from the first-time setup
local function WhenFree(tries)
    if (InCombatLockdown and InCombatLockdown()) or (HearthboundSetupFrame and HearthboundSetupFrame:IsShown()) then
        if tries > 0 then C_Timer.After(10, function() WhenFree(tries - 1) end) end
        return
    end
    ns.ShowWhatsNew()
end

table.insert(ns.inits, function()
    -- a new player has nothing to catch up on: start counting from this version
    if ns.db.whatsNewSeen == nil and ns.freshInstall and IsVersion(ns.version) then
        ns.db.whatsNewSeen = ns.version
    end
    ns.On("PLAYER_ENTERING_WORLD", function(_, isInitialLogin, isReload)
        if not (isInitialLogin or isReload) then return end
        C_Timer.After(7, function() WhenFree(30) end)
    end)
end)
