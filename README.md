# Hearthbound

A levelling companion addon for WoW Forever (Interface 16001). Hearthbound
brings a step-by-step 1-60 guide for the Horde and the Alliance, an XP panel and a set of quality-of-life
tools into one window, and keeps a record of each character's journey to 60.

## Screenshots

| Levelling panel | Guide step |
| --- | --- |
| ![Levelling panel](screenshots/levelling-panel.png) | ![Guide step](screenshots/guide-step.png) |

| Guide arrow and next step | Quest targets |
| --- | --- |
| ![Guide arrow](screenshots/guide-arrow.png) | ![Quest targets](screenshots/quest-targets.png) |

| Milestone pop-up | Quest item tooltip |
| --- | --- |
| ![Milestone pop-up](screenshots/level-milestone.png) | ![Quest item tooltip](screenshots/quest-item-tooltip.png) |

## Features

**Levelling guide**
- Walks your faction's 1-60 route one step at a time: the Horde's or the Alliance's,
  picked for each character by itself. Steps tick off as you accept, finish and hand
  in quests, reach a spot, fly, set your hearth, train or enter a dungeon
- Movable arrow with distance to the next step, numbered map pins, and a quest
  item button for steps that need an item used
- A guide window you can widen or narrow by its corner; closed, it leaves a small
  Show guide button in its place, and the arrow can stay to keep pointing the way
- Says when your hearthstone would get you to the next step sooner, and by how
  many minutes
- Skips a side trip when you don't hold the quest it's for
- Detours, "on the way" quests near your route, quest log tidy-up, and a guide
  that learns from your play
- Guide panel with every zone and section of the route
- Dungeon journal and Settings buttons along the bottom of the guide window
- Quests that are new in WoW Forever are marked NEW, and each zone shows how many it has
- A guide for every dungeon: pick up its quests (and the quests they need first),
  go in, do them, hand them in. The route switches to it when it reaches the
  dungeon, and comes back to the step you left once the quests are handed in.
  Leave out any dungeon (right-click its step, or on its page), or all of them in Settings
- A guide for each attunement and key (Shadowforge Key, Scepter of Celebras, Skeleton
  Key, Seal of Ascension, Molten Core, Onyxia's Lair, Blackwing Lair), opened from the
  guide's ... menu; << Route goes back to where you were
- Party sync: party members who have Hearthbound see each other's step, and the
  party leader can bring everyone to the leader's step (`/hb guide sync`).
  Members are asked first, or can choose to follow the leader without asking

**Built around your character**
- Recognises your class and spec: the talent tree with the most points, or the
  one you choose with `/hb spec`, for all nine classes
- Quest rewards scored for your spec and level, leaving out armour and weapons you can't use
- Reminds you of your class's quest chains as they open, like druid forms, hunter
  pets, warlock demons, shaman totems, rogue poisons and mage teleports
- Warns about what your class runs on: drink, arrows and bullets, soul shards,
  reagents and a hungry pet
- Class achievements for every class

**Levelling panel**
- XP bar, XP/hour and time-to-level, plus a restyled game XP bar
- Off until you turn it on: the first-time setup asks, and there's a switch in
  Settings and `/hb panel show`
- Three sizes, switched from the button in its corner or `/hb panel`: full, compact
  (the most useful line of each section) or mini (one slim row: level, XP bar and %)
- Road to 60: forecasts play time needed for each milestone level
- Objectives nearby, quests ready to hand in, best XP quests, grind spots and
  "where next" zone suggestions
- Trainer reminders, talent points, weapon skills and class quests
- When grinding to your next level would take over an hour, the dungeon at your
  level whose quests give the most XP
- Gold tracker, repair warning, food supplies and session goals (`/hb goal 30`)

**Quests**
- Auto accept / auto hand-in (toggleable per type) and a quest reward picker
- Quest markers on the world map (and the minimap, if you like: the game marks quest
  givers there itself): ! where you can pick a quest up, ? where one's ready to hand
  in; hover for each quest's name and level
- Mob tooltips showing quest progress, a quest targets window, and "(Completed)"
  tags on chat quest links
- Its own quest database: quest givers, hand-ins, chains and dungeon quests work
  without any other quest addon
- Quest item keep/sell tooltips and a vendor helper that sells greys
- An optional "don't leave yet" alert when you walk away from quests you could finish (off by default)
- Completed quest history and a Secrets view of hidden quests, toys, pets and
  collections
- A Completed section at the end of the game's quest log: the quests in your log
  ready to hand in, with who takes them, by continent

**Dungeons**
- Dungeon journal with every quest for your character: who gives it, where (with
  a map marker), and which start inside. Plus bosses, per-boss loot and a banner
  picture for each dungeon
- For a quest that needs others first, the whole chain before it: each quest in
  order with its giver and zone, the ones you've done ticked and where to start
- A run window in each dungeon: the time, the XP from your kills and the gold you've made,
  and the bosses as portraits, crossed off as they die; rare-spawn bosses and rares you
  meet sit in a row of their own, as they aren't always there. End the run to stop the
  clock and post its stats to your party (`/hb run`)
- Dungeon pick-ups: a guide of its own, beside the levelling guide, that collects a
  dungeon's quests and everything they need first, nearest stop first, then takes
  you to the entrance - without moving your place in the route (`/hb pickup`)

**Journey and stats**
- Journey tab: road to 60, milestones reached, deaths and level history
- Stats tab: session summary, XP sources, best mobs, kills by creature type
- Achievements, milestone pop-ups and level-up screenshots
- Achievements can be posted to party and guild chat (each switch on its own), and
  Mischief achievements reward "helping" your party and guild: Blessing of Protection on
  someone who wanted to fight, Innervate on a warrior, rude emotes, duels won at home...
- Enemy card collection: each different enemy you kill quietly adds its card (a pop-up,
  chat line and sound for each new one can be switched on in Settings)
- Alts tab with an account-wide snapshot of every character and total gold

**Interface**
- Sleek smoked-glass windows with soft shadows, an accent line in your theme's
  colour and a clean modern font (or the game's own, in Settings)
- One shell window with a tab rail, menu column and content panel
- In English, French or Russian: the game's language by default, or your choice in Settings
  (the settings, setup and the guide's steps are translated; a reload switches it)
- Optional Hearthbound-styled nameplates with threat colours, raid markers beside them,
  and stacking (on by default) so a pull's plates sit one above another a small gap apart,
  each one easy to click and target
- Each nameplate's health on its bar: the number on the left, the % on the right
- A cast bar under each nameplate: the spell's icon and name, gold when you can interrupt
  it and grey when you can't
- Nameplate width, height, text sizes and font of your choosing in Settings
- Enemy players in their class colour in PvP; or leave nameplates to the game or another
  nameplate addon (Hearthbound steps aside by itself when one like Plater is loaded)
- Rares near you at the top of the quest targets window, ready to target and mark
- Minimap button, welcome-back summary on login, first-time setup wizard
- A "What's new" window once after each update, with links to new settings (`/hb new`)
- Settings profiles (export / import as text) and a debug report

## Installation

1. Open the [latest release](https://github.com/Hearthbound-WoW/hearthbound/releases/latest)
   and download `Hearthbound-<version>.zip` (not "Source code").
2. Unzip it into:

   ```
   World of Warcraft\_forever_\Interface\AddOns\
   ```

   You should end up with `AddOns\Hearthbound\Hearthbound.toc`.
3. Restart the game, or `/reload` if you're updating.

## Commands

| Command | Does |
| --- | --- |
| `/hb` | Open settings |
| `/hb help` | List all commands |
| `/hb setup` | Run first-time setup again |
| `/hb spec` / `spec <name>` / `spec auto` | Show your spec, choose one, or go by your talents |
| `/hb guide ...` | Levelling guide commands |
| `/hb quests` / `stats` / `journey` / `alts` / `dungeons` / `achievements` | Open that tab |
| `/hb cards` | Enemy card collection |
| `/hb targets` | Quest targets window |
| `/hb pickup [dungeon]` | Dungeon pick-up guide |
| `/hb run [new / faces]` | The dungeon run window: show it again, start the run over, or say where each portrait's face comes from |
| `/hb panel [full / compact / mini / hide / show]` | Show or hide the levelling panel, or change its size |
| `/hb goal <level>` | Set a session goal |
| `/hb left` / `left <n>` / `left clear` | Quests you walked away from |
| `/hb accept` | Toggle auto accept |
| `/hb summary` / `last` | This session's / last session's summary |
| `/hb lock` / `unlock` / `reset` | Lock, unlock or reset frame positions |
| `/hb xpreset` | Reset the XP session |
| `/hb export` / `import` | Settings profiles as text |
| `/hb plates test` | Cycle threat colours on your target's nameplate |
| `/hb debug` / `mem` | Debug report / memory usage |

Key bindings for the guide (Next, Back, Current, Find, Arrow, Toggle) are under
Key Bindings > AddOns > Hearthbound.

## Saved data backup

The WoW Forever beta client saves addon data on exit but doesn't always read it
back. To work around this:

1. Close the game.
2. Double-click `Backup Hearthbound.bat`.

The script copies the saved variables into a timestamped `Backups` folder
(keeping the latest 15) and writes them into `Seed.lua`, which the addon loads
on the next login. It also picks up any dungeon pictures dropped into
`Images\Incoming` (see the readme there for file names).

## Repository layout

| Path | Contents |
| --- | --- |
| `*.lua`, `Hearthbound.toc`, `Bindings.xml` | The addon |
| `GuideData.lua`, `GuideDataAlliance.lua` | The Horde's and the Alliance's levelling routes |
| `GuideSideData.lua`, `GuideSideDataAlliance.lua` | The dungeon and attunement guides |
| `Locales/` | The translations: Hearthbound's own words, and the routes' (`*_Route.lua`) |
| `QuestDBData.lua` | The quest database (quests, NPCs, objects, items and where they are) |
| `Images/`, `Media/` | Dungeon pictures, card art and textures |
| `screenshots/` | README screenshots |
| `ClassData.lua` | Each class's specs, stat weights, quest chains and talent plans |
| `Tests/` | Offline test harness (Lua mocks + Python test and route tools) |
| `Tests/build_release.py` | Builds the zip attached to a release |
| `RouteBackups/` | Earlier snapshots of files from past reworks |

## Licence

GPL-3.0: see [LICENSE](LICENSE). The dungeon pictures in `Images/` are third-party
images and aren't covered by this licence. The Barlow font in `Media/Fonts/` is
under the SIL Open Font License: see [Barlow-OFL.txt](Media/Fonts/Barlow-OFL.txt).

## Version

0.20.0
