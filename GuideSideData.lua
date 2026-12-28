-- Side guides for the Horde: each dungeon's quests (pick them up, with the quests they
-- need first; go in; do them; hand them in) and each attunement or key, step by step.
-- Quest, NPC, object, item and spawn data from forever-db (github.com/fitzforge/polestar,
-- forever-db/), GPL-3.0. Built by Tests/side_guides_import.py - don't edit by hand.
-- Steps are in the levelling route's format (GuideData.lua); mapID/x/y are where to go.
-- Only your own faction's are built (the other one's file stops here).
local _, ns = ...
if ns.SkipRoute and ns.SkipRoute("horde") then return end
ns.SideGuides = {
  ["dungeon:rfc"] = { kind="dungeon", dungeon="rfc", name="Ragefire Chasm", min=13, max=18, level=15, questIds={5722, 5724, 5725, 5726, 5761},
    steps = {
      {t="A", q=5761, name="Slaying the Beast", level=16, mapID=1454, x=49.5, y=50.6, zoneName="Orgrimmar", target={kind="npc", id=3216, name="Neeru Fireblade"}, section="Pick up the quests"}, -- 1
      {t="A", q=5726, name="Hidden Enemies", level=12, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Pick up the quests"}, -- 2
      {t="A", q=5725, name="The Power to Destroy...", level=16, mapID=1458, x=56.3, y=92.2, zoneName="Undercity", target={kind="npc", id=2425, name="Varimathras"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Ragefire Chasm", text="go in: 5 quests", mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", section="In Ragefire Chasm"}, -- 4
      {t="T", q=5722, name="Searching for the Lost Satchel", level=16, mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", target={kind="npc", id=11834, name="Maur Grimtotem"}, note="Inside Ragefire Chasm - to Maur Grimtotem", section="In Ragefire Chasm"}, -- 5
      {t="A", q=5724, name="Returning the Lost Satchel", level=16, mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", target={kind="npc", id=11834, name="Maur Grimtotem"}, note="Inside Ragefire Chasm - from Maur Grimtotem", section="In Ragefire Chasm"}, -- 6
      {t="C", q=5725, name="The Power to Destroy...", level=16, mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", note="In Ragefire Chasm: Get Spells of Shadow, Get Incantations from the Nether", section="In Ragefire Chasm"}, -- 7
      {t="C", q=5726, name="Hidden Enemies", level=12, mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", note="In Ragefire Chasm: Get Lieutenant's Insignia", section="In Ragefire Chasm"}, -- 8
      {t="C", q=5761, name="Slaying the Beast", level=16, mapID=1454, x=52.6, y=49, zoneName="Orgrimmar", note="In Ragefire Chasm: Get Taragaman the Hungerer's Heart", section="In Ragefire Chasm"}, -- 9
      {t="T", q=5761, name="Slaying the Beast", level=16, mapID=1454, x=49.5, y=50.6, zoneName="Orgrimmar", target={kind="npc", id=3216, name="Neeru Fireblade"}, section="Hand them in"}, -- 10
      {t="T", q=5726, name="Hidden Enemies", level=12, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Hand them in"}, -- 11
      {t="T", q=5724, name="Returning the Lost Satchel", level=16, mapID=1456, x=70.1, y=29.5, zoneName="Thunder Bluff", target={kind="npc", id=11833, name="Rahauro"}, section="Hand them in"}, -- 12
      {t="T", q=5725, name="The Power to Destroy...", level=16, mapID=1458, x=56.3, y=92.2, zoneName="Undercity", target={kind="npc", id=2425, name="Varimathras"}, section="Hand them in"}, -- 13
    },
  },
  ["dungeon:lordaeron"] = { kind="dungeon", dungeon="lordaeron", name="Ruins of Lordaeron", min=15, max=20, level=21, questIds={92401, 92421, 92422, 95204, 95216, 97288},
    steps = {
      {t="A", q=92421, name="Light's Justice", level=22, foreverOnly=true, mapID=1458, x=58.1, y=89.5, zoneName="Undercity", target={kind="npc", id=266484, name="Morbin Lightbane"}, section="Pick up the quests"}, -- 1
      {t="A", q=356, name="Rear Guard Patrol", level=11, mapID=1420, x=65.5, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=1495, name="Deathguard Linnea"}, section="Pick up the quests"}, -- 2
      {t="C", q=356, name="Rear Guard Patrol", level=11, mapID=1420, x=74.2, y=62.8, zoneName="Tirisfal Glades", note="Kill 8 Bleeding Horror, Kill 8 Wandering Spirit", section="Pick up the quests"}, -- 3
      {t="T", q=356, name="Rear Guard Patrol", level=11, mapID=1420, x=65.5, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=1495, name="Deathguard Linnea"}, section="Pick up the quests"}, -- 4
      {t="A", q=99156, name="Rear Guard Patrol", level=13, foreverOnly=true, mapID=1420, x=65.5, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=1495, name="Deathguard Linnea"}, section="Pick up the quests"}, -- 5
      {t="C", q=99156, name="Rear Guard Patrol", level=13, foreverOnly=true, mapID=1422, x=22.5, y=32.6, zoneName="Western Plaguelands", note="Get Riptear's Heart", section="Pick up the quests"}, -- 6
      {t="T", q=99156, name="Rear Guard Patrol", level=13, foreverOnly=true, mapID=1420, x=65.5, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=1495, name="Deathguard Linnea"}, section="Pick up the quests"}, -- 7
      {t="A", q=92422, name="The Wrath of Rath'mael", level=22, foreverOnly=true, mapID=1420, x=65.2, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=251001, name="Deathguard Kristof"}, section="Pick up the quests"}, -- 8
      {t="A", q=92401, name="A Frightened Request", level=22, foreverOnly=true, mapID=1421, x=44.5, y=43, zoneName="Silverpine Forest", target={kind="npc", id=250686, name="Tabitha Heartweaver"}, section="Pick up the quests"}, -- 9
      {t="A", q=447, name="A Recipe For Death", level=12, mapID=1421, x=42.8, y=40.9, zoneName="Silverpine Forest", target={kind="npc", id=1937, name="Apothecary Renferrel"}, section="Pick up the quests"}, -- 10
      {t="C", q=447, name="A Recipe For Death", level=12, mapID=1421, x=44.2, y=48.1, zoneName="Silverpine Forest", note="Collect 6 Grizzled Bear Heart, Collect 6 Skittering Blood", section="Pick up the quests"}, -- 11
      {t="T", q=447, name="A Recipe For Death", level=12, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 12
      {t="A", q=450, name="A Recipe For Death", level=15, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 13
      {t="C", q=450, name="A Recipe For Death", level=15, mapID=1421, x=43, y=73.2, zoneName="Silverpine Forest", note="Get Berard's Journal", section="Pick up the quests"}, -- 14
      {t="T", q=450, name="A Recipe For Death", level=15, mapID=1421, x=42.8, y=40.9, zoneName="Silverpine Forest", target={kind="npc", id=1937, name="Apothecary Renferrel"}, section="Pick up the quests"}, -- 15
      {t="A", q=451, name="A Recipe For Death", level=18, mapID=1421, x=42.8, y=40.9, zoneName="Silverpine Forest", target={kind="npc", id=1937, name="Apothecary Renferrel"}, section="Pick up the quests"}, -- 16
      {t="C", q=451, name="A Recipe For Death", level=18, mapID=1421, x=68.6, y=37.4, zoneName="Silverpine Forest", note="Collect 6 Lake Skulker Moss, Collect 6 Lake Creeper Moss, Get Hardened Tumor", section="Pick up the quests"}, -- 17
      {t="T", q=451, name="A Recipe For Death", level=18, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 18
      {t="A", q=95216, name="The New Plague", level=22, foreverOnly=true, mapID=1458, x=46.3, y=71.9, zoneName="Undercity", target={kind="npc", id=11835, name="Theodore Griffs"}, section="Pick up the quests"}, -- 19
      {t="D", dungeonName="Ruins of Lordaeron", text="go in: 6 quests", mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="Player-reported position", section="In Ruins of Lordaeron"}, -- 20
      {t="C", q=92421, name="Light's Justice", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="In Ruins of Lordaeron: Collect 25 Intact Limbs", section="In Ruins of Lordaeron"}, -- 21
      {t="C", q=92422, name="The Wrath of Rath'mael", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="In Ruins of Lordaeron: Kill Rath'mael", section="In Ruins of Lordaeron"}, -- 22
      {t="A", q=95204, name="Crest of Lordaeron", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="item", id=275521, name="Crest of Lordaeron"}, note="Starts from Crest of Lordaeron", section="In Ruins of Lordaeron"}, -- 23
      {t="C", q=95216, name="The New Plague", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="In Ruins of Lordaeron: Get Highly Toxic Strain", section="In Ruins of Lordaeron"}, -- 24
      {t="A", q=97288, name="Unending Torment", level=21, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="item", id=280438, name="Abominable Head"}, note="Starts from Abominable Head", section="In Ruins of Lordaeron"}, -- 25
      {t="T", q=92422, name="The Wrath of Rath'mael", level=22, foreverOnly=true, mapID=1420, x=65.2, y=60.2, zoneName="Tirisfal Glades", target={kind="npc", id=251001, name="Deathguard Kristof"}, section="Hand them in"}, -- 26
      {t="T", q=95204, name="Crest of Lordaeron", level=22, foreverOnly=true, mapID=1458, x=73, y=32.9, zoneName="Undercity", target={kind="npc", id=7825, name="Oran Snakewrithe"}, section="Hand them in"}, -- 27
      {t="T", q=97288, name="Unending Torment", level=21, foreverOnly=true, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Hand them in"}, -- 28
      {t="T", q=95216, name="The New Plague", level=22, foreverOnly=true, mapID=1458, x=46.3, y=71.9, zoneName="Undercity", target={kind="npc", id=11835, name="Theodore Griffs"}, section="Hand them in"}, -- 29
      {t="T", q=92421, name="Light's Justice", level=22, foreverOnly=true, mapID=1458, x=58.1, y=89.5, zoneName="Undercity", target={kind="npc", id=266484, name="Morbin Lightbane"}, section="Hand them in"}, -- 30
      {t="T", q=92401, name="A Frightened Request", level=22, foreverOnly=true, mapID=1421, x=44.5, y=43, zoneName="Silverpine Forest", target={kind="npc", id=250686, name="Tabitha Heartweaver"}, section="Hand them in"}, -- 31
    },
  },
  ["dungeon:wc"] = { kind="dungeon", dungeon="wc", name="Wailing Caverns", min=17, max=24, level=18, questIds={914, 959, 962, 1486, 1487, 1491, 6981},
    steps = {
      {t="A", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=63.1, y=37.6, zoneName="The Barrens", target={kind="npc", id=3665, name="Crane Operator Bigglefuzz"}, section="Pick up the quests"}, -- 1
      {t="A", q=865, name="Raptor Horns", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 2
      {t="C", q=865, name="Raptor Horns", level=18, mapID=1413, x=61.2, y=34, zoneName="The Barrens", note="Collect 5 Intact Raptor Horn", section="Pick up the quests"}, -- 3
      {t="T", q=865, name="Raptor Horns", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 4
      {t="A", q=1491, name="Smart Drinks", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 5
      {t="A", q=870, name="The Forgotten Pools", level=13, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 6
      {t="T", q=870, name="The Forgotten Pools", level=13, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 7
      {t="A", q=877, name="The Stagnant Oasis", level=16, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 8
      {t="A", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5767, name="Nalpak"}, section="Pick up the quests"}, -- 9
      {t="A", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5768, name="Ebru"}, section="Pick up the quests"}, -- 10
      {t="C", q=877, name="The Stagnant Oasis", level=16, mapID=1413, x=55.6, y=42.8, zoneName="The Barrens", note="Use Bubbling Fissure", section="Pick up the quests"}, -- 11
      {t="T", q=877, name="The Stagnant Oasis", level=16, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 12
      {t="A", q=880, name="Altered Beings", level=16, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 13
      {t="C", q=880, name="Altered Beings", level=16, mapID=1413, x=48.1, y=39.9, zoneName="The Barrens", note="Collect 8 Altered Snapjaw Shell", section="Pick up the quests"}, -- 14
      {t="T", q=880, name="Altered Beings", level=16, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 15
      {t="A", q=1489, name="Hamuul Runetotem", level=16, mapID=1413, x=52.3, y=31.9, zoneName="The Barrens", target={kind="npc", id=3448, name="Tonga Runetotem"}, section="Pick up the quests"}, -- 16
      {t="T", q=1489, name="Hamuul Runetotem", level=16, mapID=1456, x=78.6, y=28.5, zoneName="Thunder Bluff", target={kind="npc", id=5769, name="Arch Druid Hamuul Runetotem"}, section="Pick up the quests"}, -- 17
      {t="A", q=1490, name="Nara Wildmane", level=16, mapID=1456, x=78.6, y=28.5, zoneName="Thunder Bluff", target={kind="npc", id=5769, name="Arch Druid Hamuul Runetotem"}, section="Pick up the quests"}, -- 18
      {t="T", q=1490, name="Nara Wildmane", level=16, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Pick up the quests"}, -- 19
      {t="A", q=914, name="Leaders of the Fang", level=22, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Pick up the quests"}, -- 20
      {t="A", q=962, name="Serpentbloom", level=18, mapID=1456, x=22.8, y=20.9, zoneName="Thunder Bluff", target={kind="npc", id=3419, name="Apothecary Zamah"}, section="Pick up the quests"}, -- 21
      {t="D", dungeonName="Wailing Caverns", text="go in: 7 quests", mapID=1413, x=46, y=36.4, zoneName="The Barrens", section="In Wailing Caverns"}, -- 22
      {t="C", q=914, name="Leaders of the Fang", level=22, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Get Gem of Cobrahn, Get Gem of Anacondra, Get Gem of Pythas, Get Gem of Serpentis", section="In Wailing Caverns"}, -- 23
      {t="C", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Get 99-Year-Old Port", section="In Wailing Caverns"}, -- 24
      {t="C", q=962, name="Serpentbloom", level=18, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Collect 10 Serpentbloom", section="In Wailing Caverns"}, -- 25
      {t="C", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Collect 20 Deviate Hide", section="In Wailing Caverns"}, -- 26
      {t="C", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Kill 7 Deviate Ravager, Kill 7 Deviate Viper, Kill 7 Deviate Shambler, Kill 7 Deviate Dreadfang", section="In Wailing Caverns"}, -- 27
      {t="C", q=1491, name="Smart Drinks", level=18, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Collect 6 Wailing Essence", section="In Wailing Caverns"}, -- 28
      {t="A", q=6981, name="The Glowing Shard", level=26, mapID=1413, x=46, y=36.4, zoneName="The Barrens", target={kind="item", id=10441, name="Glowing Shard"}, note="Starts from Glowing Shard", section="In Wailing Caverns"}, -- 29
      {t="T", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5768, name="Ebru"}, section="Hand them in"}, -- 30
      {t="T", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5767, name="Nalpak"}, section="Hand them in"}, -- 31
      {t="T", q=6981, name="The Glowing Shard", level=26, mapID=1413, x=48.2, y=32.8, zoneName="The Barrens", target={kind="npc", id=8418, name="Falla Sagewind"}, section="Hand them in"}, -- 32
      {t="T", q=1491, name="Smart Drinks", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Hand them in"}, -- 33
      {t="T", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=63.1, y=37.6, zoneName="The Barrens", target={kind="npc", id=3665, name="Crane Operator Bigglefuzz"}, section="Hand them in"}, -- 34
      {t="T", q=914, name="Leaders of the Fang", level=22, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Hand them in"}, -- 35
      {t="T", q=962, name="Serpentbloom", level=18, mapID=1456, x=22.8, y=20.9, zoneName="Thunder Bluff", target={kind="npc", id=3419, name="Apothecary Zamah"}, section="Hand them in"}, -- 36
    },
  },
  ["dungeon:sfk"] = { kind="dungeon", dungeon="sfk", name="Shadowfang Keep", min=22, max=30, level=25, questIds={1013, 1014, 1098},
    steps = {
      {t="A", q=1013, name="The Book of Ur", level=26, mapID=1458, x=53.8, y=54.4, zoneName="Undercity", target={kind="npc", id=2934, name="Keeper Bel'dugur"}, section="Pick up the quests"}, -- 1
      {t="A", q=1014, name="Arugal Must Die", level=27, mapID=1421, x=44.2, y=39.8, zoneName="Silverpine Forest", target={kind="npc", id=1938, name="Dalar Dawnweaver"}, section="Pick up the quests"}, -- 2
      {t="A", q=1098, name="Deathstalkers in Shadowfang", level=25, mapID=1421, x=43.4, y=40.9, zoneName="Silverpine Forest", target={kind="npc", id=1952, name="High Executor Hadrec"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Shadowfang Keep", text="go in: 3 quests", mapID=1421, x=44.9, y=67.7, zoneName="Silverpine Forest", section="In Shadowfang Keep"}, -- 4
      {t="C", q=1013, name="The Book of Ur", level=26, mapID=1421, x=44.9, y=67.7, zoneName="Silverpine Forest", note="In Shadowfang Keep: Get The Book of Ur", section="In Shadowfang Keep"}, -- 5
      {t="C", q=1014, name="Arugal Must Die", level=27, mapID=1421, x=44.9, y=67.7, zoneName="Silverpine Forest", note="In Shadowfang Keep: Get Head of Arugal", section="In Shadowfang Keep"}, -- 6
      {t="T", q=1098, name="Deathstalkers in Shadowfang", level=25, mapID=1421, x=44.9, y=67.7, zoneName="Silverpine Forest", target={kind="npc", id=4444, name="Deathstalker Vincent"}, note="Inside Shadowfang Keep - to Deathstalker Vincent", section="In Shadowfang Keep"}, -- 7
      {t="T", q=1014, name="Arugal Must Die", level=27, mapID=1421, x=44.2, y=39.8, zoneName="Silverpine Forest", target={kind="npc", id=1938, name="Dalar Dawnweaver"}, section="Hand them in"}, -- 8
      {t="T", q=1013, name="The Book of Ur", level=26, mapID=1458, x=53.8, y=54.4, zoneName="Undercity", target={kind="npc", id=2934, name="Keeper Bel'dugur"}, section="Hand them in"}, -- 9
    },
  },
  ["dungeon:bfd"] = { kind="dungeon", dungeon="bfd", name="Blackfathom Deeps", min=24, max=32, level=26, questIds={6561, 6562, 6563, 6564, 6921, 6922},
    steps = {
      {t="A", q=6562, name="Trouble in the Deeps", level=22, mapID=1442, x=47.4, y=64.3, zoneName="Stonetalon Mountains", target={kind="npc", id=11862, name="Tsunaman"}, section="Pick up the quests"}, -- 1
      {t="A", q=6563, name="The Essence of Aku'Mai", level=22, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Pick up the quests"}, -- 2
      {t="A", q=6921, name="Amongst the Ruins", level=27, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Blackfathom Deeps", text="go in: 6 quests", mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="Zoram Strand", section="In Blackfathom Deeps"}, -- 4
      {t="A", q=6561, name="Blackfathom Villainy", level=27, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", target={kind="npc", id=4787, name="Argent Guard Thaelrid"}, note="Inside Blackfathom Deeps - from Argent Guard Thaelrid", section="In Blackfathom Deeps"}, -- 5
      {t="C", q=6561, name="Blackfathom Villainy", level=27, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Get Head of Kelris", section="In Blackfathom Deeps"}, -- 6
      {t="C", q=6563, name="The Essence of Aku'Mai", level=22, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Collect 20 Sapphire of Aku'Mai", section="In Blackfathom Deeps"}, -- 7
      {t="A", q=6564, name="Allegiance to the Old Gods", level=22, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", target={kind="item", id=16790, name="Damp Note"}, note="Starts from Damp Note", section="In Blackfathom Deeps"}, -- 8
      {t="C", q=6921, name="Amongst the Ruins", level=27, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Get Fathom Core", section="In Blackfathom Deeps"}, -- 9
      {t="A", q=6922, name="Baron Aquanis", level=30, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", target={kind="item", id=16782, name="Strange Water Globe"}, note="Starts from Strange Water Globe", section="In Blackfathom Deeps"}, -- 10
      {t="T", q=6562, name="Trouble in the Deeps", level=22, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Hand them in"}, -- 11
      {t="T", q=6563, name="The Essence of Aku'Mai", level=22, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Hand them in"}, -- 12
      {t="T", q=6564, name="Allegiance to the Old Gods", level=22, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Hand them in"}, -- 13
      {t="T", q=6921, name="Amongst the Ruins", level=27, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Hand them in"}, -- 14
      {t="T", q=6922, name="Baron Aquanis", level=30, mapID=1440, x=11.6, y=34.3, zoneName="Ashenvale", target={kind="npc", id=12736, name="Je'neu Sancrea"}, section="Hand them in"}, -- 15
      {t="T", q=6561, name="Blackfathom Villainy", level=27, mapID=1456, x=71.1, y=34.2, zoneName="Thunder Bluff", target={kind="npc", id=9087, name="Bashana Runetotem"}, section="Hand them in"}, -- 16
    },
  },
  ["dungeon:excavation"] = { kind="dungeon", dungeon="excavation", name="Excavation Site", min=26, max=31, level=28, questIds={95664, 95682, 95697},
    steps = {
      {t="A", q=95663, name="Dragonmaw Rumors", level=31, foreverOnly=true, mapID=1417, x=74.5, y=35.6, zoneName="Arathi Highlands", target={kind="npc", id=2787, name="Zaruk"}, section="Pick up the quests"}, -- 1
      {t="T", q=95663, name="Dragonmaw Rumors", level=31, foreverOnly=true, mapID=1437, x=51.5, y=59.3, zoneName="Wetlands", target={kind="npc", id=13155, name="Deathstalker Agent"}, section="Pick up the quests"}, -- 2
      {t="A", q=95682, name="Open the Maw", level=31, foreverOnly=true, mapID=1437, x=51.5, y=59.3, zoneName="Wetlands", target={kind="npc", id=13155, name="Deathstalker Agent"}, section="Pick up the quests"}, -- 3
      {t="A", q=95697, name="Changing Tastes", level=31, foreverOnly=true, mapID=1454, x=57.2, y=53.3, zoneName="Orgrimmar", target={kind="npc", id=3368, name="Borstan"}, section="Pick up the quests"}, -- 4
      {t="D", dungeonName="Excavation Site", text="go in: 3 quests", note="Top of the hill above Whelgar's Excavation Site\nLater: Earthen Echo (after Elder Knowledge)", section="In Excavation Site"}, -- 5
      {t="C", q=95664, name="Elder Knowledge", level=31, foreverOnly=true, note="In Excavation Site: Get Titan Relic", section="In Excavation Site"}, -- 6
      {t="C", q=95682, name="Open the Maw", level=31, foreverOnly=true, note="In Excavation Site: Kill 2 Dragonmaw Saboteur, Kill 4 Dragonmaw Warder, Get Dragonmaw Dispatch", section="In Excavation Site"}, -- 7
      {t="C", q=95697, name="Changing Tastes", level=31, foreverOnly=true, note="In Excavation Site: Collect 4 Thicket Raptor Meat", section="In Excavation Site"}, -- 8
      {t="T", q=95664, name="Elder Knowledge", level=31, foreverOnly=true, mapID=1456, x=71.1, y=34.2, zoneName="Thunder Bluff", target={kind="npc", id=9087, name="Bashana Runetotem"}, section="Hand them in"}, -- 9
      {t="T", q=95697, name="Changing Tastes", level=31, foreverOnly=true, mapID=1454, x=57.2, y=53.3, zoneName="Orgrimmar", target={kind="npc", id=3368, name="Borstan"}, section="Hand them in"}, -- 10
      {t="T", q=95682, name="Open the Maw", level=31, foreverOnly=true, mapID=1437, x=51.5, y=59.3, zoneName="Wetlands", target={kind="npc", id=13155, name="Deathstalker Agent"}, section="Hand them in"}, -- 11
    },
  },
  ["dungeon:dalaran"] = { kind="dungeon", dungeon="dalaran", name="City of Dalaran", min=28, max=33, level=30, questIds={96984, 96986, 96987, 96988},
    steps = {
      {t="A", q=544, name="Prison Break In", level=33, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 1
      {t="A", q=96986, name="The Grave Knight", level=33, foreverOnly=true, mapID=1424, x=62.6, y=20.6, zoneName="Hillsbrad Foothills", target={kind="npc", id=2278, name="Melisara"}, section="Pick up the quests"}, -- 2
      {t="C", q=544, name="Prison Break In", level=33, mapID=1424, x=26.3, y=23.6, zoneName="Hillsbrad Foothills", note="Get Bloodstone Wedge, Get Bloodstone Marble, Get Bloodstone Shard, Get Bloodstone Oval", section="Pick up the quests"}, -- 3
      {t="T", q=544, name="Prison Break In", level=33, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 4
      {t="A", q=93680, name="Key to the City", level=33, foreverOnly=true, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 5
      {t="C", q=93680, name="Key to the City", level=33, foreverOnly=true, mapID=1421, x=74.4, y=65.5, zoneName="Silverpine Forest", note="Get Grimy Key", section="Pick up the quests"}, -- 6
      {t="T", q=93680, name="Key to the City", level=33, foreverOnly=true, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 7
      {t="A", q=545, name="Dalaran Patrols", level=35, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 8
      {t="C", q=545, name="Dalaran Patrols", level=35, mapID=1416, x=26.8, y=61, zoneName="Alterac Mountains", note="Kill 6 Dalaran Summoner, Kill 8 Elemental Slave", section="Pick up the quests"}, -- 9
      {t="T", q=545, name="Dalaran Patrols", level=35, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 10
      {t="A", q=92434, name="Blood in the Streets", level=34, foreverOnly=true, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Pick up the quests"}, -- 11
      {t="T", q=92434, name="Blood in the Streets", level=34, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Pick up the quests"}, -- 12
      {t="A", q=96984, name="Heart of Disruption", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Pick up the quests"}, -- 13
      {t="A", q=96988, name="Source of Power", level=33, foreverOnly=true, mapID=1458, x=46.6, y=74.1, zoneName="Undercity", target={kind="npc", id=11044, name="Doctor Martin Felben"}, section="Pick up the quests"}, -- 14
      {t="D", dungeonName="City of Dalaran", text="go in: 4 quests", note="Dalaran's sewer gate, on the west side of the city by Lordamere Lake", section="In City of Dalaran"}, -- 15
      {t="C", q=96984, name="Heart of Disruption", level=33, foreverOnly=true, note="In City of Dalaran: Get Arcane Mote", section="In City of Dalaran"}, -- 16
      {t="C", q=96986, name="The Grave Knight", level=33, foreverOnly=true, note="In City of Dalaran: Kill Atrexis the Grave Knight", section="In City of Dalaran"}, -- 17
      {t="A", q=96987, name="Opportunistic Education", level=33, foreverOnly=true, target={kind="npc", id=268743, name="Rexxie Copperclutch"}, note="Inside City of Dalaran - from Rexxie Copperclutch", section="In City of Dalaran"}, -- 18
      {t="C", q=96987, name="Opportunistic Education", level=33, foreverOnly=true, note="In City of Dalaran: Get The Founding of Dalaran", section="In City of Dalaran"}, -- 19
      {t="T", q=96987, name="Opportunistic Education", level=33, foreverOnly=true, target={kind="npc", id=268743, name="Rexxie Copperclutch"}, note="Inside City of Dalaran - to Rexxie Copperclutch", section="In City of Dalaran"}, -- 20
      {t="C", q=96988, name="Source of Power", level=33, foreverOnly=true, note="In City of Dalaran: Collect 6 Cracked Sentry Core", section="In City of Dalaran"}, -- 21
      {t="T", q=96984, name="Heart of Disruption", level=33, foreverOnly=true, mapID=1424, x=61.6, y=20.9, zoneName="Hillsbrad Foothills", target={kind="npc", id=2410, name="Magus Wordeen Voidglare"}, section="Hand them in"}, -- 22
      {t="T", q=96986, name="The Grave Knight", level=33, foreverOnly=true, mapID=1424, x=62.6, y=20.6, zoneName="Hillsbrad Foothills", target={kind="npc", id=2278, name="Melisara"}, section="Hand them in"}, -- 23
      {t="T", q=96988, name="Source of Power", level=33, foreverOnly=true, mapID=1458, x=46.6, y=74.1, zoneName="Undercity", target={kind="npc", id=11044, name="Doctor Martin Felben"}, section="Hand them in"}, -- 24
    },
  },
  ["dungeon:gnomer"] = { kind="dungeon", dungeon="gnomer", name="Gnomeregan", min=29, max=38, level=33, questIds={2843, 2904, 2945, 2951},
    steps = {
      {t="A", q=2841, name="Rig Wars", level=35, mapID=1454, x=76, y=25.4, zoneName="Orgrimmar", target={kind="npc", id=3412, name="Nogg"}, section="Pick up the quests"}, -- 1
      {t="C", q=2841, name="Rig Wars", level=35, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="Inside Gnomeregan - Get Rig Blueprints, Get Thermaplugg's Safe Combination", section="Pick up the quests"}, -- 2
      {t="T", q=2841, name="Rig Wars", level=35, mapID=1454, x=76, y=25.4, zoneName="Orgrimmar", target={kind="npc", id=3412, name="Nogg"}, section="Pick up the quests"}, -- 3
      {t="A", q=2842, name="Chief Engineer Scooty", level=35, mapID=1454, x=75.5, y=25.4, zoneName="Orgrimmar", target={kind="npc", id=3413, name="Sovik"}, section="Pick up the quests"}, -- 4
      {t="T", q=2842, name="Chief Engineer Scooty", level=35, mapID=1434, x=27.6, y=77.5, zoneName="Stranglethorn Vale", target={kind="npc", id=7853, name="Scooty"}, section="Pick up the quests"}, -- 5
      {t="A", q=2843, name="Gnomer-gooooone!", level=35, mapID=1434, x=27.6, y=77.5, zoneName="Stranglethorn Vale", target={kind="npc", id=7853, name="Scooty"}, section="Pick up the quests"}, -- 6
      {t="D", dungeonName="Gnomeregan", text="go in: 4 quests", mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="Later: Return of the Ring (after Grime-Encrusted Ring)", section="In Gnomeregan"}, -- 7
      {t="A", q=2904, name="A Fine Mess", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="npc", id=7850, name="Kernobee"}, note="Inside Gnomeregan - from Kernobee", section="In Gnomeregan"}, -- 8
      {t="T", q=2945, name="Grime-Encrusted Ring", level=34, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - to The Sparklematic 5200", section="In Gnomeregan"}, -- 9
      {t="A", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - from The Sparklematic 5200", section="In Gnomeregan"}, -- 10
      {t="C", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Get Grime-Encrusted Object", section="In Gnomeregan"}, -- 11
      {t="T", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - to The Sparklematic 5200", section="In Gnomeregan"}, -- 12
      {t="T", q=2843, name="Gnomer-gooooone!", level=35, mapID=1434, x=27.6, y=77.5, zoneName="Stranglethorn Vale", target={kind="npc", id=7853, name="Scooty"}, section="Hand them in"}, -- 13
      {t="T", q=2904, name="A Fine Mess", level=30, mapID=1434, x=27.6, y=77.5, zoneName="Stranglethorn Vale", target={kind="npc", id=7853, name="Scooty"}, section="Hand them in"}, -- 14
    },
  },
  ["dungeon:rfk"] = { kind="dungeon", dungeon="rfk", name="Razorfen Kraul", min=29, max=38, level=32, questIds={1102, 1109, 1144, 1221},
    steps = {
      {t="A", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 1
      {t="A", q=1102, name="A Vengeful Fate", level=34, mapID=1456, x=36, y=59.9, zoneName="Thunder Bluff", target={kind="npc", id=4451, name="Auld Stonespire"}, section="Pick up the quests"}, -- 2
      {t="A", q=1109, name="Going, Going, Guano!", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Razorfen Kraul", text="go in: 4 quests", mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", section="In Razorfen Kraul"}, -- 4
      {t="C", q=1102, name="A Vengeful Fate", level=34, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="In Razorfen Kraul: Get Razorflank's Heart", section="In Razorfen Kraul"}, -- 5
      {t="C", q=1109, name="Going, Going, Guano!", level=33, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="In Razorfen Kraul: Get Kraul Guano", section="In Razorfen Kraul"}, -- 6
      {t="A", q=1144, name="Willix the Importer", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", target={kind="npc", id=4508, name="Willix the Importer"}, note="Inside Razorfen Kraul - from Willix the Importer", section="In Razorfen Kraul"}, -- 7
      {t="T", q=1144, name="Willix the Importer", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", target={kind="npc", id=4508, name="Willix the Importer"}, note="Inside Razorfen Kraul - to Willix the Importer", section="In Razorfen Kraul"}, -- 8
      {t="C", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="In Razorfen Kraul: Collect 6 Blueleaf Tuber, Get Crate With Holes, Get Snufflenose Owner's Manual, Get Snufflenose Command Stick", section="In Razorfen Kraul"}, -- 9
      {t="T", q=1102, name="A Vengeful Fate", level=34, mapID=1456, x=36, y=59.9, zoneName="Thunder Bluff", target={kind="npc", id=4451, name="Auld Stonespire"}, section="Hand them in"}, -- 10
      {t="T", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Hand them in"}, -- 11
      {t="T", q=1109, name="Going, Going, Guano!", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Hand them in"}, -- 12
    },
  },
  ["dungeon:sm"] = { kind="dungeon", dungeon="sm", name="Scarlet Monastery", min=30, max=45, level=37, questIds={1048, 1049, 1051, 1113},
    steps = {
      {t="A", q=1109, name="Going, Going, Guano!", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 1
      {t="A", q=1048, name="Into The Scarlet Monastery", level=42, mapID=1458, x=56.3, y=92.2, zoneName="Undercity", target={kind="npc", id=2425, name="Varimathras"}, section="Pick up the quests"}, -- 2
      {t="A", q=1049, name="Compendium of the Fallen", level=38, mapID=1456, x=34.4, y=46.9, zoneName="Thunder Bluff", target={kind="npc", id=3978, name="Sage Truthseeker"}, races={"orc", "tauren", "troll", "skyborne"}, section="Pick up the quests"}, -- 3
      {t="C", q=1109, name="Going, Going, Guano!", level=33, mapID=1413, x=42.9, y=90.2, zoneName="The Barrens", note="Inside Razorfen Kraul - Get Kraul Guano", section="Pick up the quests"}, -- 4
      {t="T", q=1109, name="Going, Going, Guano!", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 5
      {t="A", q=1113, name="Hearts of Zeal", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Pick up the quests"}, -- 6
      {t="D", dungeonName="Scarlet Monastery", text="go in: 4 quests", mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", section="In Scarlet Monastery"}, -- 7
      {t="C", q=1048, name="Into The Scarlet Monastery", level=42, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Kill High Inquisitor Whitemane, Kill Scarlet Commander Mograine, Kill Herod, Kill Houndmaster Loksey", section="In Scarlet Monastery"}, -- 8
      {t="C", q=1049, name="Compendium of the Fallen", level=38, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Get Compendium of the Fallen", races={"orc", "tauren", "troll", "skyborne"}, section="In Scarlet Monastery"}, -- 9
      {t="A", q=1051, name="Vorrel's Revenge", level=33, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", target={kind="npc", id=3981, name="Vorrel Sengutz"}, note="Inside Scarlet Monastery - from Vorrel Sengutz", section="In Scarlet Monastery"}, -- 10
      {t="C", q=1051, name="Vorrel's Revenge", level=33, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Get Vorrel's Wedding Ring", section="In Scarlet Monastery"}, -- 11
      {t="C", q=1113, name="Hearts of Zeal", level=33, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Collect 20 Heart of Zeal", section="In Scarlet Monastery"}, -- 12
      {t="T", q=1113, name="Hearts of Zeal", level=33, mapID=1458, x=48.8, y=69.3, zoneName="Undercity", target={kind="npc", id=2055, name="Master Apothecary Faranell"}, section="Hand them in"}, -- 13
      {t="T", q=1048, name="Into The Scarlet Monastery", level=42, mapID=1458, x=56.3, y=92.2, zoneName="Undercity", target={kind="npc", id=2425, name="Varimathras"}, section="Hand them in"}, -- 14
      {t="T", q=1051, name="Vorrel's Revenge", level=33, mapID=1416, x=61.5, y=80.5, zoneName="Alterac Mountains", target={kind="npc", id=3982, name="Monika Sengutz"}, section="Hand them in"}, -- 15
      {t="T", q=1049, name="Compendium of the Fallen", level=38, mapID=1456, x=34.4, y=46.9, zoneName="Thunder Bluff", target={kind="npc", id=3978, name="Sage Truthseeker"}, races={"orc", "tauren", "troll", "skyborne"}, section="Hand them in"}, -- 16
    },
  },
  ["dungeon:drowned"] = { kind="dungeon", dungeon="drowned", name="The Drowned City", min=35, max=40, level=37, questIds={95775, 95776, 95789, 95791, 96774},
    steps = {
      {t="A", q=629, name="The Vile Reef", level=37, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 1
      {t="A", q=95773, name="Enemies in the Water", level=37, foreverOnly=true, mapID=1434, x=32.2, y=28.9, zoneName="Stranglethorn Vale", target={kind="npc", id=2464, name="Commander Aggro'gosh"}, section="Pick up the quests"}, -- 2
      {t="C", q=95773, name="Enemies in the Water", level=37, foreverOnly=true, mapID=1434, x=26.8, y=27.4, zoneName="Stranglethorn Vale", note="Collect 10 Brinescale Trident", section="Pick up the quests"}, -- 3
      {t="C", q=629, name="The Vile Reef", level=37, mapID=1434, x=24.8, y=23, zoneName="Stranglethorn Vale", note="Get Tablet Shard", section="Pick up the quests"}, -- 4
      {t="T", q=629, name="The Vile Reef", level=37, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 5
      {t="A", q=95748, level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 6
      {t="T", q=95773, name="Enemies in the Water", level=37, foreverOnly=true, mapID=1434, x=32.2, y=28.9, zoneName="Stranglethorn Vale", target={kind="npc", id=2464, name="Commander Aggro'gosh"}, section="Pick up the quests"}, -- 7
      {t="A", q=95776, name="The Only Good Brinescale...", level=38, foreverOnly=true, mapID=1434, x=32.2, y=28.9, zoneName="Stranglethorn Vale", target={kind="npc", id=2464, name="Commander Aggro'gosh"}, section="Pick up the quests"}, -- 8
      {t="C", q=95748, level=40, foreverOnly=true, mapID=1434, x=22.9, y=12, zoneName="Stranglethorn Vale", note="Get The Third Troll Legend", section="Pick up the quests"}, -- 9
      {t="T", q=95748, level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 10
      {t="A", q=95770, name="Locating the Lost City", level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 11
      {t="T", q=95770, name="Locating the Lost City", level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 12
      {t="A", q=95775, name="The Drowned City", level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Pick up the quests"}, -- 13
      {t="A", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 14
      {t="A", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 15
      {t="A", q=96774, name="Ancient Gurubashi Idol", level=40, foreverOnly=true, mapID=1413, x=21.2, y=32.5, zoneName="The Barrens", target={kind="npc", id=264074, name="Mazu'kon"}, section="Pick up the quests"}, -- 16
      {t="D", dungeonName="The Drowned City", text="go in: 5 quests", mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="Sunken Hollow, an underwater cave west of the Vile Reef (swim from Grom'gol)", section="In The Drowned City"}, -- 17
      {t="C", q=95775, name="The Drowned City", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Get The First Tablet of I'lalai, Get The Second Tablet of I'lalai, Get The Third Tablet of I'lalai, Get The Fourth Tablet of I'lalai", section="In The Drowned City"}, -- 18
      {t="C", q=95776, name="The Only Good Brinescale...", level=38, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Kill Var'Taka", section="In The Drowned City"}, -- 19
      {t="C", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Collect 10 Voodoo-Infused Artifact", section="In The Drowned City"}, -- 20
      {t="C", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Kill Captain Dreadrise, Kill 3 Saltseer Coroner", section="In The Drowned City"}, -- 21
      {t="C", q=96774, name="Ancient Gurubashi Idol", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Get Ancient Gurubashi Idol", section="In The Drowned City"}, -- 22
      {t="T", q=95776, name="The Only Good Brinescale...", level=38, foreverOnly=true, mapID=1434, x=32.2, y=28.9, zoneName="Stranglethorn Vale", target={kind="npc", id=2464, name="Commander Aggro'gosh"}, section="Hand them in"}, -- 23
      {t="T", q=95775, name="The Drowned City", level=40, foreverOnly=true, mapID=1434, x=32.3, y=27.7, zoneName="Stranglethorn Vale", target={kind="npc", id=2519, name="Kin'weelay"}, section="Hand them in"}, -- 24
      {t="T", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Hand them in"}, -- 25
      {t="T", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Hand them in"}, -- 26
      {t="T", q=96774, name="Ancient Gurubashi Idol", level=40, foreverOnly=true, mapID=1413, x=21.2, y=32.5, zoneName="The Barrens", target={kind="npc", id=264074, name="Mazu'kon"}, section="Hand them in"}, -- 27
    },
  },
  ["dungeon:rfd"] = { kind="dungeon", dungeon="rfd", name="Razorfen Downs", min=37, max=46, level=40, questIds={3341, 3523, 6626, 97196},
    steps = {
      {t="A", q=97196, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1412, x=34.6, y=23, zoneName="Mulgore", target={kind="npc", id=264078, name="Sutara Plainstalker"}, section="Pick up the quests"}, -- 1
      {t="A", q=6626, name="A Host of Evil", level=35, mapID=1441, x=43.4, y=28.5, zoneName="Thousand Needles", target={kind="npc", id=12866, name="Myriam Moonsinger"}, section="Pick up the quests"}, -- 2
      {t="A", q=3341, name="Bring the End", level=42, mapID=1458, x=74, y=33.3, zoneName="Undercity", target={kind="npc", id=2308, name="Andrew Brownell"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Razorfen Downs", text="go in: 4 quests", mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="Later: Extinguishing the Idol (after Scourge of the Downs), An Unholy Alliance (after An Unholy Alliance), Agamaggan's Blood (after 9 quests from Strange Pylons)", section="In Razorfen Downs"}, -- 4
      {t="C", q=3341, name="Bring the End", level=42, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Get Skull of the Coldbringer", section="In Razorfen Downs"}, -- 5
      {t="T", q=3523, name="Scourge of the Downs", level=37, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", target={kind="npc", id=8516, name="Belnistrasz"}, note="Inside Razorfen Downs - to Belnistrasz", section="In Razorfen Downs"}, -- 6
      {t="C", q=6626, name="A Host of Evil", level=35, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Kill 8 Razorfen Battleguard, Kill 8 Razorfen Thornweaver, Kill 8 Death's Head Cultist", section="In Razorfen Downs"}, -- 7
      {t="C", q=97196, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Get The Coldbringer's Eye", section="In Razorfen Downs"}, -- 8
      {t="T", q=6626, name="A Host of Evil", level=35, mapID=1441, x=43.4, y=28.5, zoneName="Thousand Needles", target={kind="npc", id=12866, name="Myriam Moonsinger"}, section="Hand them in"}, -- 9
      {t="T", q=97196, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1412, x=34.6, y=23, zoneName="Mulgore", target={kind="npc", id=264078, name="Sutara Plainstalker"}, section="Hand them in"}, -- 10
      {t="T", q=3341, name="Bring the End", level=42, mapID=1458, x=74, y=33.3, zoneName="Undercity", target={kind="npc", id=2308, name="Andrew Brownell"}, section="Hand them in"}, -- 11
    },
  },
  ["dungeon:kroldok"] = { kind="dungeon", dungeon="kroldok", name="Krol'dok Stronghold", min=40, max=45, level=41, questIds={94973},
    steps = {
      {t="D", dungeonName="Krol'dok Stronghold", text="go in: 1 quest", mapID=2548, x=37.5, y=37.2, zoneName="Riverglades", note="A small cave west of the fortress gates\nLater: Eye of Mugg (after 20 quests from A Message in Blood), Tome of Twilight (after 22 quests from A Message in Blood), Key Ingredients (after Krol'dok Moulding), A Token of Vengeance (after 19 quests from A Message in Blood)", section="In Krol'dok Stronghold"}, -- 1
      {t="T", q=94973, name="Krol'dok Moulding", level=41, foreverOnly=true, mapID=2548, x=59.9, y=46, zoneName="Riverglades", target={kind="npc", id=256657, name="Kreza Darkthorn"}, section="Hand them in"}, -- 2
    },
  },
  ["dungeon:ulda"] = { kind="dungeon", dungeon="ulda", name="Uldaman", min=41, max=51, level=42, questIds={709, 2202, 2278, 2283, 2284, 2318, 2339, 2340, 2342, 2418},
    steps = {
      {t="A", q=2342, name="Reclaimed Treasures", level=43, mapID=1458, x=62.3, y=48.6, zoneName="Undercity", target={kind="npc", id=5651, name="Patrick Garrett"}, section="Pick up the quests"}, -- 1
      {t="A", q=2258, name="Badlands Reagent Run", level=39, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Pick up the quests"}, -- 2
      {t="C", q=2258, name="Badlands Reagent Run", level=39, mapID=1418, x=17.5, y=49.1, zoneName="Badlands", note="Collect 5 Buzzard Gizzard, Collect 10 Crag Coyote Fang, Collect 5 Rock Elemental Shard", section="Pick up the quests"}, -- 3
      {t="T", q=2258, name="Badlands Reagent Run", level=39, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Pick up the quests"}, -- 4
      {t="A", q=2202, name="Uldaman Reagent Run", level=42, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Pick up the quests"}, -- 5
      {t="A", q=2418, name="Power Stones", level=36, mapID=1418, x=42.4, y=52.9, zoneName="Badlands", target={kind="npc", id=2817, name="Rigglefuzz"}, section="Pick up the quests"}, -- 6
      {t="A", q=709, name="Solution to Doom", level=40, mapID=1418, x=51.2, y=76.8, zoneName="Badlands", target={kind="npc", id=2785, name="Theldurin the Lost"}, section="Pick up the quests"}, -- 7
      {t="D", dungeonName="Uldaman", text="go in: 10 quests", mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="Later: Necklace Recovery, Take 3 (after Translating the Journal)", section="In Uldaman"}, -- 8
      {t="C", q=709, name="Solution to Doom", level=40, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Tablet of Ryun'eh", section="In Uldaman"}, -- 9
      {t="C", q=2202, name="Uldaman Reagent Run", level=42, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 12 Magenta Fungus Cap", section="In Uldaman"}, -- 10
      {t="A", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="object", id=131474, name="The Discs of Norgannon"}, note="Inside Uldaman - from The Discs of Norgannon", section="In Uldaman"}, -- 11
      {t="C", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Kill Lore Keeper of Norgannon", section="In Uldaman"}, -- 12
      {t="T", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="object", id=131474, name="The Discs of Norgannon"}, note="Inside Uldaman - to The Discs of Norgannon", section="In Uldaman"}, -- 13
      {t="C", q=2283, name="Necklace Recovery", level=41, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Shattered Necklace", section="In Uldaman"}, -- 14
      {t="T", q=2284, name="Necklace Recovery, Take 2", level=41, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="npc", id=6912, name="Remains of a Paladin"}, note="Inside Uldaman - to Remains of a Paladin", section="In Uldaman"}, -- 15
      {t="C", q=2339, name="Find the Gems and Power Source", level=44, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Shattered Necklace Ruby, Get Shattered Necklace Sapphire, Get Shattered Necklace Topaz, Get Shattered Necklace Power Source", section="In Uldaman"}, -- 16
      {t="C", q=2342, name="Reclaimed Treasures", level=43, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Garrett Family Treasure", section="In Uldaman"}, -- 17
      {t="C", q=2418, name="Power Stones", level=36, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 8 Dentrium Power Stone, Collect 8 An'Alleum Power Stone", section="In Uldaman"}, -- 18
      {t="T", q=2418, name="Power Stones", level=36, mapID=1418, x=42.4, y=52.9, zoneName="Badlands", target={kind="npc", id=2817, name="Rigglefuzz"}, section="Hand them in"}, -- 19
      {t="T", q=709, name="Solution to Doom", level=40, mapID=1418, x=51.2, y=76.8, zoneName="Badlands", target={kind="npc", id=2785, name="Theldurin the Lost"}, section="Hand them in"}, -- 20
      {t="T", q=2202, name="Uldaman Reagent Run", level=42, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Hand them in"}, -- 21
      {t="T", q=2318, name="Translating the Journal", level=42, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Hand them in"}, -- 22
      {t="T", q=2339, name="Find the Gems and Power Source", level=44, mapID=1427, x=81.4, y=37.2, zoneName="Searing Gorge", target={kind="npc", id=6868, name="Jarkal Mossmeld"}, section="Hand them in"}, -- 23
      {t="T", q=2342, name="Reclaimed Treasures", level=43, mapID=1458, x=62.3, y=48.6, zoneName="Undercity", target={kind="npc", id=5651, name="Patrick Garrett"}, section="Hand them in"}, -- 24
      {t="T", q=2283, name="Necklace Recovery", level=41, mapID=1454, x=59.5, y=36.5, zoneName="Orgrimmar", target={kind="npc", id=6986, name="Dran Droffers"}, section="Hand them in"}, -- 25
      {t="T", q=2340, name="Deliver the Gems", level=44, mapID=1454, x=59.5, y=36.5, zoneName="Orgrimmar", target={kind="npc", id=6986, name="Dran Droffers"}, section="Hand them in"}, -- 26
    },
  },
  ["dungeon:zf"] = { kind="dungeon", dungeon="zf", name="Zul'Farrak", min=44, max=54, level=45, questIds={2768, 2770, 2846, 2861, 2864, 2865, 2936, 3042, 3527, 96775},
    steps = {
      {t="A", q=96775, name="Zum'rah's Head", level=46, foreverOnly=true, mapID=1413, x=21.2, y=32.5, zoneName="The Barrens", target={kind="npc", id=264074, name="Mazu'kon"}, section="Pick up the quests"}, -- 1
      {t="A", q=2846, name="Tiara of the Deep", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Pick up the quests"}, -- 2
      {t="A", q=2770, name="Gahz'rilla", level=50, mapID=1441, x=78.1, y=77.1, zoneName="Thousand Needles", target={kind="npc", id=4453, name="Wizzle Brassbolts"}, section="Pick up the quests"}, -- 3
      {t="A", q=2865, name="Scarab Shells", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Pick up the quests"}, -- 4
      {t="A", q=3042, name="Troll Temper", level=45, mapID=1446, x=51.4, y=28.7, zoneName="Tanaris", target={kind="npc", id=7804, name="Trenton Lighthammer"}, section="Pick up the quests"}, -- 5
      {t="A", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=52.5, y=28.5, zoneName="Tanaris", target={kind="npc", id=7407, name="Chief Engineer Bilgewhizzle"}, section="Pick up the quests"}, -- 6
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 7
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 8
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 9
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 10
      {t="A", q=2861, name="Tabetha's Task", level=46, mapID=1458, x=85.1, y=10.1, zoneName="Undercity", target={kind="npc", id=4568, name="Anastasia Hartwell"}, section="Pick up the quests"}, -- 11
      {t="A", q=2933, name="Venom Bottles", level=43, mapID=1425, x=23.5, y=58.8, zoneName="The Hinterlands", target={kind="object", id=142702, name="Venom Bottle"}, section="Pick up the quests"}, -- 12
      {t="T", q=2933, name="Venom Bottles", level=43, mapID=1416, x=60.1, y=80.7, zoneName="Alterac Mountains", target={kind="npc", id=2216, name="Apothecary Lydon"}, section="Pick up the quests"}, -- 13
      {t="A", q=2934, name="Undamaged Venom Sac", level=45, mapID=1416, x=60.1, y=80.7, zoneName="Alterac Mountains", target={kind="npc", id=2216, name="Apothecary Lydon"}, section="Pick up the quests"}, -- 14
      {t="C", q=2934, name="Undamaged Venom Sac", level=45, mapID=1425, x=29.5, y=70.7, zoneName="The Hinterlands", note="Get Undamaged Venom Sac", section="Pick up the quests"}, -- 15
      {t="T", q=2934, name="Undamaged Venom Sac", level=45, mapID=1416, x=60.1, y=80.7, zoneName="Alterac Mountains", target={kind="npc", id=2216, name="Apothecary Lydon"}, section="Pick up the quests"}, -- 16
      {t="A", q=2935, name="Consult Master Gadrin", level=45, mapID=1416, x=60.1, y=80.7, zoneName="Alterac Mountains", target={kind="npc", id=2216, name="Apothecary Lydon"}, section="Pick up the quests"}, -- 17
      {t="A", q=2864, name="Tran'rek", level=45, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 18
      {t="T", q=2935, name="Consult Master Gadrin", level=45, mapID=1413, x=74.4, y=36.1, zoneName="The Barrens", target={kind="npc", id=3188, name="Master Gadrin"}, section="Pick up the quests"}, -- 19
      {t="A", q=2936, name="The Spider God", level=45, mapID=1413, x=74.4, y=36.1, zoneName="The Barrens", target={kind="npc", id=3188, name="Master Gadrin"}, section="Pick up the quests"}, -- 20
      {t="D", dungeonName="Zul'Farrak", text="go in: 10 quests", mapID=1446, x=38.7, y=20, zoneName="Tanaris", section="In Zul'Farrak"}, -- 21
      {t="C", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Divino-matic Rod", section="In Zul'Farrak"}, -- 22
      {t="C", q=2770, name="Gahz'rilla", level=50, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Gahz'rilla's Electrified Scale", section="In Zul'Farrak"}, -- 23
      {t="C", q=2846, name="Tiara of the Deep", level=46, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Tiara of the Deep", section="In Zul'Farrak"}, -- 24
      {t="C", q=2865, name="Scarab Shells", level=45, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Collect 5 Uncracked Scarab Shell", section="In Zul'Farrak"}, -- 25
      {t="C", q=3042, name="Troll Temper", level=45, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Collect 20 Troll Temper", section="In Zul'Farrak"}, -- 26
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="In Zul'Farrak"}, -- 27
      {t="C", q=96775, name="Zum'rah's Head", level=46, foreverOnly=true, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Zum'rah's Head", section="In Zul'Farrak"}, -- 28
      {t="T", q=2864, name="Tran'rek", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Hand them in"}, -- 29
      {t="T", q=2865, name="Scarab Shells", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Hand them in"}, -- 30
      {t="T", q=3042, name="Troll Temper", level=45, mapID=1446, x=51.4, y=28.7, zoneName="Tanaris", target={kind="npc", id=7804, name="Trenton Lighthammer"}, section="Hand them in"}, -- 31
      {t="T", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=52.5, y=28.5, zoneName="Tanaris", target={kind="npc", id=7407, name="Chief Engineer Bilgewhizzle"}, section="Hand them in"}, -- 32
      {t="T", q=2770, name="Gahz'rilla", level=50, mapID=1441, x=78.1, y=77.1, zoneName="Thousand Needles", target={kind="npc", id=4453, name="Wizzle Brassbolts"}, section="Hand them in"}, -- 33
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Hand them in"}, -- 34
      {t="T", q=2846, name="Tiara of the Deep", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Hand them in"}, -- 35
      {t="T", q=2861, name="Tabetha's Task", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Hand them in"}, -- 36
      {t="T", q=2936, name="The Spider God", level=45, mapID=1413, x=74.4, y=36.1, zoneName="The Barrens", target={kind="npc", id=3188, name="Master Gadrin"}, section="Hand them in"}, -- 37
      {t="T", q=96775, name="Zum'rah's Head", level=46, foreverOnly=true, mapID=1413, x=21.2, y=32.5, zoneName="The Barrens", target={kind="npc", id=264074, name="Mazu'kon"}, section="Hand them in"}, -- 38
    },
  },
  ["dungeon:mara"] = { kind="dungeon", dungeon="mara", name="Maraudon", min=46, max=55, level=48, questIds={7028, 7029, 7044, 7046, 7064, 7066, 7067, 7068, 93404, 96776},
    steps = {
      {t="A", q=7068, name="Shadowshard Fragments", level=42, mapID=1454, x=39.2, y=86.3, zoneName="Orgrimmar", target={kind="npc", id=7311, name="Uthel'nay"}, section="Pick up the quests"}, -- 1
      {t="A", q=96776, name="An'she's Radiance", level=51, foreverOnly=true, mapID=1412, x=32.6, y=24.2, zoneName="Mulgore", target={kind="npc", id=268557, name="Olana Brighthoof"}, section="Pick up the quests"}, -- 2
      {t="A", q=7028, name="Twisted Evils", level=47, mapID=1443, x=62.2, y=39.6, zoneName="Desolace", target={kind="npc", id=13656, name="Willow"}, section="Pick up the quests"}, -- 3
      {t="A", q=7067, name="The Pariah's Instructions", level=48, mapID=1443, x=50.4, y=86.6, zoneName="Desolace", target={kind="npc", id=13717, name="Centaur Pariah"}, section="Pick up the quests"}, -- 4
      {t="A", q=92914, name="Strange Pylons", level=43, foreverOnly=true, mapID=2652, x=43.7, y=34.8, zoneName="Shen'dralas", target={kind="object", id=577959, name="Shen'dralar Pylon"}, section="Pick up the quests"}, -- 5
      {t="T", q=92914, name="Strange Pylons", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 6
      {t="A", q=96010, name="Fragments of the Pylons", level=41, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 7
      {t="C", q=96010, name="Fragments of the Pylons", level=41, foreverOnly=true, mapID=1412, x=21.2, y=53.1, zoneName="Mulgore", note="Get Pylon Fragment, Get Pylon Shard", section="Pick up the quests"}, -- 8
      {t="T", q=96010, name="Fragments of the Pylons", level=41, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 9
      {t="A", q=96018, name="Powering the Pylons", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 10
      {t="T", q=96018, name="Powering the Pylons", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 11
      {t="A", q=93016, name="A Brief History Lesson", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 12
      {t="T", q=93016, name="A Brief History Lesson", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 13
      {t="A", q=93394, name="Meeting the Magister", level=43, foreverOnly=true, mapID=2652, x=35.2, y=46.6, zoneName="Shen'dralas", target={kind="npc", id=253471, name="Mordent Evenshade"}, section="Pick up the quests"}, -- 14
      {t="T", q=93394, name="Meeting the Magister", level=43, foreverOnly=true, mapID=2652, x=47.4, y=76.5, zoneName="Shen'dralas", target={kind="npc", id=254656, name="Magister Kirandis"}, section="Pick up the quests"}, -- 15
      {t="A", q=93341, name="Forlorn Gardens", level=43, foreverOnly=true, mapID=2652, x=53.3, y=76, zoneName="Shen'dralas", target={kind="npc", id=254578, name="Mithera"}, section="Pick up the quests"}, -- 16
      {t="T", q=93341, name="Forlorn Gardens", level=43, foreverOnly=true, mapID=2652, x=53.3, y=76, zoneName="Shen'dralas", target={kind="npc", id=254578, name="Mithera"}, section="Pick up the quests"}, -- 17
      {t="A", q=93594, name="Word of the Woods", level=43, foreverOnly=true, mapID=2652, x=53.3, y=76, zoneName="Shen'dralas", target={kind="npc", id=254578, name="Mithera"}, section="Pick up the quests"}, -- 18
      {t="T", q=93594, name="Word of the Woods", level=43, foreverOnly=true, mapID=2652, x=69.7, y=71.8, zoneName="Shen'dralas", target={kind="npc", id=254674, name="Woodwyrd"}, section="Pick up the quests"}, -- 19
      {t="A", q=93404, name="Rot and Regret", level=49, foreverOnly=true, mapID=2652, x=69.7, y=71.8, zoneName="Shen'dralas", target={kind="npc", id=254674, name="Woodwyrd"}, section="Pick up the quests"}, -- 20
      {t="A", q=7064, name="Corruption of Earth and Seed", level=51, mapID=1443, x=26.9, y=77.7, zoneName="Desolace", target={kind="npc", id=13699, name="Selendra"}, section="Pick up the quests"}, -- 21
      {t="A", q=7029, name="Vyletongue Corruption", level=47, mapID=1443, x=23.2, y=70.3, zoneName="Desolace", target={kind="npc", id=11823, name="Vark Battlescar"}, section="Pick up the quests"}, -- 22
      {t="D", dungeonName="Maraudon", text="go in: 10 quests", mapID=1443, x=29.1, y=62.5, zoneName="Desolace", section="In Maraudon"}, -- 23
      {t="C", q=7028, name="Twisted Evils", level=47, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Collect 25 Theradric Crystal Carving", section="In Maraudon"}, -- 24
      {t="C", q=7029, name="Vyletongue Corruption", level=47, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Kill 8 Noxxious Scion, Get Filled Cerulean Vial", section="In Maraudon"}, -- 25
      {t="C", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Get Celebrian Diamond, Get Celebrian Rod", section="In Maraudon"}, -- 26
      {t="T", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - to Celebras the Redeemed", section="In Maraudon"}, -- 27
      {t="A", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - from Celebras the Redeemed", section="In Maraudon"}, -- 28
      {t="C", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Use Incantation of Celebras", section="In Maraudon"}, -- 29
      {t="T", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - to Celebras the Redeemed", section="In Maraudon"}, -- 30
      {t="C", q=7064, name="Corruption of Earth and Seed", level=51, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Kill Princess Theradras", section="In Maraudon"}, -- 31
      {t="A", q=7066, name="Seed of Life", level=51, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=12238, name="Zaetar's Spirit"}, note="Inside Maraudon - from Zaetar's Spirit", section="In Maraudon"}, -- 32
      {t="C", q=7067, name="The Pariah's Instructions", level=48, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Get Amulet of Union", section="In Maraudon"}, -- 33
      {t="C", q=7068, name="Shadowshard Fragments", level=42, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Collect 10 Shadowshard Fragment", section="In Maraudon"}, -- 34
      {t="C", q=96776, name="An'she's Radiance", level=51, foreverOnly=true, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Get An'she's Radiance", section="In Maraudon"}, -- 35
      {t="T", q=7029, name="Vyletongue Corruption", level=47, mapID=1443, x=23.2, y=70.3, zoneName="Desolace", target={kind="npc", id=11823, name="Vark Battlescar"}, section="Hand them in"}, -- 36
      {t="T", q=7064, name="Corruption of Earth and Seed", level=51, mapID=1443, x=26.9, y=77.7, zoneName="Desolace", target={kind="npc", id=13699, name="Selendra"}, section="Hand them in"}, -- 37
      {t="T", q=7067, name="The Pariah's Instructions", level=48, mapID=1443, x=50.4, y=86.6, zoneName="Desolace", target={kind="npc", id=13717, name="Centaur Pariah"}, section="Hand them in"}, -- 38
      {t="T", q=7028, name="Twisted Evils", level=47, mapID=1443, x=62.2, y=39.6, zoneName="Desolace", target={kind="npc", id=13656, name="Willow"}, section="Hand them in"}, -- 39
      {t="T", q=96776, name="An'she's Radiance", level=51, foreverOnly=true, mapID=1412, x=32.6, y=24.2, zoneName="Mulgore", target={kind="npc", id=268557, name="Olana Brighthoof"}, section="Hand them in"}, -- 40
      {t="T", q=93404, name="Rot and Regret", level=49, foreverOnly=true, mapID=2652, x=69.7, y=71.8, zoneName="Shen'dralas", target={kind="npc", id=254674, name="Woodwyrd"}, section="Hand them in"}, -- 41
      {t="T", q=7068, name="Shadowshard Fragments", level=42, mapID=1454, x=39.2, y=86.3, zoneName="Orgrimmar", target={kind="npc", id=7311, name="Uthel'nay"}, section="Hand them in"}, -- 42
      {t="T", q=7066, name="Seed of Life", level=51, mapID=1450, x=36.2, y=41.8, zoneName="Moonglade", target={kind="npc", id=11832, name="Keeper Remulos"}, section="Hand them in"}, -- 43
    },
  },
  ["dungeon:alcaz"] = { kind="dungeon", dungeon="alcaz", name="Alcaz Island Prison", min=48, max=53, level=50, questIds={95309, 96332, 96334},
    steps = {
      {t="A", q=96332, name="A Little Payback", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 1
      {t="A", q=96334, name="Blood Red Bandanas", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 2
      {t="A", q=95284, name="The Elite of the Elite", level=53, foreverOnly=true, mapID=1445, x=35.2, y=30.7, zoneName="Dustwallow Marsh", target={kind="npc", id=4791, name="Nazeer Bloodpike"}, section="Pick up the quests"}, -- 3
      {t="T", q=95284, name="The Elite of the Elite", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 4
      {t="A", q=95285, name="Right Place, Wrong Time", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 5
      {t="T", q=95285, name="Right Place, Wrong Time", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 6
      {t="A", q=95309, name="No Orc Left Behind", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Pick up the quests"}, -- 7
      {t="D", dungeonName="Alcaz Island Prison", text="go in: 3 quests", mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="The basement of the old tower on Alcaz Island\nLater: State Secrets (after The Man in the Iron Chains)", section="In Alcaz Island Prison"}, -- 8
      {t="C", q=95309, name="No Orc Left Behind", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Kill Katerina the Cleaner", section="In Alcaz Island Prison"}, -- 9
      {t="T", q=95309, name="No Orc Left Behind", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="Inside Alcaz Island Prison", section="In Alcaz Island Prison"}, -- 10
      {t="C", q=96332, name="A Little Payback", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Kill 15 Strashaz Soldier, Kill 8 Strashaz Enchantress, Get Ca'zass's Head", section="In Alcaz Island Prison"}, -- 11
      {t="C", q=96334, name="Blood Red Bandanas", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Collect 8 Blood Red Bandana", section="In Alcaz Island Prison"}, -- 12
      {t="T", q=96332, name="A Little Payback", level=53, foreverOnly=true, mapID=1413, x=71.9, y=63.7, zoneName="The Barrens", target={kind="npc", id=260383, name="Sergeant Ulka"}, section="Hand them in"}, -- 13
      {t="T", q=96334, name="Blood Red Bandanas", level=53, foreverOnly=true, mapID=1454, x=34.3, y=39.3, zoneName="Orgrimmar", target={kind="npc", id=3144, name="Eitrigg"}, section="Hand them in"}, -- 14
    },
  },
  ["dungeon:st"] = { kind="dungeon", dungeon="st", name="Sunken Temple", min=50, max=56, level=52, questIds={1445, 1446, 3373, 3446, 3447, 3528, 8733},
    steps = {
      {t="A", q=1446, name="Jammal'an the Prophet", level=53, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Pick up the quests"}, -- 1
      {t="A", q=1424, name="Pool of Tears", level=43, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Pick up the quests"}, -- 2
      {t="C", q=1424, name="Pool of Tears", level=43, mapID=1435, x=61.5, y=57.9, zoneName="Swamp of Sorrows", note="Collect 10 Atal'ai Artifact", section="Pick up the quests"}, -- 3
      {t="T", q=1424, name="Pool of Tears", level=43, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Pick up the quests"}, -- 4
      {t="A", q=1429, name="The Atal'ai Exile", level=44, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Pick up the quests"}, -- 5
      {t="T", q=1429, name="The Atal'ai Exile", level=44, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Pick up the quests"}, -- 6
      {t="A", q=1444, name="Return to Fel'Zerul", level=44, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Pick up the quests"}, -- 7
      {t="T", q=1444, name="Return to Fel'Zerul", level=44, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Pick up the quests"}, -- 8
      {t="A", q=1445, name="The Temple of Atal'Hakkar", level=50, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Pick up the quests"}, -- 9
      {t="A", q=3380, name="The Sunken Temple", level=51, mapID=1444, x=74.4, y=43.4, zoneName="Feralas", target={kind="npc", id=8115, name="Witch Doctor Uzer'i"}, section="Pick up the quests"}, -- 10
      {t="T", q=3380, name="The Sunken Temple", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 11
      {t="A", q=3444, name="The Stone Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 12
      {t="A", q=3447, name="Secret of the Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 13
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 14
      {t="C", q=3444, name="The Stone Circle", level=51, mapID=1413, x=62.5, y=38.5, zoneName="The Barrens", note="Get Stone Circle", section="Pick up the quests"}, -- 15
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 16
      {t="T", q=3444, name="The Stone Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 17
      {t="A", q=3446, name="Into the Depths", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 18
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 19
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 20
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20.1, zoneName="Tanaris", note="Inside Zul'Farrak - Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="Pick up the quests"}, -- 21
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 22
      {t="A", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 23
      {t="C", q=4787, name="The Ancient Egg", level=50, mapID=1417, x=81.3, y=26.2, zoneName="Arathi Highlands", note="Get Ancient Egg", section="Pick up the quests"}, -- 24
      {t="T", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 25
      {t="A", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 26
      {t="D", dungeonName="Sunken Temple", text="go in: 7 quests", mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", section="In Sunken Temple"}, -- 27
      {t="C", q=1445, name="The Temple of Atal'Hakkar", level=50, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Collect 20 Fetish of Hakkar", section="In Sunken Temple"}, -- 28
      {t="C", q=1446, name="Jammal'an the Prophet", level=53, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Get Head of Jammal'an", section="In Sunken Temple"}, -- 29
      {t="A", q=3373, name="The Essence of Eranikus", level=55, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="item", id=10454, name="Essence of Eranikus"}, note="Starts from Essence of Eranikus", section="In Sunken Temple"}, -- 30
      {t="T", q=3373, name="The Essence of Eranikus", level=55, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148512, name="Essence Font"}, note="Inside Sunken Temple - to Essence Font", section="In Sunken Temple"}, -- 31
      {t="T", q=3446, name="Into the Depths", level=51, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148836, name="Altar of Hakkar"}, note="Inside Sunken Temple - to Altar of Hakkar", section="In Sunken Temple"}, -- 32
      {t="T", q=3447, name="Secret of the Circle", level=51, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148838, name="Idol of Hakkar"}, note="Inside Sunken Temple - to Idol of Hakkar", section="In Sunken Temple"}, -- 33
      {t="C", q=3528, name="The God Hakkar", level=53, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Get Filled Egg of Hakkar", section="In Sunken Temple"}, -- 34
      {t="A", q=8733, name="Eranikus, Tyrant of the Dream", level=60, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="npc", id=15362, name="Malfurion Stormrage"}, note="Inside Sunken Temple - from Malfurion Stormrage", section="In Sunken Temple"}, -- 35
      {t="T", q=1445, name="The Temple of Atal'Hakkar", level=50, mapID=1435, x=47.9, y=54.8, zoneName="Swamp of Sorrows", target={kind="npc", id=1443, name="Fel'zerul"}, section="Hand them in"}, -- 36
      {t="T", q=1446, name="Jammal'an the Prophet", level=53, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Hand them in"}, -- 37
      {t="T", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Hand them in"}, -- 38
      {t="T", q=8733, name="Eranikus, Tyrant of the Dream", level=60, mapID=1457, x=97.9, y=4.7, zoneName="Darnassus", target={kind="npc", id=15624, name="Forest Wisp"}, section="Hand them in"}, -- 39
    },
  },
  ["dungeon:brd"] = { kind="dungeon", dungeon="brd", name="Blackrock Depths", min=52, max=60, level=54, questIds={3801, 3907, 3981, 4001, 4002, 4003, 4063, 4083, 4123, 4132, 4133, 4134, 4136, 4201, 4324, 7201, 97197},
    steps = {
      {t="A", q=4133, name="Vivian Lagrave", level=55, mapID=1458, x=50.2, y=67.9, zoneName="Undercity", target={kind="npc", id=5204, name="Apothecary Zinge"}, section="Pick up the quests"}, -- 1
      {t="A", q=4134, name="Lost Thunderbrew Recipe", level=55, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Pick up the quests"}, -- 2
      {t="A", q=7201, name="The Last Element", level=54, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Pick up the quests"}, -- 3
      {t="A", q=4061, name="The Rise of the Machines", level=54, mapID=1427, x=82.1, y=39.2, zoneName="Searing Gorge", target={kind="npc", id=9079, name="Hierophant Theodora Mulvadania"}, section="Pick up the quests"}, -- 4
      {t="A", q=3906, name="Disharmony of Flame", level=52, mapID=1427, x=82.4, y=39.7, zoneName="Searing Gorge", target={kind="npc", id=9084, name="Thunderheart"}, section="Pick up the quests"}, -- 5
      {t="A", q=4081, name="KILL ON SIGHT: Dark Iron Dwarves", level=52, mapID=1427, x=82.9, y=38.7, zoneName="Searing Gorge", target={kind="object", id=164867, name="WANTED"}, section="Pick up the quests"}, -- 6
      {t="A", q=3981, name="Commander Gor'shak", level=52, mapID=1427, x=85.4, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9081, name="Galamav the Marksman"}, section="Pick up the quests"}, -- 7
      {t="A", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Pick up the quests"}, -- 8
      {t="A", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=65.1, y=23.9, zoneName="Burning Steppes", target={kind="npc", id=9536, name="Maxwort Uberglint"}, section="Pick up the quests"}, -- 9
      {t="C", q=4061, name="The Rise of the Machines", level=54, mapID=1428, x=66.3, y=31.5, zoneName="Burning Steppes", note="Collect 10 Fractured Elemental Shard", section="Pick up the quests"}, -- 10
      {t="T", q=4061, name="The Rise of the Machines", level=54, mapID=1427, x=82.1, y=39.2, zoneName="Searing Gorge", target={kind="npc", id=9079, name="Hierophant Theodora Mulvadania"}, section="Pick up the quests"}, -- 11
      {t="A", q=4062, name="The Rise of the Machines", level=54, mapID=1427, x=82.1, y=39.2, zoneName="Searing Gorge", target={kind="npc", id=9079, name="Hierophant Theodora Mulvadania"}, section="Pick up the quests"}, -- 12
      {t="T", q=4062, name="The Rise of the Machines", level=54, mapID=1418, x=25.9, y=44.9, zoneName="Badlands", target={kind="npc", id=2921, name="Lotwil Veriatus"}, section="Pick up the quests"}, -- 13
      {t="A", q=4063, name="The Rise of the Machines", level=58, mapID=1418, x=25.9, y=44.9, zoneName="Badlands", target={kind="npc", id=2921, name="Lotwil Veriatus"}, section="Pick up the quests"}, -- 14
      {t="A", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Pick up the quests"}, -- 15
      {t="C", q=3906, name="Disharmony of Flame", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Kill Overmaster Pyron", section="Pick up the quests"}, -- 16
      {t="C", q=4081, name="KILL ON SIGHT: Dark Iron Dwarves", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Kill 15 Anvilrage Guardsman, Kill 10 Anvilrage Warden, Kill 5 Anvilrage Footman", section="Pick up the quests"}, -- 17
      {t="T", q=3906, name="Disharmony of Flame", level=52, mapID=1427, x=82.4, y=39.7, zoneName="Searing Gorge", target={kind="npc", id=9084, name="Thunderheart"}, section="Pick up the quests"}, -- 18
      {t="A", q=3907, name="Disharmony of Fire", level=56, mapID=1427, x=82.4, y=39.7, zoneName="Searing Gorge", target={kind="npc", id=9084, name="Thunderheart"}, section="Pick up the quests"}, -- 19
      {t="T", q=4081, name="KILL ON SIGHT: Dark Iron Dwarves", level=52, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Pick up the quests"}, -- 20
      {t="A", q=4082, name="KILL ON SIGHT: High Ranking Dark Iron Officials", level=54, mapID=1427, x=83.1, y=37.9, zoneName="Searing Gorge", target={kind="object", id=164868, name="KILL ON SIGHT"}, section="Pick up the quests"}, -- 21
      {t="C", q=4082, name="KILL ON SIGHT: High Ranking Dark Iron Officials", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Kill 10 Anvilrage Medic, Kill 10 Anvilrage Soldier, Kill 10 Anvilrage Officer", section="Pick up the quests"}, -- 22
      {t="T", q=4082, name="KILL ON SIGHT: High Ranking Dark Iron Officials", level=54, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Pick up the quests"}, -- 23
      {t="A", q=4122, name="Grark Lorkrub", level=58, mapID=1427, x=85.3, y=39, zoneName="Searing Gorge", target={kind="npc", id=9080, name="Lexlort"}, section="Pick up the quests"}, -- 24
      {t="T", q=4122, name="Grark Lorkrub", level=58, mapID=1428, x=40.2, y=34.2, zoneName="Burning Steppes", target={kind="npc", id=9520, name="Grark Lorkrub"}, section="Pick up the quests"}, -- 25
      {t="A", q=4121, name="Precarious Predicament", level=58, mapID=1428, x=40.2, y=34.2, zoneName="Burning Steppes", target={kind="npc", id=9520, name="Grark Lorkrub"}, section="Pick up the quests"}, -- 26
      {t="C", q=4121, name="Precarious Predicament", level=58, note="Get Thorium Shackles", section="Pick up the quests"}, -- 27
      {t="T", q=4121, name="Precarious Predicament", level=58, mapID=1427, x=85.3, y=39, zoneName="Searing Gorge", target={kind="npc", id=9080, name="Lexlort"}, section="Pick up the quests"}, -- 28
      {t="A", q=4132, name="Operation: Death to Angerforge", level=58, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Pick up the quests"}, -- 29
      {t="A", q=4324, name="Yuka Screwspigot", level=53, mapID=1446, x=67, y=24, zoneName="Tanaris", target={kind="npc", id=9706, name="Yorba Screwspigot"}, section="Pick up the quests"}, -- 30
      {t="A", q=97197, name="Fragment of the Firelands", level=55, foreverOnly=true, mapID=1412, x=33.3, y=22.5, zoneName="Mulgore", target={kind="npc", id=259119, name="Alaana Stormwalker"}, section="Pick up the quests"}, -- 31
      {t="D", dungeonName="Blackrock Depths", text="go in: 17 quests", mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Later: The Princess Saved? (after What Is Going On?), A Taste of Flame (after 10 quests from Divine Retribution), The Challenge (after 15 quests from An Earnest Proposition)", section="In Blackrock Depths"}, -- 32
      {t="C", q=3907, name="Disharmony of Fire", level=56, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Lord Incendius, Get Tablet of Kurniya", section="In Blackrock Depths"}, -- 33
      {t="T", q=3981, name="Commander Gor'shak", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9020, name="Commander Gor'shak"}, note="Inside Blackrock Depths - to Commander Gor'shak", section="In Blackrock Depths"}, -- 34
      {t="C", q=4001, name="What Is Going On?", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Kharan Mighthammer", section="In Blackrock Depths"}, -- 35
      {t="C", q=4003, name="The Royal Rescue", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Emperor Dagran Thaurissan", section="In Blackrock Depths"}, -- 36
      {t="T", q=4003, name="The Royal Rescue", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=8929, name="Princess Moira Bronzebeard"}, note="Inside Blackrock Depths - to Princess Moira Bronzebeard", section="In Blackrock Depths"}, -- 37
      {t="C", q=4063, name="The Rise of the Machines", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Head of Argelmach, Collect 10 Intact Elemental Core", section="In Blackrock Depths"}, -- 38
      {t="A", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=164869, name="Spectral Chalice"}, note="Inside Blackrock Depths - from Spectral Chalice", section="In Blackrock Depths"}, -- 39
      {t="C", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 2 Star Ruby, Collect 20 Gold Bar, Collect 10 Truesilver Bar", section="In Blackrock Depths"}, -- 40
      {t="T", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=164869, name="Spectral Chalice"}, note="Inside Blackrock Depths - to Spectral Chalice", section="In Blackrock Depths"}, -- 41
      {t="C", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get The Heart of the Mountain", section="In Blackrock Depths"}, -- 42
      {t="C", q=4132, name="Operation: Death to Angerforge", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill General Angerforge", section="In Blackrock Depths"}, -- 43
      {t="C", q=4134, name="Lost Thunderbrew Recipe", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Lost Thunderbrew Recipe", section="In Blackrock Depths"}, -- 44
      {t="C", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Ribbly's Head", section="In Blackrock Depths"}, -- 45
      {t="A", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9500, name="Mistress Nagmara"}, note="Inside Blackrock Depths - from Mistress Nagmara", section="In Blackrock Depths"}, -- 46
      {t="C", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 4 Gromsblood, Collect 10 Giant Silver Vein, Get Nagmara's Filled Vial", section="In Blackrock Depths"}, -- 47
      {t="T", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9500, name="Mistress Nagmara"}, note="Inside Blackrock Depths - to Mistress Nagmara", section="In Blackrock Depths"}, -- 48
      {t="C", q=7201, name="The Last Element", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 10 Essence of the Elements", section="In Blackrock Depths"}, -- 49
      {t="C", q=97197, name="Fragment of the Firelands", level=55, foreverOnly=true, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Fragment of the Firelands", section="In Blackrock Depths"}, -- 50
      {t="T", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Hand them in"}, -- 51
      {t="T", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=65.1, y=23.9, zoneName="Burning Steppes", target={kind="npc", id=9536, name="Maxwort Uberglint"}, section="Hand them in"}, -- 52
      {t="T", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Hand them in"}, -- 53
      {t="T", q=4324, name="Yuka Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Hand them in"}, -- 54
      {t="T", q=3907, name="Disharmony of Fire", level=56, mapID=1427, x=82.4, y=39.7, zoneName="Searing Gorge", target={kind="npc", id=9084, name="Thunderheart"}, section="Hand them in"}, -- 55
      {t="T", q=4133, name="Vivian Lagrave", level=55, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Hand them in"}, -- 56
      {t="T", q=4134, name="Lost Thunderbrew Recipe", level=55, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Hand them in"}, -- 57
      {t="T", q=7201, name="The Last Element", level=54, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Hand them in"}, -- 58
      {t="T", q=4132, name="Operation: Death to Angerforge", level=58, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Hand them in"}, -- 59
      {t="T", q=4063, name="The Rise of the Machines", level=58, mapID=1418, x=25.9, y=44.9, zoneName="Badlands", target={kind="npc", id=2921, name="Lotwil Veriatus"}, section="Hand them in"}, -- 60
      {t="T", q=4001, name="What Is Going On?", level=54, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Hand them in"}, -- 61
      {t="T", q=4002, name="The Eastern Kingdom", level=54, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Hand them in"}, -- 62
      {t="T", q=97197, name="Fragment of the Firelands", level=55, foreverOnly=true, mapID=1412, x=33.3, y=22.5, zoneName="Mulgore", target={kind="npc", id=259119, name="Alaana Stormwalker"}, section="Hand them in"}, -- 63
    },
  },
  ["dungeon:blackmaw"] = { kind="dungeon", dungeon="blackmaw", name="Blackmaw Hold", min=55, max=60, level=57, questIds={92069, 92343, 97198},
    steps = {
      {t="A", q=92346, name="Beneath Nordrassil", level=55, foreverOnly=true, mapID=1447, x=22.6, y=51.4, zoneName="Azshara", target={kind="npc", id=8587, name="Jediga"}, section="Pick up the quests"}, -- 1
      {t="A", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=42.4, y=42.6, zoneName="Azshara", target={kind="npc", id=8405, name="Ogtinc"}, section="Pick up the quests"}, -- 2
      {t="T", q=92346, name="Beneath Nordrassil", level=55, foreverOnly=true, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Pick up the quests"}, -- 3
      {t="A", q=92343, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Pick up the quests"}, -- 4
      {t="A", q=97198, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1412, x=33.4, y=22.6, zoneName="Mulgore", target={kind="npc", id=259118, name="Muln Earthfury"}, section="Pick up the quests"}, -- 5
      {t="D", dungeonName="Blackmaw Hold", text="go in: 3 quests", mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="A furbolg tunnel; the portal is at its far end, near the Winterspring border", section="In Blackmaw Hold"}, -- 6
      {t="C", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Get Claws of the Great Bear, Get Tusks of the Unbroken", section="In Blackmaw Hold"}, -- 7
      {t="C", q=92343, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Collect 10 Nordrassil Root Cap", section="In Blackmaw Hold"}, -- 8
      {t="C", q=97198, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Get Blackmaw Ritual Totem", section="In Blackmaw Hold"}, -- 9
      {t="T", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=42.4, y=42.6, zoneName="Azshara", target={kind="npc", id=8405, name="Ogtinc"}, section="Hand them in"}, -- 10
      {t="T", q=92343, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1456, x=75.7, y=31.6, zoneName="Thunder Bluff", target={kind="npc", id=5770, name="Nara Wildmane"}, section="Hand them in"}, -- 11
      {t="T", q=97198, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1412, x=33.4, y=22.6, zoneName="Mulgore", target={kind="npc", id=259118, name="Muln Earthfury"}, section="Hand them in"}, -- 12
    },
  },
  ["dungeon:brs"] = { kind="dungeon", dungeon="brs", name="Blackrock Spire", min=55, max=60, level=57, questIds={4724, 4729, 4735, 4742, 4768, 4769, 4788, 4862, 4866, 4867, 4903, 4907, 4974, 4981, 4982, 5047, 5127, 5160, 6569, 7761, 8995, 98325},
    steps = {
      {t="A", q=4769, name="Vivian Lagrave and the Darkstone Tablet", level=60, mapID=1458, x=50.2, y=67.9, zoneName="Undercity", target={kind="npc", id=5204, name="Apothecary Zinge"}, section="Pick up the quests"}, -- 1
      {t="A", q=4768, name="The Darkstone Tablet", level=60, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Pick up the quests"}, -- 2
      {t="A", q=98325, name="Blood and Thunder", level=60, foreverOnly=true, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Pick up the quests"}, -- 3
      {t="A", q=4724, name="The Pack Mistress", level=59, mapID=1427, x=85.4, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9081, name="Galamav the Marksman"}, section="Pick up the quests"}, -- 4
      {t="A", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Pick up the quests"}, -- 5
      {t="A", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Pick up the quests"}, -- 6
      {t="A", q=4866, name="Mother's Milk", level=60, mapID=1428, x=65, y=23.8, zoneName="Burning Steppes", target={kind="npc", id=9563, name="Ragged John"}, section="Pick up the quests"}, -- 7
      {t="A", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 8
      {t="C", q=4726, name="Broodling Essence", level=52, mapID=1428, x=61.1, y=31.2, zoneName="Burning Steppes", note="Collect 8 Broodling Essence", section="Pick up the quests"}, -- 9
      {t="T", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 10
      {t="A", q=4808, name="Felnok Steelspring", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 11
      {t="T", q=4808, name="Felnok Steelspring", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 12
      {t="A", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 13
      {t="A", q=4907, name="Tinkee Steamboil", level=60, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 14
      {t="C", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.2, y=41.7, zoneName="Winterspring", note="Collect 8 Uncracked Chillwind Horn", section="Pick up the quests"}, -- 15
      {t="T", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 16
      {t="A", q=4810, name="Return to Tinkee", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 17
      {t="A", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 18
      {t="C", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", note="Kill Lorax", classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 19
      {t="T", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 20
      {t="A", q=5127, name="The Demon Forge", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, section="Pick up the quests"}, -- 21
      {t="A", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1454, x=34.9, y=38.3, zoneName="Orgrimmar", target={kind="npc", id=16012, name="Mokvar"}, section="Pick up the quests"}, -- 22
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 23
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 24
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 25
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 26
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20.1, zoneName="Tanaris", note="Inside Zul'Farrak - Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="Pick up the quests"}, -- 27
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 28
      {t="A", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 29
      {t="T", q=4810, name="Return to Tinkee", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 30
      {t="A", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 31
      {t="T", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 32
      {t="A", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 33
      {t="C", q=4734, name="Egg Freezing", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 34
      {t="C", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Incendicite of Incendius, Get Ember of Emberseer, Get Ash of Asharell, Get Hallowed Brazier", section="Pick up the quests"}, -- 35
      {t="T", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 36
      {t="A", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 37
      {t="T", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 38
      {t="A", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 39
      {t="C", q=4787, name="The Ancient Egg", level=50, mapID=1417, x=81.3, y=26.2, zoneName="Arathi Highlands", note="Get Ancient Egg", section="Pick up the quests"}, -- 40
      {t="T", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 41
      {t="A", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 42
      {t="C", q=3528, name="The God Hakkar", level=53, note="Get Filled Egg of Hakkar", section="Pick up the quests"}, -- 43
      {t="T", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 44
      {t="A", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 45
      {t="C", q=8962, name="Components of Importance", level=60, mapID=1449, x=4.8, y=93.7, zoneName="Un'Goro Crater", note="Get Druidical Remains", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 46
      {t="C", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1423, x=63.4, y=7.8, zoneName="Eastern Plaguelands", note="Get Third Mosh'aru Tablet, Get Fourth Mosh'aru Tablet", section="Pick up the quests"}, -- 47
      {t="T", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 48
      {t="A", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 49
      {t="C", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Mor Grayhoof, Get Left Piece of Lord Valthalak's Amulet", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 50
      {t="T", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 51
      {t="A", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 52
      {t="T", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 53
      {t="A", q=4788, name="The Final Tablets", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 54
      {t="C", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1413, x=74.6, y=65.1, zoneName="The Barrens", note="Collect 20 Bloodkelp", section="Pick up the quests"}, -- 55
      {t="T", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 56
      {t="A", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 57
      {t="C", q=8985, name="More Components of Importance", level=60, mapID=1452, x=63.8, y=71.6, zoneName="Winterspring", note="Get Starbreeze Village Relic", classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 58
      {t="T", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 59
      {t="A", q=8989, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"paladin", "shaman", "druid"}, section="Pick up the quests"}, -- 60
      {t="C", q=8989, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Mor Grayhoof, Get Lord Valthalak's Amulet", classes={"paladin", "shaman", "druid"}, section="Pick up the quests"}, -- 61
      {t="T", q=8989, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"paladin", "shaman", "druid"}, section="Pick up the quests"}, -- 62
      {t="A", q=8994, name="Final Preparations", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 63
      {t="C", q=8994, name="Final Preparations", level=60, mapID=1428, x=33.2, y=26.7, zoneName="Burning Steppes", note="Collect 40 Blackrock Bracer, Get Flask of Supreme Power", section="Pick up the quests"}, -- 64
      {t="T", q=8994, name="Final Preparations", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 65
      {t="A", q=8995, name="Mea Culpa, Lord Valthalak", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 66
      {t="D", dungeonName="Blackrock Spire", text="go in: 22 quests", mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Later: Bijou's Reconnaissance Report (after Bijou's Belongings), Blood of the Black Dragon Champion (after 13 quests from Warlord's Command)", section="In Blackrock Spire"}, -- 67
      {t="C", q=4724, name="The Pack Mistress", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Halycon", section="In Blackrock Spire"}, -- 68
      {t="C", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Caged Worg Pup", section="In Blackrock Spire"}, -- 69
      {t="C", q=4735, name="Egg Collection", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Use Rookery Egg", section="In Blackrock Spire"}, -- 70
      {t="A", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire - from Scarshield Infiltrator", section="In Blackrock Spire"}, -- 71
      {t="C", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Gemstone of Spirestone, Get Gemstone of Smolderthorn, Get Gemstone of Bloodaxe, Get Unadorned Seal of Ascension", section="In Blackrock Spire"}, -- 72
      {t="T", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire - to Scarshield Infiltrator", section="In Blackrock Spire"}, -- 73
      {t="C", q=4768, name="The Darkstone Tablet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Darkstone Tablet", section="In Blackrock Spire"}, -- 74
      {t="C", q=4788, name="The Final Tablets", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Fifth Mosh'aru Tablet, Get Sixth Mosh'aru Tablet", section="In Blackrock Spire"}, -- 75
      {t="C", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Collect 15 Spire Spider Egg", section="In Blackrock Spire"}, -- 76
      {t="A", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10799, name="Warosh"}, note="Inside Blackrock Spire - from Warosh", section="In Blackrock Spire"}, -- 77
      {t="C", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Warosh's Mojo", section="In Blackrock Spire"}, -- 78
      {t="T", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10799, name="Warosh"}, note="Inside Blackrock Spire - to Warosh", section="In Blackrock Spire"}, -- 79
      {t="C", q=4903, name="Warlord's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Overlord Wyrmthalak, Kill Highlord Omokk, Kill War Master Voone, Get Important Blackrock Documents", section="In Blackrock Spire"}, -- 80
      {t="C", q=4974, name="For The Horde!", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Head of Rend Blackhand", section="In Blackrock Spire"}, -- 81
      {t="T", q=4981, name="Operative Bijou", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10257, name="Bijou"}, note="Inside Blackrock Spire - to Bijou", section="In Blackrock Spire"}, -- 82
      {t="C", q=4982, name="Bijou's Belongings", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Bijou's Belongings", section="In Blackrock Spire"}, -- 83
      {t="T", q=4982, name="Bijou's Belongings", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10257, name="Bijou"}, note="Inside Blackrock Spire - to Bijou", section="In Blackrock Spire"}, -- 84
      {t="A", q=5047, name="Finkle Einhorn, At Your Service!", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10776, name="Pip Quickwit"}, note="Inside Blackrock Spire - from Pip Quickwit", section="In Blackrock Spire"}, -- 85
      {t="C", q=5127, name="The Demon Forge", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Soul Stained Pike, Get Unforged Rune Covered Breastplate", section="In Blackrock Spire"}, -- 86
      {t="A", q=5160, name="The Matron Protectorate", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10740, name="Awbee"}, note="Inside Blackrock Spire - from Awbee", section="In Blackrock Spire"}, -- 87
      {t="C", q=6569, name="Oculus Illusions", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Collect 20 Black Dragonspawn Eye", section="In Blackrock Spire"}, -- 88
      {t="A", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="item", id=18987, name="Blackhand's Command"}, note="Starts from Blackhand's Command", section="In Blackrock Spire"}, -- 89
      {t="T", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=179880, name="Drakkisath's Brand"}, note="Inside Blackrock Spire - to Drakkisath's Brand", section="In Blackrock Spire"}, -- 90
      {t="C", q=8995, name="Mea Culpa, Lord Valthalak", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Lord Valthalak, Get Lord Valthalak's Amulet", section="In Blackrock Spire"}, -- 91
      {t="T", q=8995, name="Mea Culpa, Lord Valthalak", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=16073, name="Spirit of Lord Valthalak"}, note="Inside Blackrock Spire - to Spirit of Lord Valthalak", section="In Blackrock Spire"}, -- 92
      {t="T", q=4866, name="Mother's Milk", level=60, mapID=1428, x=65, y=23.8, zoneName="Burning Steppes", target={kind="npc", id=9563, name="Ragged John"}, section="Hand them in"}, -- 93
      {t="T", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Hand them in"}, -- 94
      {t="T", q=4907, name="Tinkee Steamboil", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Hand them in"}, -- 95
      {t="T", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Hand them in"}, -- 96
      {t="T", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Hand them in"}, -- 97
      {t="T", q=4724, name="The Pack Mistress", level=59, mapID=1427, x=85.4, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9081, name="Galamav the Marksman"}, section="Hand them in"}, -- 98
      {t="T", q=4903, name="Warlord's Command", level=60, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Hand them in"}, -- 99
      {t="T", q=98325, name="Blood and Thunder", level=60, foreverOnly=true, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Hand them in"}, -- 100
      {t="T", q=4768, name="The Darkstone Tablet", level=60, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Hand them in"}, -- 101
      {t="T", q=4769, name="Vivian Lagrave and the Darkstone Tablet", level=60, mapID=1427, x=82, y=39.1, zoneName="Searing Gorge", target={kind="npc", id=9078, name="Shadowmage Vivian Lagrave"}, section="Hand them in"}, -- 102
      {t="T", q=6569, name="Oculus Illusions", level=60, mapID=1422, x=50.8, y=77.8, zoneName="Western Plaguelands", target={kind="npc", id=11872, name="Myranda the Hag"}, section="Hand them in"}, -- 103
      {t="T", q=4788, name="The Final Tablets", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Hand them in"}, -- 104
      {t="T", q=4974, name="For The Horde!", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Hand them in"}, -- 105
      {t="T", q=5127, name="The Demon Forge", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, section="Hand them in"}, -- 106
      {t="T", q=5160, name="The Matron Protectorate", level=60, mapID=1452, x=54.5, y=51.2, zoneName="Winterspring", target={kind="npc", id=10929, name="Haleh"}, section="Hand them in"}, -- 107
      {t="T", q=5047, name="Finkle Einhorn, At Your Service!", level=60, mapID=1452, x=61, y=38.8, zoneName="Winterspring", target={kind="npc", id=10637, name="Malyfous Darkhammer"}, section="Hand them in"}, -- 108
    },
  },
  ["dungeon:diremaul"] = { kind="dungeon", dungeon="diremaul", name="Dire Maul", min=55, max=60, level=57, questIds={5518, 5525, 5528, 7441, 7461, 7463, 7481, 7489, 7492, 7498, 7499, 7500, 7501, 7502, 7503, 7504, 7505, 7506, 7507, 7703, 8948, 8949, 8967, 8990},
    steps = {
      {t="A", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1454, x=34.9, y=38.3, zoneName="Orgrimmar", target={kind="npc", id=16012, name="Mokvar"}, section="Pick up the quests"}, -- 1
      {t="A", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=76.9, y=37.3, zoneName="Feralas", target={kind="npc", id=14355, name="Azj'Tordin"}, section="Pick up the quests"}, -- 2
      {t="A", q=7489, name="Lethtendris's Web", level=57, mapID=1444, x=76.2, y=43.8, zoneName="Feralas", target={kind="npc", id=7776, name="Talo Thornhoof"}, section="Pick up the quests"}, -- 3
      {t="A", q=7481, name="Elven Legends", level=60, mapID=1444, x=74.4, y=44, zoneName="Feralas", target={kind="npc", id=14373, name="Sage Korolusk"}, section="Pick up the quests"}, -- 4
      {t="A", q=7492, name="Camp Mojache", level=57, mapID=1458, x=63.9, y=44, zoneName="Undercity", target={kind="npc", id=10879, name="Harbinger Balthazad"}, section="Pick up the quests"}, -- 5
      {t="T", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 6
      {t="A", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 7
      {t="A", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 8
      {t="C", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Incendicite of Incendius, Get Ember of Emberseer, Get Ash of Asharell, Get Hallowed Brazier", section="Pick up the quests"}, -- 9
      {t="C", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Mor Grayhoof, Get Left Piece of Lord Valthalak's Amulet", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 10
      {t="T", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 11
      {t="A", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 12
      {t="T", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 13
      {t="A", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 14
      {t="C", q=8962, name="Components of Importance", level=60, mapID=1449, x=4.8, y=93.7, zoneName="Un'Goro Crater", note="Get Druidical Remains", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 15
      {t="C", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1413, x=74.6, y=65.1, zoneName="The Barrens", note="Collect 20 Bloodkelp", section="Pick up the quests"}, -- 16
      {t="T", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 17
      {t="A", q=8967, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warlock", "druid"}, section="Pick up the quests"}, -- 18
      {t="T", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 19
      {t="A", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 20
      {t="C", q=8985, name="More Components of Importance", level=60, mapID=1452, x=63.8, y=71.6, zoneName="Winterspring", note="Get Starbreeze Village Relic", classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 21
      {t="T", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 22
      {t="A", q=8990, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 23
      {t="D", dungeonName="Dire Maul", text="go in: 24 quests", mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="Later: The Forging of Quel'Serrar (after Foror's Compendium), The Treasure of the Shen'dralar (after The Madness Within), The Instigator's Enchantment (after 14 quests from An Earnest Proposition)", section="In Dire Maul"}, -- 24
      {t="A", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - from Knot Thimblejack", section="In Dire Maul"}, -- 25
      {t="C", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Collect 4 Bolt of Runecloth, Collect 8 Rugged Leather, Collect 2 Rune Thread, Get Ogre Tannin", section="In Dire Maul"}, -- 26
      {t="T", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - to Knot Thimblejack", section="In Dire Maul"}, -- 27
      {t="A", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - from Knot Thimblejack", section="In Dire Maul"}, -- 28
      {t="C", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Gordok Shackle Key", section="In Dire Maul"}, -- 29
      {t="T", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - to Knot Thimblejack", section="In Dire Maul"}, -- 30
      {t="A", q=5528, name="The Gordok Taste Test", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14322, name="Stomper Kreeg"}, note="Inside Dire Maul - from Stomper Kreeg", section="In Dire Maul"}, -- 31
      {t="T", q=5528, name="The Gordok Taste Test", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14322, name="Stomper Kreeg"}, note="Inside Dire Maul - to Stomper Kreeg", section="In Dire Maul"}, -- 32
      {t="C", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Book of Incantations", section="In Dire Maul"}, -- 33
      {t="C", q=7461, name="The Madness Within", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Kill Immol'thar, Kill Prince Tortheldrin", section="In Dire Maul"}, -- 34
      {t="T", q=7461, name="The Madness Within", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14358, name="Shen'dralar Ancient"}, note="Inside Dire Maul - to Shen'dralar Ancient", section="In Dire Maul"}, -- 35
      {t="A", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - from Lorekeeper Lydros", races={"orc", "undead", "troll"}, classes={"mage"}, section="In Dire Maul"}, -- 36
      {t="C", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Hydrospawn Essence", races={"orc", "undead", "troll"}, classes={"mage"}, section="In Dire Maul"}, -- 37
      {t="T", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - to Lorekeeper Lydros", races={"orc", "undead", "troll"}, classes={"mage"}, section="In Dire Maul"}, -- 38
      {t="C", q=7481, name="Elven Legends", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Use Skeletal Remains of Telmius Dreamseeker", section="In Dire Maul"}, -- 39
      {t="C", q=7489, name="Lethtendris's Web", level=57, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Lethtendris's Web", section="In Dire Maul"}, -- 40
      {t="A", q=7498, name="Garona: A Study on Stealth and Treachery", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18356, name="Garona: A Study on Stealth and Treachery"}, note="Starts from Garona: A Study on Stealth and Treachery", races={"orc", "undead", "troll", "skyborne"}, classes={"rogue"}, section="In Dire Maul"}, -- 41
      {t="T", q=7498, name="Garona: A Study on Stealth and Treachery", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", races={"orc", "undead", "troll", "skyborne"}, classes={"rogue"}, section="In Dire Maul"}, -- 42
      {t="A", q=7499, name="Codex of Defense", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18357, name="Codex of Defense"}, note="Starts from Codex of Defense", classes={"warrior"}, section="In Dire Maul"}, -- 43
      {t="T", q=7499, name="Codex of Defense", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", classes={"warrior"}, section="In Dire Maul"}, -- 44
      {t="A", q=7500, name="The Arcanist's Cookbook", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18358, name="The Arcanist's Cookbook"}, note="Starts from The Arcanist's Cookbook", races={"orc", "undead", "troll"}, classes={"mage"}, section="In Dire Maul"}, -- 45
      {t="T", q=7500, name="The Arcanist's Cookbook", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", races={"orc", "undead", "troll"}, classes={"mage"}, section="In Dire Maul"}, -- 46
      {t="A", q=7501, name="The Light and How To Swing It", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18359, name="The Light and How to Swing It"}, note="Starts from The Light and How to Swing It", races={"undead"}, classes={"paladin"}, section="In Dire Maul"}, -- 47
      {t="T", q=7501, name="The Light and How To Swing It", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"undead"}, classes={"paladin"}, section="In Dire Maul"}, -- 48
      {t="A", q=7502, name="Harnessing Shadows", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18360, name="Harnessing Shadows"}, note="Starts from Harnessing Shadows", races={"orc", "undead", "troll"}, classes={"warlock"}, section="In Dire Maul"}, -- 49
      {t="T", q=7502, name="Harnessing Shadows", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"orc", "undead", "troll"}, classes={"warlock"}, section="In Dire Maul"}, -- 50
      {t="A", q=7503, name="The Greatest Race of Hunters", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18361, name="The Greatest Race of Hunters"}, note="Starts from The Greatest Race of Hunters", races={"orc", "tauren", "troll", "skyborne"}, classes={"hunter"}, section="In Dire Maul"}, -- 51
      {t="T", q=7503, name="The Greatest Race of Hunters", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"orc", "tauren", "troll", "skyborne"}, classes={"hunter"}, section="In Dire Maul"}, -- 52
      {t="A", q=7504, name="Holy Bologna: What the Light Won't Tell You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18362, name="Holy Bologna: What the Light Won't Tell You"}, note="Starts from Holy Bologna: What the Light Won't Tell You", races={"undead", "troll"}, classes={"priest"}, section="In Dire Maul"}, -- 53
      {t="T", q=7504, name="Holy Bologna: What the Light Won't Tell You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"undead", "troll"}, classes={"priest"}, section="In Dire Maul"}, -- 54
      {t="A", q=7505, name="Frost Shock and You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18363, name="Frost Shock and You"}, note="Starts from Frost Shock and You", races={"orc", "tauren", "troll", "skyborne"}, classes={"shaman"}, section="In Dire Maul"}, -- 55
      {t="T", q=7505, name="Frost Shock and You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"orc", "tauren", "troll", "skyborne"}, classes={"shaman"}, section="In Dire Maul"}, -- 56
      {t="A", q=7506, name="The Emerald Dream...", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18364, name="The Emerald Dream"}, note="Starts from The Emerald Dream", races={"tauren", "skyborne"}, classes={"druid"}, section="In Dire Maul"}, -- 57
      {t="T", q=7506, name="The Emerald Dream...", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"tauren", "skyborne"}, classes={"druid"}, section="In Dire Maul"}, -- 58
      {t="T", q=7507, name="Foror's Compendium", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - to Lorekeeper Lydros", classes={"warrior", "paladin"}, section="In Dire Maul"}, -- 59
      {t="A", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14325, name="Captain Kromcrush"}, note="Inside Dire Maul - from Captain Kromcrush", section="In Dire Maul"}, -- 60
      {t="C", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Gauntlet of Gordok Might", section="In Dire Maul"}, -- 61
      {t="T", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14325, name="Captain Kromcrush"}, note="Inside Dire Maul - to Captain Kromcrush", section="In Dire Maul"}, -- 62
      {t="T", q=8948, name="Anthion's Old Friend", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=16032, name="Falrin Treeshaper"}, note="Inside Dire Maul - to Falrin Treeshaper", section="In Dire Maul"}, -- 63
      {t="C", q=8949, name="Falrin's Vendetta", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Collect 25 Ogre Warbeads", section="In Dire Maul"}, -- 64
      {t="T", q=8949, name="Falrin's Vendetta", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=16032, name="Falrin Treeshaper"}, note="Inside Dire Maul - to Falrin Treeshaper", section="In Dire Maul"}, -- 65
      {t="C", q=8967, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Kill Isalien, Get Left Piece of Lord Valthalak's Amulet", classes={"warlock", "druid"}, section="In Dire Maul"}, -- 66
      {t="C", q=8990, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Kill Isalien, Get Lord Valthalak's Amulet", classes={"warrior", "rogue"}, section="In Dire Maul"}, -- 67
      {t="T", q=7481, name="Elven Legends", level=60, mapID=1444, x=74.4, y=44, zoneName="Feralas", target={kind="npc", id=14373, name="Sage Korolusk"}, section="Hand them in"}, -- 68
      {t="T", q=7489, name="Lethtendris's Web", level=57, mapID=1444, x=76.2, y=43.8, zoneName="Feralas", target={kind="npc", id=7776, name="Talo Thornhoof"}, section="Hand them in"}, -- 69
      {t="T", q=7492, name="Camp Mojache", level=57, mapID=1444, x=76.2, y=43.8, zoneName="Feralas", target={kind="npc", id=7776, name="Talo Thornhoof"}, section="Hand them in"}, -- 70
      {t="T", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=76.9, y=37.3, zoneName="Feralas", target={kind="npc", id=14355, name="Azj'Tordin"}, section="Hand them in"}, -- 71
      {t="T", q=8967, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warlock", "druid"}, section="Hand them in"}, -- 72
      {t="T", q=8990, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Hand them in"}, -- 73
    },
  },
  ["dungeon:scholo"] = { kind="dungeon", dungeon="scholo", name="Scholomance", min=58, max=60, level=59, questIds={4771, 5341, 5382, 5384, 5515, 5529, 8969, 8992},
    steps = {
      {t="A", q=5341, name="Barov Family Fortune", level=60, mapID=1422, x=26.4, y=58.8, zoneName="Western Plaguelands", target={kind="npc", id=11022, name="Alexi Barov"}, section="Pick up the quests"}, -- 1
      {t="A", q=5529, name="Plagued Hatchlings", level=58, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 2
      {t="A", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 3
      {t="C", q=4726, name="Broodling Essence", level=52, mapID=1428, x=61.1, y=31.2, zoneName="Burning Steppes", note="Collect 8 Broodling Essence", section="Pick up the quests"}, -- 4
      {t="T", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 5
      {t="A", q=4808, name="Felnok Steelspring", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 6
      {t="A", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 7
      {t="C", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Mor Grayhoof, Get Left Piece of Lord Valthalak's Amulet", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 8
      {t="T", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 9
      {t="A", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 10
      {t="T", q=4808, name="Felnok Steelspring", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 11
      {t="A", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 12
      {t="C", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.2, y=41.7, zoneName="Winterspring", note="Collect 8 Uncracked Chillwind Horn", section="Pick up the quests"}, -- 13
      {t="T", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 14
      {t="A", q=4810, name="Return to Tinkee", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 15
      {t="A", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1454, x=34.9, y=38.3, zoneName="Orgrimmar", target={kind="npc", id=16012, name="Mokvar"}, section="Pick up the quests"}, -- 16
      {t="C", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1413, x=74.6, y=65.1, zoneName="The Barrens", note="Collect 20 Bloodkelp", section="Pick up the quests"}, -- 17
      {t="T", q=4810, name="Return to Tinkee", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 18
      {t="A", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 19
      {t="T", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 20
      {t="A", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 21
      {t="T", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 22
      {t="A", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 23
      {t="C", q=4734, name="Egg Freezing", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 24
      {t="C", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Incendicite of Incendius, Get Ember of Emberseer, Get Ash of Asharell, Get Hallowed Brazier", section="Pick up the quests"}, -- 25
      {t="T", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 26
      {t="A", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 27
      {t="T", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 28
      {t="A", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 29
      {t="C", q=4735, name="Egg Collection", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 30
      {t="T", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 31
      {t="A", q=5522, name="Leonid Barthalomew", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 32
      {t="T", q=5522, name="Leonid Barthalomew", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 33
      {t="A", q=5531, name="Betina Bigglezink", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 34
      {t="T", q=5531, name="Betina Bigglezink", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 35
      {t="A", q=4771, name="Dawn's Gambit", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 36
      {t="C", q=8962, name="Components of Importance", level=60, mapID=1449, x=4.8, y=93.7, zoneName="Un'Goro Crater", note="Get Druidical Remains", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 37
      {t="C", q=8985, name="More Components of Importance", level=60, mapID=1452, x=63.8, y=71.6, zoneName="Winterspring", note="Get Starbreeze Village Relic", classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 38
      {t="T", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 39
      {t="A", q=8969, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"paladin", "priest", "shaman"}, section="Pick up the quests"}, -- 40
      {t="T", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 41
      {t="A", q=8992, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"hunter", "warlock"}, section="Pick up the quests"}, -- 42
      {t="D", dungeonName="Scholomance", text="go in: 8 quests", mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="Later: The Lich, Ras Frostwhisper (after 9 quests from Krastinov's Bag of Horrors)", section="In Scholomance"}, -- 43
      {t="C", q=4771, name="Dawn's Gambit", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Vectus", section="In Scholomance"}, -- 44
      {t="C", q=5341, name="Barov Family Fortune", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Get The Deed to Brill, Get The Deed to Caer Darrow, Get The Deed to Southshore, Get The Deed to Tarren Mill", section="In Scholomance"}, -- 45
      {t="C", q=5382, name="Doctor Theolen Krastinov, the Butcher", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Doctor Theolen Krastinov, Use Remains of Eva Sarkhoff, Use Remains of Lucien Sarkhoff", section="In Scholomance"}, -- 46
      {t="C", q=5515, name="Krastinov's Bag of Horrors", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Get Krastinov's Bag of Horrors", section="In Scholomance"}, -- 47
      {t="C", q=5384, name="Kirtonos the Herald", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Kirtonos the Herald", section="In Scholomance"}, -- 48
      {t="C", q=5529, name="Plagued Hatchlings", level=58, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill 20 Plagued Hatchling", section="In Scholomance"}, -- 49
      {t="C", q=8969, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Kormok, Get Left Piece of Lord Valthalak's Amulet", classes={"paladin", "priest", "shaman"}, section="In Scholomance"}, -- 50
      {t="C", q=8992, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Kormok, Get Lord Valthalak's Amulet", classes={"hunter", "warlock"}, section="In Scholomance"}, -- 51
      {t="T", q=5382, name="Doctor Theolen Krastinov, the Butcher", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 52
      {t="T", q=5515, name="Krastinov's Bag of Horrors", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 53
      {t="T", q=5384, name="Kirtonos the Herald", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 54
      {t="T", q=5341, name="Barov Family Fortune", level=60, mapID=1422, x=26.4, y=58.8, zoneName="Western Plaguelands", target={kind="npc", id=11022, name="Alexi Barov"}, section="Hand them in"}, -- 55
      {t="T", q=4771, name="Dawn's Gambit", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 56
      {t="T", q=5529, name="Plagued Hatchlings", level=58, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 57
      {t="T", q=8969, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"paladin", "priest", "shaman"}, section="Hand them in"}, -- 58
      {t="T", q=8992, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"hunter", "warlock"}, section="Hand them in"}, -- 59
    },
  },
  ["dungeon:strat"] = { kind="dungeon", dungeon="strat", name="Stratholme", min=58, max=60, level=59, questIds={5125, 5213, 5214, 5243, 5251, 5262, 5282, 5848, 6163, 8968, 8991},
    steps = {
      {t="A", q=5542, name="Demon Dogs", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 1
      {t="C", q=5542, name="Demon Dogs", level=56, mapID=1422, x=66.1, y=23.8, zoneName="Western Plaguelands", note="Kill 20 Plaguehound Runt, Kill 5 Plaguehound, Kill 5 Frenzied Plaguehound", section="Pick up the quests"}, -- 2
      {t="T", q=5542, name="Demon Dogs", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 3
      {t="A", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 4
      {t="C", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=74.8, y=42.2, zoneName="Western Plaguelands", note="Kill 30 Plaguebat", section="Pick up the quests"}, -- 5
      {t="A", q=6022, name="To Kill With Purpose", level=58, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 6
      {t="C", q=6022, name="To Kill With Purpose", level=58, note="Get Coagulated Rot", section="Pick up the quests"}, -- 7
      {t="T", q=6022, name="To Kill With Purpose", level=58, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 8
      {t="A", q=6042, name="Un-Life's Little Annoyances", level=58, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 9
      {t="C", q=6042, name="Un-Life's Little Annoyances", level=58, mapID=1423, x=38.7, y=57.1, zoneName="Eastern Plaguelands", note="Kill 20 Noxious Plaguebat, Kill 10 Monstrous Plaguebat", section="Pick up the quests"}, -- 10
      {t="T", q=6042, name="Un-Life's Little Annoyances", level=58, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 11
      {t="A", q=6133, name="The Ranger Lord's Behest", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 12
      {t="T", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 13
      {t="A", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 14
      {t="C", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=66.6, y=22.9, zoneName="Western Plaguelands", note="Collect 15 Slab of Carrion Worm Meat", section="Pick up the quests"}, -- 15
      {t="T", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 16
      {t="A", q=5742, name="Redemption", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 17
      {t="T", q=5742, name="Redemption", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 18
      {t="A", q=5781, name="Of Forgotten Memories", level=57, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 19
      {t="C", q=5781, name="Of Forgotten Memories", level=57, mapID=1423, x=23.9, y=74.2, zoneName="Eastern Plaguelands", note="Get Taelan's Hammer", section="Pick up the quests"}, -- 20
      {t="T", q=5781, name="Of Forgotten Memories", level=57, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 21
      {t="A", q=5845, name="Of Lost Honor", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 22
      {t="C", q=6133, name="The Ranger Lord's Behest", level=60, mapID=1423, x=44.7, y=15.3, zoneName="Eastern Plaguelands", note="Kill 8 Pathstrider, Kill 8 Ranger, Kill 8 Woodsman, Get Quel'Thalas Registry", section="Pick up the quests"}, -- 23
      {t="C", q=5845, name="Of Lost Honor", level=58, mapID=1423, x=62.5, y=26.8, zoneName="Eastern Plaguelands", note="Get Symbol of Lost Honor", section="Pick up the quests"}, -- 24
      {t="A", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=70.9, y=48.4, zoneName="Eastern Plaguelands", target={kind="npc", id=11033, name="Smokey LaRue"}, section="Pick up the quests"}, -- 25
      {t="A", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 26
      {t="A", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 27
      {t="A", q=5281, name="The Restless Souls", level=60, mapID=1423, x=69.9, y=53.7, zoneName="Eastern Plaguelands", target={kind="npc", id=11038, name="Caretaker Alen"}, section="Pick up the quests"}, -- 28
      {t="T", q=6133, name="The Ranger Lord's Behest", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 29
      {t="A", q=6135, name="Duskwing, Oh How I Hate Thee...", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 30
      {t="C", q=6135, name="Duskwing, Oh How I Hate Thee...", level=60, mapID=1423, x=26.1, y=59, zoneName="Eastern Plaguelands", note="Get Patch of Duskwing's Fur", section="Pick up the quests"}, -- 31
      {t="T", q=6135, name="Duskwing, Oh How I Hate Thee...", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 32
      {t="A", q=6136, name="The Corpulent One", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 33
      {t="T", q=5845, name="Of Lost Honor", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 34
      {t="A", q=5846, name="Of Love and Family", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 35
      {t="T", q=5281, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Pick up the quests"}, -- 36
      {t="A", q=5282, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Pick up the quests"}, -- 37
      {t="C", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=26.5, y=10.4, zoneName="Eastern Plaguelands", note="Inside Stratholme - Collect 10 Plagued Flesh Sample", section="Pick up the quests"}, -- 38
      {t="C", q=6136, name="The Corpulent One", level=60, mapID=1423, x=47.7, y=24.9, zoneName="Eastern Plaguelands", note="Kill Borelgore", section="Pick up the quests"}, -- 39
      {t="T", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 40
      {t="A", q=5213, name="The Active Agent", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 41
      {t="T", q=6136, name="The Corpulent One", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 42
      {t="A", q=6163, name="Ramstein", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Pick up the quests"}, -- 43
      {t="T", q=5846, name="Of Love and Family", level=58, mapID=1422, x=65.8, y=75.4, zoneName="Western Plaguelands", target={kind="npc", id=11936, name="Artist Renfray"}, section="Pick up the quests"}, -- 44
      {t="A", q=5848, name="Of Love and Family", level=60, mapID=1422, x=65.8, y=75.4, zoneName="Western Plaguelands", target={kind="npc", id=11936, name="Artist Renfray"}, section="Pick up the quests"}, -- 45
      {t="A", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 46
      {t="C", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Mor Grayhoof, Get Left Piece of Lord Valthalak's Amulet", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 47
      {t="T", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 48
      {t="A", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 49
      {t="A", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1454, x=34.9, y=38.3, zoneName="Orgrimmar", target={kind="npc", id=16012, name="Mokvar"}, section="Pick up the quests"}, -- 50
      {t="C", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1413, x=74.6, y=65.1, zoneName="The Barrens", note="Collect 20 Bloodkelp", section="Pick up the quests"}, -- 51
      {t="T", q=9032, name="Bodley's Unfortunate Fate", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 52
      {t="A", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 53
      {t="T", q=8970, name="I See Alcaz Island In Your Future...", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 54
      {t="A", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 55
      {t="C", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Incendicite of Incendius, Get Ember of Emberseer, Get Ash of Asharell, Get Hallowed Brazier", section="Pick up the quests"}, -- 56
      {t="T", q=8961, name="Three Kings of Flame", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, section="Pick up the quests"}, -- 57
      {t="A", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 58
      {t="C", q=8962, name="Components of Importance", level=60, mapID=1449, x=4.8, y=93.7, zoneName="Un'Goro Crater", note="Get Druidical Remains", classes={"warrior", "mage"}, section="Pick up the quests"}, -- 59
      {t="C", q=8985, name="More Components of Importance", level=60, mapID=1452, x=63.8, y=71.6, zoneName="Winterspring", note="Get Starbreeze Village Relic", classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 60
      {t="T", q=8962, name="Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Pick up the quests"}, -- 61
      {t="A", q=8968, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"hunter", "rogue"}, section="Pick up the quests"}, -- 62
      {t="T", q=8985, name="More Components of Importance", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "rogue"}, section="Pick up the quests"}, -- 63
      {t="A", q=8991, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, races={"orc", "undead", "troll"}, classes={"priest", "mage"}, section="Pick up the quests"}, -- 64
      {t="D", dungeonName="Stratholme", text="go in: 11 quests", mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="Main gate\nLater: Above and Beyond (after The Truth Comes Crashing Down), Menethil's Gift (after Krastinov's Bag of Horrors), Dead Man's Plea (after 9 quests from An Earnest Proposition)", section="In Stratholme"}, -- 65
      {t="A", q=5125, name="Aurius' Reckoning", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", target={kind="npc", id=10917, name="Aurius"}, note="Inside Stratholme - from Aurius", section="In Stratholme"}, -- 66
      {t="T", q=5125, name="Aurius' Reckoning", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", target={kind="npc", id=10917, name="Aurius"}, note="Inside Stratholme - to Aurius", section="In Stratholme"}, -- 67
      {t="C", q=5213, name="The Active Agent", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Scourge Data", section="In Stratholme"}, -- 68
      {t="C", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Grimm's Premium Tobacco", section="In Stratholme"}, -- 69
      {t="C", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Collect 5 Stratholme Holy Water", section="In Stratholme"}, -- 70
      {t="C", q=5251, name="The Archivist", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill Archivist Galford, Use Scarlet Archive", section="In Stratholme"}, -- 71
      {t="C", q=5282, name="The Restless Souls", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill 15 Restless Soul", section="In Stratholme"}, -- 72
      {t="C", q=5848, name="Of Love and Family", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Of Love and Family", section="In Stratholme"}, -- 73
      {t="C", q=6163, name="Ramstein", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Head of Ramstein the Gorger", section="In Stratholme"}, -- 74
      {t="C", q=8968, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill Jarien, Kill Sothos, Get Left Piece of Lord Valthalak's Amulet", classes={"hunter", "rogue"}, section="In Stratholme"}, -- 75
      {t="C", q=8991, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill Jarien, Kill Sothos, Get Lord Valthalak's Amulet", races={"orc", "undead", "troll"}, classes={"priest", "mage"}, section="In Stratholme"}, -- 76
      {t="T", q=5282, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Hand them in"}, -- 77
      {t="T", q=5848, name="Of Love and Family", level=60, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Hand them in"}, -- 78
      {t="T", q=6163, name="Ramstein", level=60, mapID=1423, x=22.2, y=63.5, zoneName="Eastern Plaguelands", target={kind="npc", id=11878, name="Nathanos Blightcaller"}, section="Hand them in"}, -- 79
      {t="T", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=70.9, y=48.4, zoneName="Eastern Plaguelands", target={kind="npc", id=11033, name="Smokey LaRue"}, section="Hand them in"}, -- 80
      {t="T", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Hand them in"}, -- 81
      {t="T", q=5213, name="The Active Agent", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 82
      {t="T", q=5251, name="The Archivist", level=60, mapID=1423, x=71.6, y=50.1, zoneName="Eastern Plaguelands", target={kind="npc", id=11039, name="Duke Nicholas Zverenhoff"}, section="Hand them in"}, -- 83
      {t="T", q=5262, name="The Truth Comes Crashing Down", level=60, mapID=1423, x=71.6, y=50.1, zoneName="Eastern Plaguelands", target={kind="npc", id=11039, name="Duke Nicholas Zverenhoff"}, section="Hand them in"}, -- 84
      {t="T", q=8968, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"hunter", "rogue"}, section="Hand them in"}, -- 85
      {t="T", q=8991, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, races={"orc", "undead", "troll"}, classes={"priest", "mage"}, section="Hand them in"}, -- 86
    },
  },
  ["attune:mara"] = { kind="attune", name="Scepter of Celebras", desc="A shortcut into Maraudon's inner halls", level=41, questIds={7046},
    steps = {
      {t="A", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=31.9, y=63.8, zoneName="Desolace", target={kind="npc", id=13697, name="Cavindra"}, section="Scepter of Celebras"}, -- 1
      {t="C", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="Inside Maraudon - Get Celebrian Diamond, Get Celebrian Rod", section="Scepter of Celebras"}, -- 2
      {t="T", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon", section="Scepter of Celebras"}, -- 3
      {t="A", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon", section="Scepter of Celebras"}, -- 4
      {t="C", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="Inside Maraudon - Use Incantation of Celebras", section="Scepter of Celebras"}, -- 5
      {t="T", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon", section="Scepter of Celebras"}, -- 6
    },
  },
  ["attune:brd"] = { kind="attune", name="Shadowforge Key", desc="Blackrock Depths' back door, and the way to the Dark Iron dwarves", level=48, questIds={3802},
    steps = {
      {t="A", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Shadowforge Key"}, -- 1
      {t="T", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Shadowforge Key"}, -- 2
      {t="A", q=3802, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Shadowforge Key"}, -- 3
      {t="C", q=3802, name="Dark Iron Legacy", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Ironfel", section="Shadowforge Key"}, -- 4
      {t="T", q=3802, name="Dark Iron Legacy", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=164689, name="Monument of Franclorn Forgewright"}, note="Inside Blackrock Depths", section="Shadowforge Key"}, -- 5
    },
  },
  ["attune:scholo"] = { kind="attune", name="Skeleton Key", desc="The key to Scholomance", level=50, questIds={5511},
    steps = {
      {t="A", q=5096, name="Scarlet Diversions", level=53, mapID=1422, x=26.5, y=56, zoneName="Western Plaguelands", target={kind="npc", id=10837, name="High Executor Derrington"}, section="Skeleton Key"}, -- 1
      {t="T", q=5096, name="Scarlet Diversions", level=53, mapID=1422, x=26.5, y=56, zoneName="Western Plaguelands", target={kind="npc", id=10837, name="High Executor Derrington"}, section="Skeleton Key"}, -- 2
      {t="A", q=5098, name="All Along the Watchtowers", level=56, mapID=1422, x=26.5, y=56, zoneName="Western Plaguelands", target={kind="npc", id=10837, name="High Executor Derrington"}, section="Skeleton Key"}, -- 3
      {t="C", q=5098, name="All Along the Watchtowers", level=56, mapID=1422, x=40.1, y=71.6, zoneName="Western Plaguelands", note="Kill Andorhal Tower One, Kill Andorhal Tower Two, Kill Andorhal Tower Three, Kill Andorhal Tower Four", section="Skeleton Key"}, -- 4
      {t="T", q=5098, name="All Along the Watchtowers", level=56, mapID=1422, x=26.5, y=56, zoneName="Western Plaguelands", target={kind="npc", id=10837, name="High Executor Derrington"}, section="Skeleton Key"}, -- 5
      {t="A", q=838, name="Scholomance", level=55, mapID=1422, x=26.5, y=56, zoneName="Western Plaguelands", target={kind="npc", id=10837, name="High Executor Derrington"}, section="Skeleton Key"}, -- 6
      {t="T", q=838, name="Scholomance", level=55, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 7
      {t="A", q=964, name="Skeletal Fragments", level=57, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 8
      {t="C", q=964, name="Skeletal Fragments", level=57, mapID=1422, x=35.6, y=56.5, zoneName="Western Plaguelands", note="Collect 15 Skeletal Fragments", section="Skeleton Key"}, -- 9
      {t="T", q=964, name="Skeletal Fragments", level=57, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 10
      {t="A", q=5514, name="Mold Rhymes With...", level=57, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 11
      {t="T", q=5514, name="Mold Rhymes With...", level=57, mapID=1446, x=51.5, y=28.8, zoneName="Tanaris", target={kind="npc", id=5411, name="Krinkle Goodsteel"}, section="Skeleton Key"}, -- 12
      {t="A", q=5802, name="Fire Plume Forged", level=57, mapID=1446, x=51.5, y=28.8, zoneName="Tanaris", target={kind="npc", id=5411, name="Krinkle Goodsteel"}, section="Skeleton Key"}, -- 13
      {t="C", q=5802, name="Fire Plume Forged", level=57, mapID=1449, x=48.9, y=47, zoneName="Un'Goro Crater", note="Get Unfinished Skeleton Key", section="Skeleton Key"}, -- 14
      {t="T", q=5802, name="Fire Plume Forged", level=57, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 15
      {t="A", q=5804, name="Araj's Scarab", level=60, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 16
      {t="C", q=5804, name="Araj's Scarab", level=60, mapID=1422, x=45.3, y=69.2, zoneName="Western Plaguelands", note="Get Araj's Scarab", section="Skeleton Key"}, -- 17
      {t="T", q=5804, name="Araj's Scarab", level=60, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 18
      {t="A", q=5511, name="The Key to Scholomance", level=60, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 19
      {t="T", q=5511, name="The Key to Scholomance", level=60, mapID=1422, x=26.7, y=56.3, zoneName="Western Plaguelands", target={kind="npc", id=11057, name="Apothecary Dithers"}, section="Skeleton Key"}, -- 20
    },
  },
  ["attune:bwl"] = { kind="attune", name="Blackwing Lair", desc="Blackhand's Command, for Blackwing Lair", level=55, questIds={7761},
    steps = {
      {t="A", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=34.9, y=27.9, zoneName="Burning Steppes", target={kind="item", id=18987, name="Blackhand's Command"}, note="Starts from Blackhand's Command", section="Blackwing Lair"}, -- 1
      {t="T", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=179880, name="Drakkisath's Brand"}, note="Inside Blackrock Spire", section="Blackwing Lair"}, -- 2
    },
  },
  ["attune:onyxia"] = { kind="attune", name="Onyxia's Lair", desc="The Drakefire Amulet, for Onyxia's Lair", level=55, questIds={6602},
    steps = {
      {t="A", q=4903, name="Warlord's Command", level=60, target={kind="item", id=12563, name="Warlord Goretooth's Command"}, note="Starts from Warlord Goretooth's Command", section="Onyxia's Lair"}, -- 1
      {t="C", q=4903, name="Warlord's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Kill Overlord Wyrmthalak, Kill Highlord Omokk, Kill War Master Voone, Get Important Blackrock Documents", section="Onyxia's Lair"}, -- 2
      {t="T", q=4903, name="Warlord's Command", level=60, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Onyxia's Lair"}, -- 3
      {t="A", q=4941, name="Eitrigg's Wisdom", level=60, mapID=1427, x=85.2, y=38.8, zoneName="Searing Gorge", target={kind="npc", id=9077, name="Warlord Goretooth"}, section="Onyxia's Lair"}, -- 4
      {t="T", q=4941, name="Eitrigg's Wisdom", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 5
      {t="A", q=4974, name="For The Horde!", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 6
      {t="C", q=4974, name="For The Horde!", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Get Head of Rend Blackhand", section="Onyxia's Lair"}, -- 7
      {t="T", q=4974, name="For The Horde!", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 8
      {t="A", q=6566, name="What the Wind Carries", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 9
      {t="T", q=6566, name="What the Wind Carries", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 10
      {t="A", q=6567, name="The Champion of the Horde", level=60, mapID=1454, x=31.7, y=37.8, zoneName="Orgrimmar", target={kind="npc", id=4949, name="Thrall"}, section="Onyxia's Lair"}, -- 11
      {t="T", q=6567, name="The Champion of the Horde", level=60, mapID=1442, x=29.5, y=77.5, zoneName="Stonetalon Mountains", target={kind="npc", id=10182, name="Rexxar"}, section="Onyxia's Lair"}, -- 12
      {t="A", q=6568, name="The Testament of Rexxar", level=60, mapID=1442, x=29.5, y=77.5, zoneName="Stonetalon Mountains", target={kind="npc", id=10182, name="Rexxar"}, section="Onyxia's Lair"}, -- 13
      {t="T", q=6568, name="The Testament of Rexxar", level=60, mapID=1422, x=50.8, y=77.8, zoneName="Western Plaguelands", target={kind="npc", id=11872, name="Myranda the Hag"}, section="Onyxia's Lair"}, -- 14
      {t="A", q=6569, name="Oculus Illusions", level=60, mapID=1422, x=50.8, y=77.8, zoneName="Western Plaguelands", target={kind="npc", id=11872, name="Myranda the Hag"}, section="Onyxia's Lair"}, -- 15
      {t="C", q=6569, name="Oculus Illusions", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Collect 20 Black Dragonspawn Eye", section="Onyxia's Lair"}, -- 16
      {t="T", q=6569, name="Oculus Illusions", level=60, mapID=1422, x=50.8, y=77.8, zoneName="Western Plaguelands", target={kind="npc", id=11872, name="Myranda the Hag"}, section="Onyxia's Lair"}, -- 17
      {t="A", q=6570, name="Emberstrife", level=60, mapID=1422, x=50.8, y=77.8, zoneName="Western Plaguelands", target={kind="npc", id=11872, name="Myranda the Hag"}, section="Onyxia's Lair"}, -- 18
      {t="T", q=6570, name="Emberstrife", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 19
      {t="A", q=6582, name="The Test of Skulls, Scryer", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 20
      {t="C", q=6582, name="The Test of Skulls, Scryer", level=60, mapID=1452, x=52.7, y=55.9, zoneName="Winterspring", note="Get The Skull of Scryer", section="Onyxia's Lair"}, -- 21
      {t="T", q=6582, name="The Test of Skulls, Scryer", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 22
      {t="A", q=6583, name="The Test of Skulls, Somnus", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 23
      {t="C", q=6583, name="The Test of Skulls, Somnus", level=60, mapID=1435, x=76, y=66.6, zoneName="Swamp of Sorrows", note="Get The Skull of Somnus", section="Onyxia's Lair"}, -- 24
      {t="T", q=6583, name="The Test of Skulls, Somnus", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 25
      {t="A", q=6584, name="The Test of Skulls, Chronalis", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 26
      {t="C", q=6584, name="The Test of Skulls, Chronalis", level=60, mapID=1446, x=64.2, y=48.5, zoneName="Tanaris", note="Get The Skull of Chronalis", section="Onyxia's Lair"}, -- 27
      {t="T", q=6584, name="The Test of Skulls, Chronalis", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 28
      {t="A", q=6585, name="The Test of Skulls, Axtroz", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 29
      {t="C", q=6585, name="The Test of Skulls, Axtroz", level=60, mapID=1437, x=81.8, y=48.2, zoneName="Wetlands", note="Get The Skull of Axtroz", section="Onyxia's Lair"}, -- 30
      {t="T", q=6585, name="The Test of Skulls, Axtroz", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 31
      {t="A", q=6601, name="Ascension...", level=60, mapID=1441, x=79.9, y=38.8, zoneName="Thousand Needles", target={kind="npc", id=10321, name="Emberstrife"}, section="Onyxia's Lair"}, -- 32
      {t="T", q=6601, name="Ascension...", level=60, mapID=1442, x=29.5, y=77.5, zoneName="Stonetalon Mountains", target={kind="npc", id=10182, name="Rexxar"}, section="Onyxia's Lair"}, -- 33
      {t="A", q=6602, name="Blood of the Black Dragon Champion", level=60, mapID=1442, x=29.5, y=77.5, zoneName="Stonetalon Mountains", target={kind="npc", id=10182, name="Rexxar"}, section="Onyxia's Lair"}, -- 34
      {t="C", q=6602, name="Blood of the Black Dragon Champion", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Get Blood of the Black Dragon Champion", section="Onyxia's Lair"}, -- 35
      {t="T", q=6602, name="Blood of the Black Dragon Champion", level=60, mapID=1442, x=29.5, y=77.5, zoneName="Stonetalon Mountains", target={kind="npc", id=10182, name="Rexxar"}, section="Onyxia's Lair"}, -- 36
    },
  },
  ["attune:ubrs"] = { kind="attune", name="Seal of Ascension", desc="Upper Blackrock Spire", level=57, questIds={4743},
    steps = {
      {t="A", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire", section="Seal of Ascension"}, -- 1
      {t="C", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Get Gemstone of Spirestone, Get Gemstone of Smolderthorn, Get Gemstone of Bloodaxe, Get Unadorned Seal of Ascension", section="Seal of Ascension"}, -- 2
      {t="T", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire", section="Seal of Ascension"}, -- 3
      {t="A", q=4743, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire", section="Seal of Ascension"}, -- 4
      {t="C", q=4743, name="Seal of Ascension", level=60, mapID=1441, x=79.6, y=38.9, zoneName="Thousand Needles", note="Get Forged Seal of Ascension", section="Seal of Ascension"}, -- 5
      {t="T", q=4743, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire", section="Seal of Ascension"}, -- 6
    },
  },
}
