-- Side guides for the Alliance: each dungeon's quests (pick them up, with the quests they
-- need first; go in; do them; hand them in) and each attunement or key, step by step.
-- Quest, NPC, object, item and spawn data from forever-db (github.com/fitzforge/polestar,
-- forever-db/), GPL-3.0. Built by Tests/side_guides_import.py - don't edit by hand.
-- Steps are in the levelling route's format (GuideData.lua); mapID/x/y are where to go.
-- Only your own faction's are built (the other one's file stops here).
local _, ns = ...
if ns.SkipRoute and ns.SkipRoute("alliance") then return end
ns.SideGuides = {
  ["dungeon:thanes"] = { kind="dungeon", dungeon="thanes", name="Hall of Thanes", min=13, max=18, level=14, questIds={96394, 96395, 96403, 98423},
    steps = {
      {t="A", q=96394, name="The Restless Dead", level=15, foreverOnly=true, mapID=1455, x=33, y=48.2, zoneName="Ironforge", target={kind="npc", id=264943, name="Afadra Dunwall"}, section="Pick up the quests"}, -- 1
      {t="A", q=96403, name="Important Heirlooms", level=15, foreverOnly=true, mapID=1455, x=32.2, y=44.5, zoneName="Ironforge", target={kind="npc", id=265003, name="Thom Filch"}, section="Pick up the quests"}, -- 2
      {t="D", dungeonName="Hall of Thanes", text="go in: 4 quests", mapID=1455, x=43.5, y=52, zoneName="Ironforge", note="Left of the throne room, down the cobwebbed corridor\nLater: Old Ironforge Incursion (after Underground Map)", section="In Hall of Thanes"}, -- 3
      {t="C", q=96394, name="The Restless Dead", level=15, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", note="In Hall of Thanes: Kill 15 Enraged Apparition, Kill 10 Tormented Soul", section="In Hall of Thanes"}, -- 4
      {t="A", q=96395, name="An Ancient Grudge", level=15, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", target={kind="npc", id=265002, name="Ghostly Attendant"}, note="Inside Hall of Thanes - from Ghostly Attendant", section="In Hall of Thanes"}, -- 5
      {t="C", q=96395, name="An Ancient Grudge", level=15, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", note="In Hall of Thanes: Kill Faldrim Anvilmar", section="In Hall of Thanes"}, -- 6
      {t="T", q=96395, name="An Ancient Grudge", level=15, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", target={kind="npc", id=265002, name="Ghostly Attendant"}, note="Inside Hall of Thanes - to Ghostly Attendant", section="In Hall of Thanes"}, -- 7
      {t="C", q=96403, name="Important Heirlooms", level=15, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", note="In Hall of Thanes: Collect 8 Dwarven Heirloom", section="In Hall of Thanes"}, -- 8
      {t="A", q=98423, name="The Treaty of Understanding", level=16, foreverOnly=true, mapID=1455, x=43.5, y=52, zoneName="Ironforge", target={kind="item", id=281030, name="Treaty of Understanding"}, note="Starts from Treaty of Understanding", section="In Hall of Thanes"}, -- 9
      {t="T", q=98423, name="The Treaty of Understanding", level=16, foreverOnly=true, mapID=1455, x=39.1, y=56.2, zoneName="Ironforge", target={kind="npc", id=2784, name="King Magni Bronzebeard"}, section="Hand them in"}, -- 10
      {t="T", q=96394, name="The Restless Dead", level=15, foreverOnly=true, mapID=1455, x=33, y=48.2, zoneName="Ironforge", target={kind="npc", id=264943, name="Afadra Dunwall"}, section="Hand them in"}, -- 11
      {t="T", q=96403, name="Important Heirlooms", level=15, foreverOnly=true, mapID=1455, x=32.2, y=44.5, zoneName="Ironforge", target={kind="npc", id=265003, name="Thom Filch"}, section="Hand them in"}, -- 12
    },
  },
  ["dungeon:lordaeron"] = { kind="dungeon", dungeon="lordaeron", name="Ruins of Lordaeron", min=15, max=20, level=21, questIds={92415, 95189, 95195, 95250},
    steps = {
      {t="D", dungeonName="Ruins of Lordaeron", text="go in: 4 quests", mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="Player-reported position", section="In Ruins of Lordaeron"}, -- 1
      {t="A", q=92415, name="Remember That I Love You", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="item", id=251270, name="Blood-Stained Parchment"}, note="Starts from Blood-Stained Parchment", section="In Ruins of Lordaeron"}, -- 2
      {t="A", q=95189, name="Crest of Lordaeron", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="item", id=268579, name="Crest of Lordaeron"}, note="Starts from Crest of Lordaeron", section="In Ruins of Lordaeron"}, -- 3
      {t="A", q=95195, name="Bloodied Insignia", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="item", id=268535, name="Bloodied Insignia"}, note="Starts from Bloodied Insignia", section="In Ruins of Lordaeron"}, -- 4
      {t="C", q=95195, name="Bloodied Insignia", level=22, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="In Ruins of Lordaeron: Collect 10 Bloodied Insignia", section="In Ruins of Lordaeron"}, -- 5
      {t="A", q=95250, name="Abominable Creatures", level=21, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="npc", id=265701, name="Captain Truman"}, note="Inside Ruins of Lordaeron - from Captain Truman", section="In Ruins of Lordaeron"}, -- 6
      {t="C", q=95250, name="Abominable Creatures", level=21, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", note="In Ruins of Lordaeron: Get Head of the Baron", section="In Ruins of Lordaeron"}, -- 7
      {t="T", q=95250, name="Abominable Creatures", level=21, foreverOnly=true, mapID=1420, x=71.6, y=11.4, zoneName="Tirisfal Glades", target={kind="npc", id=265701, name="Captain Truman"}, note="Inside Ruins of Lordaeron - to Captain Truman", section="In Ruins of Lordaeron"}, -- 8
      {t="T", q=95189, name="Crest of Lordaeron", level=22, foreverOnly=true, mapID=1453, x=68, y=28.9, zoneName="Stormwind City", target={kind="npc", id=15991, name="Lady Dena Kennedy"}, section="Hand them in"}, -- 9
      {t="T", q=92415, name="Remember That I Love You", level=22, foreverOnly=true, mapID=1453, x=56.3, y=54, zoneName="Stormwind City", target={kind="npc", id=14450, name="Orphan Matron Nightingale"}, section="Hand them in"}, -- 10
      {t="T", q=95195, name="Bloodied Insignia", level=22, foreverOnly=true, mapID=1453, x=69.2, y=82.7, zoneName="Stormwind City", target={kind="npc", id=466, name="General Marcus Jonathan"}, section="Hand them in"}, -- 11
    },
  },
  ["dungeon:dm"] = { kind="dungeon", dungeon="dm", name="The Deadmines", min=17, max=26, level=19, questIds={167, 168, 214, 373, 2040},
    steps = {
      {t="A", q=167, name="Oh Brother...", level=20, mapID=1453, x=70.3, y=40.8, zoneName="Stormwind City", target={kind="npc", id=656, name="Wilder Thistlenettle"}, section="Pick up the quests"}, -- 1
      {t="A", q=168, name="Collecting Memories", level=18, mapID=1453, x=70.3, y=40.8, zoneName="Stormwind City", target={kind="npc", id=656, name="Wilder Thistlenettle"}, section="Pick up the quests"}, -- 2
      {t="A", q=2040, name="Underground Assault", level=20, mapID=1453, x=62.6, y=34.1, zoneName="Stormwind City", target={kind="npc", id=6579, name="Shoni the Shilent"}, section="Pick up the quests"}, -- 3
      {t="A", q=65, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 4
      {t="T", q=65, name="The Defias Brotherhood", level=18, mapID=1433, x=21.4, y=45.3, zoneName="Redridge Mountains", target={kind="npc", id=266, name="Wiley the Black"}, section="Pick up the quests"}, -- 5
      {t="A", q=132, name="The Defias Brotherhood", level=18, mapID=1433, x=21.4, y=45.3, zoneName="Redridge Mountains", target={kind="npc", id=266, name="Wiley the Black"}, section="Pick up the quests"}, -- 6
      {t="T", q=132, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 7
      {t="A", q=135, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 8
      {t="T", q=135, name="The Defias Brotherhood", level=18, mapID=1453, x=78.3, y=70.7, zoneName="Stormwind City", target={kind="npc", id=332, name="Master Mathias Shaw"}, section="Pick up the quests"}, -- 9
      {t="A", q=141, name="The Defias Brotherhood", level=18, mapID=1453, x=78.3, y=70.7, zoneName="Stormwind City", target={kind="npc", id=332, name="Master Mathias Shaw"}, section="Pick up the quests"}, -- 10
      {t="T", q=141, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 11
      {t="A", q=142, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 12
      {t="C", q=142, name="The Defias Brotherhood", level=18, mapID=1436, x=45.1, y=69.3, zoneName="Westfall", note="Get A Mysterious Message", section="Pick up the quests"}, -- 13
      {t="T", q=142, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 14
      {t="A", q=155, name="The Defias Brotherhood", level=18, mapID=1436, x=55.7, y=47.5, zoneName="Westfall", target={kind="npc", id=467, name="The Defias Traitor"}, section="Pick up the quests"}, -- 15
      {t="T", q=155, name="The Defias Brotherhood", level=18, mapID=1436, x=56.3, y=47.5, zoneName="Westfall", target={kind="npc", id=234, name="Gryan Stoutmantle"}, section="Pick up the quests"}, -- 16
      {t="A", q=214, name="Red Silk Bandanas", level=17, mapID=1436, x=56.7, y=47.4, zoneName="Westfall", target={kind="npc", id=820, name="Scout Riell"}, section="Pick up the quests"}, -- 17
      {t="D", dungeonName="The Deadmines", text="go in: 5 quests", mapID=1436, x=42.6, y=71.8, zoneName="Westfall", note="Inside Moonbrook", section="In The Deadmines"}, -- 18
      {t="C", q=167, name="Oh Brother...", level=20, mapID=1436, x=42.6, y=71.8, zoneName="Westfall", note="In The Deadmines: Get Thistlenettle's Badge", section="In The Deadmines"}, -- 19
      {t="C", q=168, name="Collecting Memories", level=18, mapID=1436, x=42.6, y=71.8, zoneName="Westfall", note="In The Deadmines: Collect 4 Miners' Union Card", section="In The Deadmines"}, -- 20
      {t="C", q=214, name="Red Silk Bandanas", level=17, mapID=1436, x=42.6, y=71.8, zoneName="Westfall", note="In The Deadmines: Collect 10 Red Silk Bandana", section="In The Deadmines"}, -- 21
      {t="A", q=373, name="The Unsent Letter", level=22, mapID=1436, x=42.6, y=71.8, zoneName="Westfall", target={kind="item", id=2874, name="An Unsent Letter"}, note="Starts from An Unsent Letter", section="In The Deadmines"}, -- 22
      {t="C", q=2040, name="Underground Assault", level=20, mapID=1436, x=42.6, y=71.8, zoneName="Westfall", note="In The Deadmines: Get Gnoam Sprecklesprocket", section="In The Deadmines"}, -- 23
      {t="T", q=214, name="Red Silk Bandanas", level=17, mapID=1436, x=56.7, y=47.4, zoneName="Westfall", target={kind="npc", id=820, name="Scout Riell"}, section="Hand them in"}, -- 24
      {t="T", q=373, name="The Unsent Letter", level=22, mapID=1453, x=57.8, y=47.8, zoneName="Stormwind City", target={kind="npc", id=1646, name="Baros Alexston"}, section="Hand them in"}, -- 25
      {t="T", q=2040, name="Underground Assault", level=20, mapID=1453, x=62.6, y=34.1, zoneName="Stormwind City", target={kind="npc", id=6579, name="Shoni the Shilent"}, section="Hand them in"}, -- 26
      {t="T", q=167, name="Oh Brother...", level=20, mapID=1453, x=70.3, y=40.8, zoneName="Stormwind City", target={kind="npc", id=656, name="Wilder Thistlenettle"}, section="Hand them in"}, -- 27
      {t="T", q=168, name="Collecting Memories", level=18, mapID=1453, x=70.3, y=40.8, zoneName="Stormwind City", target={kind="npc", id=656, name="Wilder Thistlenettle"}, section="Hand them in"}, -- 28
    },
  },
  ["dungeon:wc"] = { kind="dungeon", dungeon="wc", name="Wailing Caverns", min=17, max=24, level=18, questIds={959, 1486, 1487, 1491, 6981},
    steps = {
      {t="A", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5767, name="Nalpak"}, section="Pick up the quests"}, -- 1
      {t="A", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5768, name="Ebru"}, section="Pick up the quests"}, -- 2
      {t="A", q=865, name="Raptor Horns", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 3
      {t="A", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=63.1, y=37.6, zoneName="The Barrens", target={kind="npc", id=3665, name="Crane Operator Bigglefuzz"}, section="Pick up the quests"}, -- 4
      {t="C", q=865, name="Raptor Horns", level=18, mapID=1413, x=61.2, y=34, zoneName="The Barrens", note="Collect 5 Intact Raptor Horn", section="Pick up the quests"}, -- 5
      {t="T", q=865, name="Raptor Horns", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 6
      {t="A", q=1491, name="Smart Drinks", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 7
      {t="D", dungeonName="Wailing Caverns", text="go in: 5 quests", mapID=1413, x=46, y=36.4, zoneName="The Barrens", section="In Wailing Caverns"}, -- 8
      {t="C", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Get 99-Year-Old Port", section="In Wailing Caverns"}, -- 9
      {t="C", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Collect 20 Deviate Hide", section="In Wailing Caverns"}, -- 10
      {t="C", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Kill 7 Deviate Ravager, Kill 7 Deviate Viper, Kill 7 Deviate Shambler, Kill 7 Deviate Dreadfang", section="In Wailing Caverns"}, -- 11
      {t="C", q=1491, name="Smart Drinks", level=18, mapID=1413, x=46, y=36.4, zoneName="The Barrens", note="In Wailing Caverns: Collect 6 Wailing Essence", section="In Wailing Caverns"}, -- 12
      {t="A", q=6981, name="The Glowing Shard", level=26, mapID=1413, x=46, y=36.4, zoneName="The Barrens", target={kind="item", id=10441, name="Glowing Shard"}, note="Starts from Glowing Shard", section="In Wailing Caverns"}, -- 13
      {t="T", q=1487, name="Deviate Eradication", level=21, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5768, name="Ebru"}, section="Hand them in"}, -- 14
      {t="T", q=1486, name="Deviate Hides", level=17, mapID=1413, x=46, y=35.7, zoneName="The Barrens", target={kind="npc", id=5767, name="Nalpak"}, section="Hand them in"}, -- 15
      {t="T", q=6981, name="The Glowing Shard", level=26, mapID=1413, x=48.2, y=32.8, zoneName="The Barrens", target={kind="npc", id=8418, name="Falla Sagewind"}, section="Hand them in"}, -- 16
      {t="T", q=1491, name="Smart Drinks", level=18, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Hand them in"}, -- 17
      {t="T", q=959, name="Trouble at the Docks", level=18, mapID=1413, x=63.1, y=37.6, zoneName="The Barrens", target={kind="npc", id=3665, name="Crane Operator Bigglefuzz"}, section="Hand them in"}, -- 18
    },
  },
  ["dungeon:bfd"] = { kind="dungeon", dungeon="bfd", name="Blackfathom Deeps", min=24, max=32, level=25, questIds={971, 1008, 1198, 1199, 1200, 1275},
    steps = {
      {t="A", q=1198, name="In Search of Thaelrid", level=24, mapID=1457, x=55.4, y=25.1, zoneName="Darnassus", target={kind="npc", id=4786, name="Dawnwatcher Shaedlass"}, section="Pick up the quests"}, -- 1
      {t="A", q=1199, name="Twilight Falls", level=25, mapID=1457, x=55.3, y=24, zoneName="Darnassus", target={kind="npc", id=4784, name="Argent Guard Manados"}, section="Pick up the quests"}, -- 2
      {t="A", q=1275, name="Researching the Corruption", level=24, mapID=1439, x=38.3, y=43, zoneName="Darkshore", target={kind="npc", id=8997, name="Gershala Nightwhisper"}, section="Pick up the quests"}, -- 3
      {t="A", q=1008, name="The Zoram Strand", level=19, mapID=1440, x=34.7, y=48.8, zoneName="Ashenvale", target={kind="npc", id=3845, name="Shindrell Swiftfire"}, section="Pick up the quests"}, -- 4
      {t="A", q=971, name="Knowledge in the Deeps", level=23, mapID=1455, x=50.8, y=5.6, zoneName="Ironforge", target={kind="npc", id=2786, name="Gerrig Bonegrip"}, section="Pick up the quests"}, -- 5
      {t="D", dungeonName="Blackfathom Deeps", text="go in: 6 quests", mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="Zoram Strand", section="In Blackfathom Deeps"}, -- 6
      {t="C", q=971, name="Knowledge in the Deeps", level=23, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Get Lorgalis Manuscript", section="In Blackfathom Deeps"}, -- 7
      {t="C", q=1008, name="The Zoram Strand", level=19, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Collect 20 Wrathtail Head", section="In Blackfathom Deeps"}, -- 8
      {t="T", q=1198, name="In Search of Thaelrid", level=24, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", target={kind="npc", id=4787, name="Argent Guard Thaelrid"}, note="Inside Blackfathom Deeps - to Argent Guard Thaelrid", section="In Blackfathom Deeps"}, -- 9
      {t="C", q=1199, name="Twilight Falls", level=25, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Collect 10 Twilight Pendant", section="In Blackfathom Deeps"}, -- 10
      {t="A", q=1200, name="Blackfathom Villainy", level=27, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", target={kind="npc", id=4787, name="Argent Guard Thaelrid"}, note="Inside Blackfathom Deeps - from Argent Guard Thaelrid", section="In Blackfathom Deeps"}, -- 11
      {t="C", q=1200, name="Blackfathom Villainy", level=27, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Get Head of Kelris", section="In Blackfathom Deeps"}, -- 12
      {t="C", q=1275, name="Researching the Corruption", level=24, mapID=1440, x=14.1, y=13.9, zoneName="Ashenvale", note="In Blackfathom Deeps: Collect 8 Corrupted Brain Stem", section="In Blackfathom Deeps"}, -- 13
      {t="T", q=1008, name="The Zoram Strand", level=19, mapID=1440, x=34.7, y=48.8, zoneName="Ashenvale", target={kind="npc", id=3845, name="Shindrell Swiftfire"}, section="Hand them in"}, -- 14
      {t="T", q=1275, name="Researching the Corruption", level=24, mapID=1439, x=38.3, y=43, zoneName="Darkshore", target={kind="npc", id=8997, name="Gershala Nightwhisper"}, section="Hand them in"}, -- 15
      {t="T", q=1200, name="Blackfathom Villainy", level=27, mapID=1457, x=56.2, y=24.4, zoneName="Darnassus", target={kind="npc", id=4783, name="Dawnwatcher Selgorm"}, section="Hand them in"}, -- 16
      {t="T", q=1199, name="Twilight Falls", level=25, mapID=1457, x=55.3, y=24, zoneName="Darnassus", target={kind="npc", id=4784, name="Argent Guard Manados"}, section="Hand them in"}, -- 17
      {t="T", q=971, name="Knowledge in the Deeps", level=23, mapID=1455, x=50.8, y=5.6, zoneName="Ironforge", target={kind="npc", id=2786, name="Gerrig Bonegrip"}, section="Hand them in"}, -- 18
    },
  },
  ["dungeon:stocks"] = { kind="dungeon", dungeon="stocks", name="The Stockade", min=24, max=32, level=25, questIds={377, 378, 386, 387, 388},
    steps = {
      {t="A", q=377, name="Crime and Punishment", level=26, mapID=1431, x=71.9, y=47.8, zoneName="Duskwood", target={kind="npc", id=270, name="Councilman Millstipe"}, section="Pick up the quests"}, -- 1
      {t="A", q=386, name="What Comes Around...", level=25, mapID=1433, x=21.2, y=46.6, zoneName="Redridge Mountains", target={kind="npc", id=859, name="Guard Berton"}, section="Pick up the quests"}, -- 2
      {t="A", q=388, name="The Color of Blood", level=26, mapID=1453, x=76.4, y=63.7, zoneName="Stormwind City", target={kind="npc", id=1721, name="Nikova Raskol"}, section="Pick up the quests"}, -- 3
      {t="A", q=387, name="Quell the Uprising", level=26, mapID=1453, x=51.5, y=69.4, zoneName="Stormwind City", target={kind="npc", id=1719, name="Warden Thelwater"}, section="Pick up the quests"}, -- 4
      {t="A", q=303, name="The Dark Iron War", level=30, mapID=1437, x=49.7, y=18.2, zoneName="Wetlands", target={kind="npc", id=1074, name="Motley Garmason"}, section="Pick up the quests"}, -- 5
      {t="C", q=303, name="The Dark Iron War", level=30, mapID=1437, x=48.9, y=17.4, zoneName="Wetlands", note="Kill 15 Dark Iron Dwarf, Kill 5 Dark Iron Tunneler, Kill 5 Dark Iron Saboteur, Kill 5 Dark Iron Demolitionist", section="Pick up the quests"}, -- 6
      {t="T", q=303, name="The Dark Iron War", level=30, mapID=1437, x=49.7, y=18.2, zoneName="Wetlands", target={kind="npc", id=1074, name="Motley Garmason"}, section="Pick up the quests"}, -- 7
      {t="A", q=378, name="The Fury Runs Deep", level=27, mapID=1437, x=49.7, y=18.2, zoneName="Wetlands", target={kind="npc", id=1074, name="Motley Garmason"}, section="Pick up the quests"}, -- 8
      {t="D", dungeonName="The Stockade", text="go in: 5 quests", note="In Stormwind\nLater: The Stockade Riots (after The Unsent Letter)", section="In The Stockade"}, -- 9
      {t="C", q=377, name="Crime and Punishment", level=26, note="In The Stockade: Get Hand of Dextren Ward", section="In The Stockade"}, -- 10
      {t="C", q=378, name="The Fury Runs Deep", level=27, note="In The Stockade: Get Head of Deepfury", section="In The Stockade"}, -- 11
      {t="C", q=386, name="What Comes Around...", level=25, note="In The Stockade: Get Head of Targorr", section="In The Stockade"}, -- 12
      {t="C", q=387, name="Quell the Uprising", level=26, note="In The Stockade: Kill 10 Defias Prisoner, Kill 8 Defias Convict, Kill 8 Defias Insurgent", section="In The Stockade"}, -- 13
      {t="C", q=388, name="The Color of Blood", level=26, note="In The Stockade: Collect 10 Red Wool Bandana", section="In The Stockade"}, -- 14
      {t="T", q=377, name="Crime and Punishment", level=26, mapID=1431, x=71.9, y=47.8, zoneName="Duskwood", target={kind="npc", id=270, name="Councilman Millstipe"}, section="Hand them in"}, -- 15
      {t="T", q=386, name="What Comes Around...", level=25, mapID=1433, x=21.2, y=46.6, zoneName="Redridge Mountains", target={kind="npc", id=859, name="Guard Berton"}, section="Hand them in"}, -- 16
      {t="T", q=388, name="The Color of Blood", level=26, mapID=1453, x=76.4, y=63.7, zoneName="Stormwind City", target={kind="npc", id=1721, name="Nikova Raskol"}, section="Hand them in"}, -- 17
      {t="T", q=387, name="Quell the Uprising", level=26, mapID=1453, x=51.5, y=69.4, zoneName="Stormwind City", target={kind="npc", id=1719, name="Warden Thelwater"}, section="Hand them in"}, -- 18
      {t="T", q=378, name="The Fury Runs Deep", level=27, mapID=1437, x=49.7, y=18.2, zoneName="Wetlands", target={kind="npc", id=1074, name="Motley Garmason"}, section="Hand them in"}, -- 19
    },
  },
  ["dungeon:excavation"] = { kind="dungeon", dungeon="excavation", name="Excavation Site", min=26, max=31, level=28, questIds={95646, 95647, 95737, 95772, 95795, 95809, 95810, 98815},
    steps = {
      {t="A", q=276, name="Tramping Paws", level=21, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 1
      {t="C", q=276, name="Tramping Paws", level=21, mapID=1437, x=60.5, y=63.7, zoneName="Wetlands", note="Kill 15 Mosshide Gnoll, Kill 10 Mosshide Mongrel", section="Pick up the quests"}, -- 2
      {t="T", q=276, name="Tramping Paws", level=21, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 3
      {t="A", q=277, name="Fire Taboo", level=23, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 4
      {t="C", q=277, name="Fire Taboo", level=23, mapID=1437, x=51.2, y=30.8, zoneName="Wetlands", note="Collect 9 Crude Flint", section="Pick up the quests"}, -- 5
      {t="T", q=277, name="Fire Taboo", level=23, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 6
      {t="A", q=275, name="Blisters on the Land", level=26, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 7
      {t="C", q=275, name="Blisters on the Land", level=26, mapID=1437, x=54, y=41.4, zoneName="Wetlands", note="Kill 12 Fen Creeper", section="Pick up the quests"}, -- 8
      {t="T", q=275, name="Blisters on the Land", level=26, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 9
      {t="A", q=95646, name="Horrors in the Highland", level=31, foreverOnly=true, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Pick up the quests"}, -- 10
      {t="A", q=484, name="Young Crocolisk Skins", level=22, mapID=1437, x=8.5, y=55.7, zoneName="Wetlands", target={kind="npc", id=2094, name="James Halloran"}, section="Pick up the quests"}, -- 11
      {t="C", q=484, name="Young Crocolisk Skins", level=22, mapID=1437, x=13.3, y=54.7, zoneName="Wetlands", note="Collect 6 Young Crocolisk Skin", section="Pick up the quests"}, -- 12
      {t="T", q=484, name="Young Crocolisk Skins", level=22, mapID=1437, x=8.5, y=55.7, zoneName="Wetlands", target={kind="npc", id=2094, name="James Halloran"}, section="Pick up the quests"}, -- 13
      {t="A", q=98815, name="Highland Hides", level=28, foreverOnly=true, mapID=1437, x=8.5, y=55.7, zoneName="Wetlands", target={kind="npc", id=2094, name="James Halloran"}, section="Pick up the quests"}, -- 14
      {t="A", q=95737, name="Seeking Caitlin", level=31, foreverOnly=true, mapID=1440, x=35, y=48.5, zoneName="Ashenvale", target={kind="npc", id=3970, name="Llana"}, section="Pick up the quests"}, -- 15
      {t="D", dungeonName="Excavation Site", text="go in: 8 quests", note="Top of the hill above Whelgar's Excavation Site\nLater: Prehistoric Prism (after Lost Relic Carry)", section="In Excavation Site"}, -- 16
      {t="C", q=95646, name="Horrors in the Highland", level=31, foreverOnly=true, note="In Excavation Site: Get Horrible Rootcore", section="In Excavation Site"}, -- 17
      {t="T", q=95647, name="Lost in the Thicket Things", level=31, foreverOnly=true, target={kind="npc", id=262681, name="Ardin Grassman"}, note="Inside Excavation Site - to Ardin Grassman", section="In Excavation Site"}, -- 18
      {t="T", q=95772, name="Songblade Search", level=31, foreverOnly=true, target={kind="npc", id=262465, name="Daewyn Songblade"}, note="Inside Excavation Site - to Daewyn Songblade", section="In Excavation Site"}, -- 19
      {t="A", q=95795, name="Fallen in the Fen", level=31, foreverOnly=true, target={kind="npc", id=262465, name="Daewyn Songblade"}, note="Inside Excavation Site - from Daewyn Songblade", section="In Excavation Site"}, -- 20
      {t="A", q=95809, name="Heartwoven", level=31, foreverOnly=true, target={kind="npc", id=262681, name="Ardin Grassman"}, note="Inside Excavation Site - from Ardin Grassman", section="In Excavation Site"}, -- 21
      {t="C", q=95810, name="Lost Relic Carry", level=31, foreverOnly=true, note="In Excavation Site: Get Titan Relic", section="In Excavation Site"}, -- 22
      {t="C", q=98815, name="Highland Hides", level=28, foreverOnly=true, note="In Excavation Site: Collect 4 Thicket Raptor Hide", section="In Excavation Site"}, -- 23
      {t="T", q=95646, name="Horrors in the Highland", level=31, foreverOnly=true, mapID=1437, x=56.4, y=40.4, zoneName="Wetlands", target={kind="npc", id=1244, name="Rethiel the Greenwarden"}, section="Hand them in"}, -- 24
      {t="T", q=95810, name="Lost Relic Carry", level=31, foreverOnly=true, mapID=1437, x=38.8, y=52.4, zoneName="Wetlands", target={kind="npc", id=1077, name="Prospector Whelgar"}, section="Hand them in"}, -- 25
      {t="T", q=95737, name="Seeking Caitlin", level=31, foreverOnly=true, mapID=1437, x=11.9, y=58.8, zoneName="Wetlands", target={kind="npc", id=1480, name="Caitlin Grassman"}, section="Hand them in"}, -- 26
      {t="T", q=95809, name="Heartwoven", level=31, foreverOnly=true, mapID=1437, x=11.9, y=58.8, zoneName="Wetlands", target={kind="npc", id=1480, name="Caitlin Grassman"}, section="Hand them in"}, -- 27
      {t="T", q=98815, name="Highland Hides", level=28, foreverOnly=true, mapID=1437, x=8.5, y=55.7, zoneName="Wetlands", target={kind="npc", id=2094, name="James Halloran"}, section="Hand them in"}, -- 28
      {t="T", q=95795, name="Fallen in the Fen", level=31, foreverOnly=true, mapID=1433, x=25.8, y=46.4, zoneName="Redridge Mountains", target={kind="npc", id=956, name="Dorin Songblade"}, section="Hand them in"}, -- 29
    },
  },
  ["dungeon:dalaran"] = { kind="dungeon", dungeon="dalaran", name="City of Dalaran", min=28, max=33, level=30, questIds={92456, 92457, 92458, 92489},
    steps = {
      {t="A", q=92456, name="A Green Sample", level=33, foreverOnly=true, mapID=1453, x=31.5, y=62.6, zoneName="Stormwind City", target={kind="npc", id=5502, name="Shylamiir"}, section="Pick up the quests"}, -- 1
      {t="A", q=92489, name="Power Overwhelming", level=33, foreverOnly=true, mapID=1453, x=48.7, y=87.6, zoneName="Stormwind City", target={kind="npc", id=5694, name="High Sorcerer Andromath"}, section="Pick up the quests"}, -- 2
      {t="A", q=92432, name="An Alarming Request", level=33, foreverOnly=true, mapID=1424, x=48.3, y=60, zoneName="Hillsbrad Foothills", target={kind="npc", id=247264, name="Emissary Jacques"}, section="Pick up the quests"}, -- 3
      {t="T", q=92432, name="An Alarming Request", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Pick up the quests"}, -- 4
      {t="A", q=92457, name="Starving Arcane", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Pick up the quests"}, -- 5
      {t="A", q=92458, name="Heart of Disruption", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Pick up the quests"}, -- 6
      {t="D", dungeonName="City of Dalaran", text="go in: 4 quests", note="Dalaran's sewer gate, on the west side of the city by Lordamere Lake", section="In City of Dalaran"}, -- 7
      {t="C", q=92456, name="A Green Sample", level=33, foreverOnly=true, note="In City of Dalaran: Get Fel Infused Blossom", section="In City of Dalaran"}, -- 8
      {t="C", q=92457, name="Starving Arcane", level=33, foreverOnly=true, note="In City of Dalaran: Kill 8 Seeking Remnant, Kill 8 Saturated Remnant, Kill 8 Mana Echo", section="In City of Dalaran"}, -- 9
      {t="C", q=92458, name="Heart of Disruption", level=33, foreverOnly=true, note="In City of Dalaran: Get Arcane Mote", section="In City of Dalaran"}, -- 10
      {t="C", q=92489, name="Power Overwhelming", level=33, foreverOnly=true, note="In City of Dalaran: Kill Arcanic Enigma", section="In City of Dalaran"}, -- 11
      {t="T", q=92456, name="A Green Sample", level=33, foreverOnly=true, mapID=1453, x=31.5, y=62.6, zoneName="Stormwind City", target={kind="npc", id=5502, name="Shylamiir"}, section="Hand them in"}, -- 12
      {t="T", q=92489, name="Power Overwhelming", level=33, foreverOnly=true, mapID=1453, x=48.7, y=87.6, zoneName="Stormwind City", target={kind="npc", id=5694, name="High Sorcerer Andromath"}, section="Hand them in"}, -- 13
      {t="T", q=92457, name="Starving Arcane", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Hand them in"}, -- 14
      {t="T", q=92458, name="Heart of Disruption", level=33, foreverOnly=true, mapID=1421, x=68.6, y=45.1, zoneName="Silverpine Forest", target={kind="npc", id=269127, name="Image of Archmage Modera"}, section="Hand them in"}, -- 15
    },
  },
  ["dungeon:gnomer"] = { kind="dungeon", dungeon="gnomer", name="Gnomeregan", min=29, max=38, level=30, questIds={2904, 2922, 2923, 2924, 2925, 2927, 2928, 2929, 2930, 2931, 2945, 2951, 2962},
    steps = {
      {t="A", q=2923, name="Tinkmaster Overspark", level=26, mapID=1453, x=51, y=48.4, zoneName="Stormwind City", target={kind="npc", id=7917, name="Brother Sarno"}, section="Pick up the quests"}, -- 1
      {t="A", q=2928, name="Gyrodrillmatic Excavationators", level=30, mapID=1453, x=62.6, y=34.1, zoneName="Stormwind City", target={kind="npc", id=6579, name="Shoni the Shilent"}, section="Pick up the quests"}, -- 2
      {t="A", q=2926, name="Gnogaine", level=27, mapID=1426, x=45.9, y=49.4, zoneName="Dun Morogh", target={kind="npc", id=1268, name="Ozzie Togglevolt"}, section="Pick up the quests"}, -- 3
      {t="A", q=2927, name="The Day After", level=27, mapID=1455, x=69.2, y=50.6, zoneName="Ironforge", target={kind="npc", id=6569, name="Gnoarn"}, section="Pick up the quests"}, -- 4
      {t="A", q=2922, name="Save Techbot's Brain!", level=26, mapID=1455, x=69.6, y=50.4, zoneName="Ironforge", target={kind="npc", id=7944, name="Tinkmaster Overspark"}, section="Pick up the quests"}, -- 5
      {t="A", q=2929, name="The Grand Betrayal", level=35, mapID=1455, x=68.7, y=48.9, zoneName="Ironforge", target={kind="npc", id=7937, name="High Tinker Mekkatorque"}, section="Pick up the quests"}, -- 6
      {t="A", q=2930, name="Data Rescue", level=30, mapID=1455, x=69.8, y=48.1, zoneName="Ironforge", target={kind="npc", id=7950, name="Master Mechanic Castpipe"}, section="Pick up the quests"}, -- 7
      {t="A", q=2924, name="Essential Artificials", level=30, mapID=1455, x=67.9, y=46.1, zoneName="Ironforge", target={kind="npc", id=6169, name="Klockmort Spannerspan"}, section="Pick up the quests"}, -- 8
      {t="C", q=2926, name="Gnogaine", level=27, mapID=1426, x=22.1, y=34.1, zoneName="Dun Morogh", note="Get Full Leaden Collection Phial", section="Pick up the quests"}, -- 9
      {t="T", q=2926, name="Gnogaine", level=27, mapID=1426, x=45.9, y=49.4, zoneName="Dun Morogh", target={kind="npc", id=1268, name="Ozzie Togglevolt"}, section="Pick up the quests"}, -- 10
      {t="A", q=2962, name="The Only Cure is More Green Glow", level=30, mapID=1426, x=45.9, y=49.4, zoneName="Dun Morogh", target={kind="npc", id=1268, name="Ozzie Togglevolt"}, section="Pick up the quests"}, -- 11
      {t="A", q=2925, name="Klockmort's Essentials", level=30, mapID=1457, x=59.5, y=45.4, zoneName="Darnassus", target={kind="npc", id=6142, name="Mathiel"}, section="Pick up the quests"}, -- 12
      {t="A", q=2931, name="Castpipe's Task", level=28, mapID=1442, x=59.5, y=67.2, zoneName="Stonetalon Mountains", target={kind="npc", id=4077, name="Gaxim Rustfizzle"}, section="Pick up the quests"}, -- 13
      {t="D", dungeonName="Gnomeregan", text="go in: 13 quests", mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="Later: Return of the Ring (after Grime-Encrusted Ring)", section="In Gnomeregan"}, -- 14
      {t="A", q=2904, name="A Fine Mess", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="npc", id=7850, name="Kernobee"}, note="Inside Gnomeregan - from Kernobee", section="In Gnomeregan"}, -- 15
      {t="C", q=2922, name="Save Techbot's Brain!", level=26, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Get Techbot's Memory Core", section="In Gnomeregan"}, -- 16
      {t="C", q=2924, name="Essential Artificials", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Collect 12 Essential Artificial", section="In Gnomeregan"}, -- 17
      {t="C", q=2928, name="Gyrodrillmatic Excavationators", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Collect 24 Robo-mechanical Guts", section="In Gnomeregan"}, -- 18
      {t="C", q=2929, name="The Grand Betrayal", level=35, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Kill Mekgineer Thermaplugg", section="In Gnomeregan"}, -- 19
      {t="C", q=2930, name="Data Rescue", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Get Prismatic Punch Card", section="In Gnomeregan"}, -- 20
      {t="T", q=2945, name="Grime-Encrusted Ring", level=34, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - to The Sparklematic 5200", section="In Gnomeregan"}, -- 21
      {t="A", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - from The Sparklematic 5200", section="In Gnomeregan"}, -- 22
      {t="C", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Get Grime-Encrusted Object", section="In Gnomeregan"}, -- 23
      {t="T", q=2951, name="The Sparklematic 5200!", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", target={kind="object", id=142487, name="The Sparklematic 5200"}, note="Inside Gnomeregan - to The Sparklematic 5200", section="In Gnomeregan"}, -- 24
      {t="C", q=2962, name="The Only Cure is More Green Glow", level=30, mapID=1426, x=24.3, y=39.8, zoneName="Dun Morogh", note="In Gnomeregan: Get High Potency Radioactive Fallout", section="In Gnomeregan"}, -- 25
      {t="T", q=2927, name="The Day After", level=27, mapID=1426, x=45.9, y=49.4, zoneName="Dun Morogh", target={kind="npc", id=1268, name="Ozzie Togglevolt"}, section="Hand them in"}, -- 26
      {t="T", q=2962, name="The Only Cure is More Green Glow", level=30, mapID=1426, x=45.9, y=49.4, zoneName="Dun Morogh", target={kind="npc", id=1268, name="Ozzie Togglevolt"}, section="Hand them in"}, -- 27
      {t="T", q=2929, name="The Grand Betrayal", level=35, mapID=1455, x=68.7, y=48.9, zoneName="Ironforge", target={kind="npc", id=7937, name="High Tinker Mekkatorque"}, section="Hand them in"}, -- 28
      {t="T", q=2930, name="Data Rescue", level=30, mapID=1455, x=69.8, y=48.1, zoneName="Ironforge", target={kind="npc", id=7950, name="Master Mechanic Castpipe"}, section="Hand them in"}, -- 29
      {t="T", q=2931, name="Castpipe's Task", level=28, mapID=1455, x=69.8, y=48.1, zoneName="Ironforge", target={kind="npc", id=7950, name="Master Mechanic Castpipe"}, section="Hand them in"}, -- 30
      {t="T", q=2922, name="Save Techbot's Brain!", level=26, mapID=1455, x=69.6, y=50.4, zoneName="Ironforge", target={kind="npc", id=7944, name="Tinkmaster Overspark"}, section="Hand them in"}, -- 31
      {t="T", q=2923, name="Tinkmaster Overspark", level=26, mapID=1455, x=69.6, y=50.4, zoneName="Ironforge", target={kind="npc", id=7944, name="Tinkmaster Overspark"}, section="Hand them in"}, -- 32
      {t="T", q=2924, name="Essential Artificials", level=30, mapID=1455, x=67.9, y=46.1, zoneName="Ironforge", target={kind="npc", id=6169, name="Klockmort Spannerspan"}, section="Hand them in"}, -- 33
      {t="T", q=2925, name="Klockmort's Essentials", level=30, mapID=1455, x=67.9, y=46.1, zoneName="Ironforge", target={kind="npc", id=6169, name="Klockmort Spannerspan"}, section="Hand them in"}, -- 34
      {t="T", q=2928, name="Gyrodrillmatic Excavationators", level=30, mapID=1453, x=62.6, y=34.1, zoneName="Stormwind City", target={kind="npc", id=6579, name="Shoni the Shilent"}, section="Hand them in"}, -- 35
      {t="T", q=2904, name="A Fine Mess", level=30, mapID=1434, x=27.6, y=77.5, zoneName="Stranglethorn Vale", target={kind="npc", id=7853, name="Scooty"}, section="Hand them in"}, -- 36
    },
  },
  ["dungeon:rfk"] = { kind="dungeon", dungeon="rfk", name="Razorfen Kraul", min=29, max=38, level=30, questIds={1142, 1144, 1221},
    steps = {
      {t="A", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Pick up the quests"}, -- 1
      {t="D", dungeonName="Razorfen Kraul", text="go in: 3 quests", mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="Later: The Crone of the Kraul (after Lonebrow's Journal)", section="In Razorfen Kraul"}, -- 2
      {t="A", q=1142, name="Mortality Wanes", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", target={kind="npc", id=4510, name="Heralath Fallowbrook"}, note="Inside Razorfen Kraul - from Heralath Fallowbrook", section="In Razorfen Kraul"}, -- 3
      {t="C", q=1142, name="Mortality Wanes", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="In Razorfen Kraul: Get Treshala's Pendant", section="In Razorfen Kraul"}, -- 4
      {t="A", q=1144, name="Willix the Importer", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", target={kind="npc", id=4508, name="Willix the Importer"}, note="Inside Razorfen Kraul - from Willix the Importer", section="In Razorfen Kraul"}, -- 5
      {t="T", q=1144, name="Willix the Importer", level=30, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", target={kind="npc", id=4508, name="Willix the Importer"}, note="Inside Razorfen Kraul - to Willix the Importer", section="In Razorfen Kraul"}, -- 6
      {t="C", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=42.3, y=89.9, zoneName="The Barrens", note="In Razorfen Kraul: Collect 6 Blueleaf Tuber, Get Crate With Holes, Get Snufflenose Owner's Manual, Get Snufflenose Command Stick", section="In Razorfen Kraul"}, -- 7
      {t="T", q=1221, name="Blueleaf Tubers", level=26, mapID=1413, x=62.4, y=37.6, zoneName="The Barrens", target={kind="npc", id=3446, name="Mebok Mizzyrix"}, section="Hand them in"}, -- 8
      {t="T", q=1142, name="Mortality Wanes", level=30, mapID=1457, x=69.5, y=67.8, zoneName="Darnassus", target={kind="npc", id=4521, name="Treshala Fallowbrook"}, section="Hand them in"}, -- 9
    },
  },
  ["dungeon:sm"] = { kind="dungeon", dungeon="sm", name="Scarlet Monastery", min=30, max=45, level=37, questIds={1050, 1053, 96800},
    steps = {
      {t="A", q=1050, name="Mythology of the Titans", level=38, mapID=1455, x=75, y=12.5, zoneName="Ironforge", target={kind="npc", id=3979, name="Librarian Mae Paledust"}, section="Pick up the quests"}, -- 1
      {t="A", q=96800, name="Past Due", level=38, foreverOnly=true, mapID=1421, x=69.8, y=47.5, zoneName="Silverpine Forest", target={kind="npc", id=264265, name="Magus Olvek"}, section="Pick up the quests"}, -- 2
      {t="A", q=261, name="Down the Scarlet Path", level=39, mapID=1442, x=41, y=83, zoneName="Stonetalon Mountains", target={kind="npc", id=1182, name="Brother Anton"}, section="Pick up the quests"}, -- 3
      {t="C", q=261, name="Down the Scarlet Path", level=39, mapID=1443, x=64, y=81.5, zoneName="Desolace", note="Kill 30 Undead Ravager", section="Pick up the quests"}, -- 4
      {t="T", q=261, name="Down the Scarlet Path", level=39, mapID=1442, x=41, y=83, zoneName="Stonetalon Mountains", target={kind="npc", id=1182, name="Brother Anton"}, section="Pick up the quests"}, -- 5
      {t="A", q=1052, name="Down the Scarlet Path", level=40, mapID=1442, x=41, y=83, zoneName="Stonetalon Mountains", target={kind="npc", id=1182, name="Brother Anton"}, section="Pick up the quests"}, -- 6
      {t="T", q=1052, name="Down the Scarlet Path", level=40, mapID=1424, x=51.5, y=58.4, zoneName="Hillsbrad Foothills", target={kind="npc", id=3980, name="Raleigh the Devout"}, section="Pick up the quests"}, -- 7
      {t="A", q=1053, name="In the Name of the Light", level=40, mapID=1424, x=51.5, y=58.4, zoneName="Hillsbrad Foothills", target={kind="npc", id=3980, name="Raleigh the Devout"}, section="Pick up the quests"}, -- 8
      {t="D", dungeonName="Scarlet Monastery", text="go in: 3 quests", mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", section="In Scarlet Monastery"}, -- 9
      {t="C", q=1050, name="Mythology of the Titans", level=38, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Get Mythology of the Titans", section="In Scarlet Monastery"}, -- 10
      {t="C", q=1053, name="In the Name of the Light", level=40, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Kill High Inquisitor Whitemane, Kill Scarlet Commander Mograine, Kill Herod, Kill Houndmaster Loksey", section="In Scarlet Monastery"}, -- 11
      {t="C", q=96800, name="Past Due", level=38, foreverOnly=true, mapID=1420, x=82.6, y=33.8, zoneName="Tirisfal Glades", note="In Scarlet Monastery: Get The Lost Magic of the Runemasters", section="In Scarlet Monastery"}, -- 12
      {t="T", q=96800, name="Past Due", level=38, foreverOnly=true, mapID=1421, x=69.8, y=47.5, zoneName="Silverpine Forest", target={kind="npc", id=264265, name="Magus Olvek"}, section="Hand them in"}, -- 13
      {t="T", q=1053, name="In the Name of the Light", level=40, mapID=1424, x=51.5, y=58.4, zoneName="Hillsbrad Foothills", target={kind="npc", id=3980, name="Raleigh the Devout"}, section="Hand them in"}, -- 14
      {t="T", q=1050, name="Mythology of the Titans", level=38, mapID=1455, x=75, y=12.5, zoneName="Ironforge", target={kind="npc", id=3979, name="Librarian Mae Paledust"}, section="Hand them in"}, -- 15
    },
  },
  ["dungeon:drowned"] = { kind="dungeon", dungeon="drowned", name="The Drowned City", min=35, max=40, level=37, questIds={95787, 95788, 95789, 95791, 97130},
    steps = {
      {t="A", q=203, name="The Second Rebellion", level=33, mapID=1431, x=38.5, y=88.5, zoneName="Duskwood", target={kind="npc", id=733, name="Sergeant Yohwa"}, section="Pick up the quests"}, -- 1
      {t="C", q=203, name="The Second Rebellion", level=33, mapID=1434, x=43.6, y=9.7, zoneName="Stranglethorn Vale", note="Kill 15 Kurzen Jungle Fighter", section="Pick up the quests"}, -- 2
      {t="T", q=203, name="The Second Rebellion", level=33, mapID=1431, x=38.5, y=88.5, zoneName="Duskwood", target={kind="npc", id=733, name="Sergeant Yohwa"}, section="Pick up the quests"}, -- 3
      {t="A", q=204, name="Bad Medicine", level=34, mapID=1431, x=38.5, y=88.5, zoneName="Duskwood", target={kind="npc", id=733, name="Sergeant Yohwa"}, section="Pick up the quests"}, -- 4
      {t="C", q=204, name="Bad Medicine", level=34, mapID=1434, x=43.9, y=7.1, zoneName="Stranglethorn Vale", note="Collect 7 Jungle Remedy, Get Venom Fern Extract", section="Pick up the quests"}, -- 5
      {t="T", q=204, name="Bad Medicine", level=34, mapID=1431, x=38.5, y=88.5, zoneName="Duskwood", target={kind="npc", id=733, name="Sergeant Yohwa"}, section="Pick up the quests"}, -- 6
      {t="A", q=207, name="Kurzen's Mystery", level=38, mapID=1431, x=38, y=89.1, zoneName="Duskwood", target={kind="npc", id=739, name="Brother Nimetz"}, section="Pick up the quests"}, -- 7
      {t="C", q=207, name="Kurzen's Mystery", level=38, mapID=1434, x=29.5, y=19.1, zoneName="Stranglethorn Vale", note="Get The First Troll Legend, Get The Second Troll Legend, Get The Third Troll Legend, Get The Fourth Troll Legend", section="Pick up the quests"}, -- 8
      {t="T", q=207, name="Kurzen's Mystery", level=38, mapID=1431, x=38, y=89.1, zoneName="Duskwood", target={kind="npc", id=739, name="Brother Nimetz"}, section="Pick up the quests"}, -- 9
      {t="A", q=205, name="Troll Witchery", level=40, mapID=1431, x=38, y=89.1, zoneName="Duskwood", target={kind="npc", id=739, name="Brother Nimetz"}, section="Pick up the quests"}, -- 10
      {t="C", q=205, name="Troll Witchery", level=40, mapID=1434, x=46.5, y=30, zoneName="Stranglethorn Vale", note="Collect 4 Skullsplitter Fetish", section="Pick up the quests"}, -- 11
      {t="T", q=205, name="Troll Witchery", level=40, mapID=1431, x=38, y=89.1, zoneName="Duskwood", target={kind="npc", id=739, name="Brother Nimetz"}, section="Pick up the quests"}, -- 12
      {t="A", q=95786, name="An Acquaintance in Southshore", level=40, foreverOnly=true, mapID=1431, x=38, y=89.1, zoneName="Duskwood", target={kind="npc", id=739, name="Brother Nimetz"}, section="Pick up the quests"}, -- 13
      {t="A", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 14
      {t="A", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 15
      {t="T", q=95786, name="An Acquaintance in Southshore", level=40, foreverOnly=true, mapID=1424, x=50.6, y=57.1, zoneName="Hillsbrad Foothills", target={kind="npc", id=2277, name="Loremaster Dibbs"}, section="Pick up the quests"}, -- 16
      {t="A", q=95787, name="Take Two With Water", level=40, foreverOnly=true, mapID=1424, x=50.6, y=57.1, zoneName="Hillsbrad Foothills", target={kind="npc", id=2277, name="Loremaster Dibbs"}, section="Pick up the quests"}, -- 17
      {t="A", q=95788, name="Magics of the Drowned City", level=40, foreverOnly=true, mapID=1424, x=50.6, y=57.1, zoneName="Hillsbrad Foothills", target={kind="npc", id=2277, name="Loremaster Dibbs"}, section="Pick up the quests"}, -- 18
      {t="A", q=97130, name="Ancient Gurubashi Secrets", level=40, foreverOnly=true, mapID=1421, x=73.7, y=55.3, zoneName="Silverpine Forest", target={kind="npc", id=31439, name="Archmage Timear"}, section="Pick up the quests"}, -- 19
      {t="D", dungeonName="The Drowned City", text="go in: 5 quests", mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="Sunken Hollow, an underwater cave west of the Vile Reef (swim from Grom'gol)", section="In The Drowned City"}, -- 20
      {t="C", q=95787, name="Take Two With Water", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Get The First Tablet of I'lalai, Get The Second Tablet of I'lalai, Get The Third Tablet of I'lalai, Get The Fourth Tablet of I'lalai", section="In The Drowned City"}, -- 21
      {t="C", q=95788, name="Magics of the Drowned City", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Collect 5 I'lalai Fetish", section="In The Drowned City"}, -- 22
      {t="C", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Collect 10 Voodoo-Infused Artifact", section="In The Drowned City"}, -- 23
      {t="C", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Kill Captain Dreadrise, Kill 3 Saltseer Coroner", section="In The Drowned City"}, -- 24
      {t="C", q=97130, name="Ancient Gurubashi Secrets", level=40, foreverOnly=true, mapID=1434, x=21.4, y=27.8, zoneName="Stranglethorn Vale", note="In The Drowned City: Get Ancient Gurubashi Idol", section="In The Drowned City"}, -- 25
      {t="T", q=95789, name="Shady Saltseers", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Hand them in"}, -- 26
      {t="T", q=95791, name="The Saltseer Captain", level=40, foreverOnly=true, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Hand them in"}, -- 27
      {t="T", q=95787, name="Take Two With Water", level=40, foreverOnly=true, mapID=1424, x=50.6, y=57.1, zoneName="Hillsbrad Foothills", target={kind="npc", id=2277, name="Loremaster Dibbs"}, section="Hand them in"}, -- 28
      {t="T", q=95788, name="Magics of the Drowned City", level=40, foreverOnly=true, mapID=1424, x=50.6, y=57.1, zoneName="Hillsbrad Foothills", target={kind="npc", id=2277, name="Loremaster Dibbs"}, section="Hand them in"}, -- 29
      {t="T", q=97130, name="Ancient Gurubashi Secrets", level=40, foreverOnly=true, mapID=1421, x=73.7, y=55.3, zoneName="Silverpine Forest", target={kind="npc", id=31439, name="Archmage Timear"}, section="Hand them in"}, -- 30
    },
  },
  ["dungeon:rfd"] = { kind="dungeon", dungeon="rfd", name="Razorfen Downs", min=37, max=46, level=40, questIds={3523, 3636, 6626, 96773},
    steps = {
      {t="A", q=6626, name="A Host of Evil", level=35, mapID=1441, x=43.4, y=28.5, zoneName="Thousand Needles", target={kind="npc", id=12866, name="Myriam Moonsinger"}, section="Pick up the quests"}, -- 1
      {t="A", q=3636, name="Bring the Light", level=42, mapID=1453, x=50.3, y=45.5, zoneName="Stormwind City", target={kind="npc", id=1284, name="Archbishop Benedictus"}, section="Pick up the quests"}, -- 2
      {t="A", q=96773, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Pick up the quests"}, -- 3
      {t="D", dungeonName="Razorfen Downs", text="go in: 4 quests", mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="Later: Extinguishing the Idol (after Scourge of the Downs), Agamaggan's Blood (after 9 quests from Strange Pylons)", section="In Razorfen Downs"}, -- 4
      {t="T", q=3523, name="Scourge of the Downs", level=37, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", target={kind="npc", id=8516, name="Belnistrasz"}, note="Inside Razorfen Downs - to Belnistrasz", section="In Razorfen Downs"}, -- 5
      {t="C", q=3636, name="Bring the Light", level=42, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Kill Amnennar the Coldbringer", section="In Razorfen Downs"}, -- 6
      {t="C", q=6626, name="A Host of Evil", level=35, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Kill 8 Razorfen Battleguard, Kill 8 Razorfen Thornweaver, Kill 8 Death's Head Cultist", section="In Razorfen Downs"}, -- 7
      {t="C", q=96773, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1413, x=50.8, y=92.8, zoneName="The Barrens", note="In Razorfen Downs: Get The Coldbringer's Eye", section="In Razorfen Downs"}, -- 8
      {t="T", q=6626, name="A Host of Evil", level=35, mapID=1441, x=43.4, y=28.5, zoneName="Thousand Needles", target={kind="npc", id=12866, name="Myriam Moonsinger"}, section="Hand them in"}, -- 9
      {t="T", q=3636, name="Bring the Light", level=42, mapID=1453, x=50.3, y=45.5, zoneName="Stormwind City", target={kind="npc", id=1284, name="Archbishop Benedictus"}, section="Hand them in"}, -- 10
      {t="T", q=96773, name="The Coldbringer's Eye", level=41, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Hand them in"}, -- 11
    },
  },
  ["dungeon:kroldok"] = { kind="dungeon", dungeon="kroldok", name="Krol'dok Stronghold", min=40, max=45, level=42, questIds={94980, 94982, 94984, 94998, 96771},
    steps = {
      {t="A", q=94983, name="Twilight Mementos", level=42, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 1
      {t="C", q=94983, name="Twilight Mementos", level=42, foreverOnly=true, note="Collect 8 Twilight Bangle", section="Pick up the quests"}, -- 2
      {t="T", q=94983, name="Twilight Mementos", level=42, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 3
      {t="A", q=94997, name="Lingering Essence", level=42, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 4
      {t="A", q=94879, name="Scraps of Knowledge", level=40, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 5
      {t="A", q=94881, name="Curious Trinkets", level=38, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 6
      {t="T", q=94997, name="Lingering Essence", level=42, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 7
      {t="A", q=94998, name="Curios of Curiosity", level=42, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 8
      {t="C", q=94881, name="Curious Trinkets", level=38, foreverOnly=true, mapID=2548, x=51.7, y=54.1, zoneName="Riverglades", note="Collect 25 Twilight Charm", section="Pick up the quests"}, -- 9
      {t="C", q=94879, name="Scraps of Knowledge", level=40, foreverOnly=true, mapID=2548, x=50.9, y=49.3, zoneName="Riverglades", note="Collect 5 Twilight Page", section="Pick up the quests"}, -- 10
      {t="T", q=94879, name="Scraps of Knowledge", level=40, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 11
      {t="T", q=94881, name="Curious Trinkets", level=38, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 12
      {t="A", q=94907, name="A Small Favor", level=44, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 13
      {t="A", q=94886, name="The Western Front", level=44, foreverOnly=true, mapID=2548, x=66.7, y=81, zoneName="Riverglades", target={kind="npc", id=257558, name="Demar Brant"}, section="Pick up the quests"}, -- 14
      {t="T", q=94886, name="The Western Front", level=44, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 15
      {t="A", q=94888, name="No Soldier Left Behind", level=44, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 16
      {t="T", q=94888, name="No Soldier Left Behind", level=44, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 17
      {t="A", q=94889, name="Carving a Path", level=44, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 18
      {t="C", q=94889, name="Carving a Path", level=44, foreverOnly=true, mapID=2548, x=30.5, y=48.9, zoneName="Riverglades", note="Kill 8 Twilight Fanatic, Kill 8 Twilight Corrupter, Kill 8 Twilight Champion", section="Pick up the quests"}, -- 19
      {t="T", q=94889, name="Carving a Path", level=44, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 20
      {t="A", q=94890, name="Bring Me His Head", level=46, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 21
      {t="C", q=94907, name="A Small Favor", level=44, foreverOnly=true, mapID=2548, x=26.6, y=47.8, zoneName="Riverglades", note="Kill Twilight Thrall", section="Pick up the quests"}, -- 22
      {t="C", q=94890, name="Bring Me His Head", level=46, foreverOnly=true, mapID=2548, x=25.9, y=44.2, zoneName="Riverglades", note="Get Kilgar's Head", section="Pick up the quests"}, -- 23
      {t="T", q=94890, name="Bring Me His Head", level=46, foreverOnly=true, mapID=2548, x=30.7, y=49.1, zoneName="Riverglades", target={kind="npc", id=258023, name="Sergeant Riftan"}, section="Pick up the quests"}, -- 24
      {t="A", q=94982, name="Eye of Mugg", level=45, foreverOnly=true, mapID=2548, x=66.7, y=81, zoneName="Riverglades", target={kind="npc", id=257558, name="Demar Brant"}, section="Pick up the quests"}, -- 25
      {t="T", q=94907, name="A Small Favor", level=44, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 26
      {t="A", q=94984, name="Tome of Twilight", level=44, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Pick up the quests"}, -- 27
      {t="A", q=96771, name="Vengeance of the Highborne", level=45, foreverOnly=true, mapID=1421, x=75.4, y=49.9, zoneName="Silverpine Forest", target={kind="npc", id=268425, name="Ranath Nightstride"}, section="Pick up the quests"}, -- 28
      {t="D", dungeonName="Krol'dok Stronghold", text="go in: 5 quests", mapID=2548, x=37.5, y=37.2, zoneName="Riverglades", note="A small cave west of the fortress gates\nLater: Key Ingredients (after Krol'dok Moulding)", section="In Krol'dok Stronghold"}, -- 29
      {t="C", q=94982, name="Eye of Mugg", level=45, foreverOnly=true, mapID=2548, x=37.5, y=37.2, zoneName="Riverglades", note="In Krol'dok Stronghold: Get Eye of Mugg", section="In Krol'dok Stronghold"}, -- 30
      {t="C", q=94984, name="Tome of Twilight", level=44, foreverOnly=true, mapID=2548, x=37.5, y=37.2, zoneName="Riverglades", note="In Krol'dok Stronghold: Get Tome of Twilight", section="In Krol'dok Stronghold"}, -- 31
      {t="C", q=96771, name="Vengeance of the Highborne", level=45, foreverOnly=true, mapID=2548, x=37.5, y=37.2, zoneName="Riverglades", note="In Krol'dok Stronghold: Kill Zalfan Moonshadow", section="In Krol'dok Stronghold"}, -- 32
      {t="T", q=94980, name="Krol'dok Moulding", level=41, foreverOnly=true, mapID=2548, x=64.5, y=82, zoneName="Riverglades", target={kind="npc", id=259250, name="Alphonse Dumas"}, section="Hand them in"}, -- 33
      {t="T", q=94998, name="Curios of Curiosity", level=42, foreverOnly=true, mapID=2548, x=66.2, y=83.4, zoneName="Riverglades", target={kind="npc", id=259287, name="Melanie Sable"}, section="Hand them in"}, -- 34
      {t="T", q=94984, name="Tome of Twilight", level=44, foreverOnly=true, mapID=2548, x=66.7, y=81.1, zoneName="Riverglades", target={kind="npc", id=257591, name="Ashe Amberhall"}, section="Hand them in"}, -- 35
      {t="T", q=94982, name="Eye of Mugg", level=45, foreverOnly=true, mapID=2548, x=66.7, y=81, zoneName="Riverglades", target={kind="npc", id=257558, name="Demar Brant"}, section="Hand them in"}, -- 36
      {t="T", q=96771, name="Vengeance of the Highborne", level=45, foreverOnly=true, mapID=1421, x=75.4, y=49.9, zoneName="Silverpine Forest", target={kind="npc", id=268425, name="Ranath Nightstride"}, section="Hand them in"}, -- 37
    },
  },
  ["dungeon:ulda"] = { kind="dungeon", dungeon="ulda", name="Uldaman", min=41, max=51, level=42, questIds={17, 704, 709, 1139, 1360, 2198, 2199, 2200, 2201, 2240, 2278, 2398, 2418},
    steps = {
      {t="A", q=2418, name="Power Stones", level=36, mapID=1418, x=42.4, y=52.9, zoneName="Badlands", target={kind="npc", id=2817, name="Rigglefuzz"}, section="Pick up the quests"}, -- 1
      {t="A", q=720, name="A Sign of Hope", level=35, mapID=1418, x=53, y=33.9, zoneName="Badlands", target={kind="object", id=2868, name="Crumpled Map"}, section="Pick up the quests"}, -- 2
      {t="T", q=720, name="A Sign of Hope", level=35, mapID=1418, x=53.4, y=43.4, zoneName="Badlands", target={kind="npc", id=2910, name="Prospector Ryedol"}, section="Pick up the quests"}, -- 3
      {t="A", q=721, name="A Sign of Hope", level=35, mapID=1418, x=53.4, y=43.4, zoneName="Badlands", target={kind="npc", id=2910, name="Prospector Ryedol"}, section="Pick up the quests"}, -- 4
      {t="A", q=709, name="Solution to Doom", level=40, mapID=1418, x=51.2, y=76.8, zoneName="Badlands", target={kind="npc", id=2785, name="Theldurin the Lost"}, section="Pick up the quests"}, -- 5
      {t="T", q=721, name="A Sign of Hope", level=35, mapID=1432, x=37.3, y=85.8, zoneName="Loch Modan", target={kind="npc", id=2909, name="Hammertoe Grez"}, section="Pick up the quests"}, -- 6
      {t="A", q=722, name="Amulet of Secrets", level=40, mapID=1432, x=37.3, y=85.8, zoneName="Loch Modan", target={kind="npc", id=2909, name="Hammertoe Grez"}, section="Pick up the quests"}, -- 7
      {t="C", q=722, name="Amulet of Secrets", level=40, mapID=1418, x=39, y=19.7, zoneName="Badlands", note="Get Hammertoe's Amulet", section="Pick up the quests"}, -- 8
      {t="T", q=722, name="Amulet of Secrets", level=40, mapID=1432, x=37.3, y=85.8, zoneName="Loch Modan", target={kind="npc", id=2909, name="Hammertoe Grez"}, section="Pick up the quests"}, -- 9
      {t="A", q=723, name="Prospect of Faith", level=40, mapID=1432, x=37.3, y=85.8, zoneName="Loch Modan", target={kind="npc", id=2909, name="Hammertoe Grez"}, section="Pick up the quests"}, -- 10
      {t="T", q=723, name="Prospect of Faith", level=40, mapID=1418, x=53.4, y=43.4, zoneName="Badlands", target={kind="npc", id=2910, name="Prospector Ryedol"}, section="Pick up the quests"}, -- 11
      {t="A", q=724, name="Prospect of Faith", level=40, mapID=1418, x=53.4, y=43.4, zoneName="Badlands", target={kind="npc", id=2910, name="Prospector Ryedol"}, section="Pick up the quests"}, -- 12
      {t="A", q=738, name="Find Agmond", level=38, mapID=1432, x=65.9, y=65.6, zoneName="Loch Modan", target={kind="npc", id=1344, name="Prospector Ironband"}, section="Pick up the quests"}, -- 13
      {t="A", q=2500, name="Badlands Reagent Run", level=39, mapID=1432, x=37.1, y=49.4, zoneName="Loch Modan", target={kind="npc", id=1470, name="Ghak Healtouch"}, section="Pick up the quests"}, -- 14
      {t="C", q=2500, name="Badlands Reagent Run", level=39, mapID=1418, x=55, y=13.8, zoneName="Badlands", note="Collect 5 Buzzard Gizzard, Collect 10 Crag Coyote Fang, Collect 5 Rock Elemental Shard", section="Pick up the quests"}, -- 15
      {t="T", q=738, name="Find Agmond", level=38, mapID=1418, x=50.9, y=62.4, zoneName="Badlands", target={kind="object", id=2875, name="Battered Dwarven Skeleton"}, section="Pick up the quests"}, -- 16
      {t="A", q=739, name="Murdaloc", level=42, mapID=1418, x=50.9, y=62.4, zoneName="Badlands", target={kind="object", id=2875, name="Battered Dwarven Skeleton"}, section="Pick up the quests"}, -- 17
      {t="C", q=739, name="Murdaloc", level=42, mapID=1418, x=49.6, y=66.3, zoneName="Badlands", note="Kill Murdaloc, Kill 12 Stonevault Bonesnapper", section="Pick up the quests"}, -- 18
      {t="T", q=739, name="Murdaloc", level=42, mapID=1432, x=65.9, y=65.6, zoneName="Loch Modan", target={kind="npc", id=1344, name="Prospector Ironband"}, section="Pick up the quests"}, -- 19
      {t="A", q=704, name="Agmond's Fate", level=38, mapID=1432, x=65.9, y=65.6, zoneName="Loch Modan", target={kind="npc", id=1344, name="Prospector Ironband"}, section="Pick up the quests"}, -- 20
      {t="T", q=2500, name="Badlands Reagent Run", level=39, mapID=1432, x=37.1, y=49.4, zoneName="Loch Modan", target={kind="npc", id=1470, name="Ghak Healtouch"}, section="Pick up the quests"}, -- 21
      {t="A", q=17, name="Uldaman Reagent Run", level=42, mapID=1432, x=37.1, y=49.4, zoneName="Loch Modan", target={kind="npc", id=1470, name="Ghak Healtouch"}, section="Pick up the quests"}, -- 22
      {t="T", q=724, name="Prospect of Faith", level=40, mapID=1455, x=77.5, y=11.8, zoneName="Ironforge", target={kind="npc", id=2916, name="Historian Karnik"}, section="Pick up the quests"}, -- 23
      {t="A", q=725, name="Passing Word of a Threat", level=40, mapID=1455, x=77.5, y=11.8, zoneName="Ironforge", target={kind="npc", id=2916, name="Historian Karnik"}, section="Pick up the quests"}, -- 24
      {t="T", q=725, name="Passing Word of a Threat", level=40, mapID=1455, x=77.3, y=9.7, zoneName="Ironforge", target={kind="npc", id=2918, name="Advisor Belgrum"}, section="Pick up the quests"}, -- 25
      {t="A", q=726, name="Passing Word of a Threat", level=40, mapID=1455, x=77.3, y=9.7, zoneName="Ironforge", target={kind="npc", id=2918, name="Advisor Belgrum"}, section="Pick up the quests"}, -- 26
      {t="T", q=726, name="Passing Word of a Threat", level=40, mapID=1455, x=77.5, y=11.8, zoneName="Ironforge", target={kind="npc", id=2916, name="Historian Karnik"}, section="Pick up the quests"}, -- 27
      {t="A", q=762, name="An Ambassador of Evil", level=44, mapID=1455, x=77.5, y=11.8, zoneName="Ironforge", target={kind="npc", id=2916, name="Historian Karnik"}, section="Pick up the quests"}, -- 28
      {t="A", q=2398, name="The Lost Dwarves", level=40, mapID=1455, x=74.6, y=11.7, zoneName="Ironforge", target={kind="npc", id=1356, name="Prospector Stormpike"}, section="Pick up the quests"}, -- 29
      {t="A", q=1360, name="Reclaimed Treasures", level=43, mapID=1455, x=74.2, y=9.4, zoneName="Ironforge", target={kind="npc", id=6294, name="Krom Stoutarm"}, section="Pick up the quests"}, -- 30
      {t="C", q=762, name="An Ambassador of Evil", level=44, mapID=1418, x=42.1, y=28.9, zoneName="Badlands", note="Get Ambassador Infernus' Bracer", section="Pick up the quests"}, -- 31
      {t="T", q=762, name="An Ambassador of Evil", level=44, mapID=1455, x=77.3, y=9.7, zoneName="Ironforge", target={kind="npc", id=2918, name="Advisor Belgrum"}, section="Pick up the quests"}, -- 32
      {t="A", q=1139, name="The Lost Tablets of Will", level=45, mapID=1455, x=77.3, y=9.7, zoneName="Ironforge", target={kind="npc", id=2918, name="Advisor Belgrum"}, section="Pick up the quests"}, -- 33
      {t="D", dungeonName="Uldaman", text="go in: 13 quests", mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="Later: Restoring the Necklace (after The Shattered Necklace)", section="In Uldaman"}, -- 34
      {t="C", q=17, name="Uldaman Reagent Run", level=42, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 12 Magenta Fungus Cap", section="In Uldaman"}, -- 35
      {t="C", q=704, name="Agmond's Fate", level=38, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 4 Carved Stone Urn", section="In Uldaman"}, -- 36
      {t="C", q=709, name="Solution to Doom", level=40, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Tablet of Ryun'eh", section="In Uldaman"}, -- 37
      {t="C", q=1139, name="The Lost Tablets of Will", level=45, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Tablet of Will", section="In Uldaman"}, -- 38
      {t="C", q=1360, name="Reclaimed Treasures", level=43, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Krom Stoutarm's Treasure", section="In Uldaman"}, -- 39
      {t="C", q=2199, name="Lore for a Price", level=41, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 5 Silver Bar", section="In Uldaman"}, -- 40
      {t="T", q=2200, name="Back to Uldaman", level=42, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="npc", id=6912, name="Remains of a Paladin"}, note="Inside Uldaman - to Remains of a Paladin", section="In Uldaman"}, -- 41
      {t="C", q=2201, name="Find the Gems", level=43, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Get Shattered Necklace Ruby, Get Shattered Necklace Sapphire, Get Shattered Necklace Topaz", section="In Uldaman"}, -- 42
      {t="T", q=2201, name="Find the Gems", level=43, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="object", id=112877, name="Talvash's Scrying Bowl"}, note="Inside Uldaman - to Talvash's Scrying Bowl", section="In Uldaman"}, -- 43
      {t="A", q=2240, name="The Hidden Chamber", level=40, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="npc", id=6906, name="Baelog"}, note="Inside Uldaman - from Baelog", section="In Uldaman"}, -- 44
      {t="A", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="object", id=131474, name="The Discs of Norgannon"}, note="Inside Uldaman - from The Discs of Norgannon", section="In Uldaman"}, -- 45
      {t="C", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Kill Lore Keeper of Norgannon", section="In Uldaman"}, -- 46
      {t="T", q=2278, name="The Platinum Discs", level=47, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="object", id=131474, name="The Discs of Norgannon"}, note="Inside Uldaman - to The Discs of Norgannon", section="In Uldaman"}, -- 47
      {t="T", q=2398, name="The Lost Dwarves", level=40, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", target={kind="npc", id=6906, name="Baelog"}, note="Inside Uldaman - to Baelog", section="In Uldaman"}, -- 48
      {t="C", q=2418, name="Power Stones", level=36, mapID=1418, x=44.6, y=12.1, zoneName="Badlands", note="In Uldaman: Collect 8 Dentrium Power Stone, Collect 8 An'Alleum Power Stone", section="In Uldaman"}, -- 49
      {t="T", q=2418, name="Power Stones", level=36, mapID=1418, x=42.4, y=52.9, zoneName="Badlands", target={kind="npc", id=2817, name="Rigglefuzz"}, section="Hand them in"}, -- 50
      {t="T", q=709, name="Solution to Doom", level=40, mapID=1418, x=51.2, y=76.8, zoneName="Badlands", target={kind="npc", id=2785, name="Theldurin the Lost"}, section="Hand them in"}, -- 51
      {t="T", q=704, name="Agmond's Fate", level=38, mapID=1432, x=65.9, y=65.6, zoneName="Loch Modan", target={kind="npc", id=1344, name="Prospector Ironband"}, section="Hand them in"}, -- 52
      {t="T", q=17, name="Uldaman Reagent Run", level=42, mapID=1432, x=37.1, y=49.4, zoneName="Loch Modan", target={kind="npc", id=1470, name="Ghak Healtouch"}, section="Hand them in"}, -- 53
      {t="T", q=1139, name="The Lost Tablets of Will", level=45, mapID=1455, x=77.3, y=9.7, zoneName="Ironforge", target={kind="npc", id=2918, name="Advisor Belgrum"}, section="Hand them in"}, -- 54
      {t="T", q=2240, name="The Hidden Chamber", level=40, mapID=1455, x=74.6, y=11.7, zoneName="Ironforge", target={kind="npc", id=1356, name="Prospector Stormpike"}, section="Hand them in"}, -- 55
      {t="T", q=1360, name="Reclaimed Treasures", level=43, mapID=1455, x=74.2, y=9.4, zoneName="Ironforge", target={kind="npc", id=6294, name="Krom Stoutarm"}, section="Hand them in"}, -- 56
      {t="T", q=2198, name="The Shattered Necklace", level=41, mapID=1455, x=36.4, y=3.7, zoneName="Ironforge", target={kind="npc", id=6826, name="Talvash del Kissel"}, section="Hand them in"}, -- 57
      {t="T", q=2199, name="Lore for a Price", level=41, mapID=1455, x=36.4, y=3.7, zoneName="Ironforge", target={kind="npc", id=6826, name="Talvash del Kissel"}, section="Hand them in"}, -- 58
    },
  },
  ["dungeon:zf"] = { kind="dungeon", dungeon="zf", name="Zul'Farrak", min=44, max=54, level=45, questIds={2768, 2770, 2846, 2861, 2864, 2865, 2991, 3042, 3527, 96770},
    steps = {
      {t="A", q=2846, name="Tiara of the Deep", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Pick up the quests"}, -- 1
      {t="A", q=2770, name="Gahz'rilla", level=50, mapID=1441, x=78.1, y=77.1, zoneName="Thousand Needles", target={kind="npc", id=4453, name="Wizzle Brassbolts"}, section="Pick up the quests"}, -- 2
      {t="A", q=2865, name="Scarab Shells", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Pick up the quests"}, -- 3
      {t="A", q=3042, name="Troll Temper", level=45, mapID=1446, x=51.4, y=28.7, zoneName="Tanaris", target={kind="npc", id=7804, name="Trenton Lighthammer"}, section="Pick up the quests"}, -- 4
      {t="A", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=52.5, y=28.5, zoneName="Tanaris", target={kind="npc", id=7407, name="Chief Engineer Bilgewhizzle"}, section="Pick up the quests"}, -- 5
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 6
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 7
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 8
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 9
      {t="A", q=2861, name="Tabetha's Task", level=46, mapID=1458, x=85.1, y=10.1, zoneName="Undercity", target={kind="npc", id=4568, name="Anastasia Hartwell"}, section="Pick up the quests"}, -- 10
      {t="A", q=96770, name="The Witch Doctor's Head", level=46, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Pick up the quests"}, -- 11
      {t="A", q=2988, name="Witherbark Cages", level=45, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 12
      {t="C", q=2988, name="Witherbark Cages", level=45, mapID=1425, x=23.3, y=58.8, zoneName="The Hinterlands", note="Use First Witherbark Cage, Use Second Witherbark Cage, Use Third Witherbark Cage", section="Pick up the quests"}, -- 13
      {t="T", q=2988, name="Witherbark Cages", level=45, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 14
      {t="A", q=2989, name="The Altar of Zul", level=48, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 15
      {t="T", q=2989, name="The Altar of Zul", level=48, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 16
      {t="A", q=2990, name="Thadius Grimshade", level=47, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 17
      {t="T", q=2990, name="Thadius Grimshade", level=47, mapID=1419, x=66.9, y=19.5, zoneName="Blasted Lands", target={kind="npc", id=8022, name="Thadius Grimshade"}, section="Pick up the quests"}, -- 18
      {t="A", q=2991, name="Nekrum's Medallion", level=47, mapID=1419, x=66.9, y=19.5, zoneName="Blasted Lands", target={kind="npc", id=8022, name="Thadius Grimshade"}, section="Pick up the quests"}, -- 19
      {t="A", q=2864, name="Tran'rek", level=45, mapID=1434, x=27, y=77.2, zoneName="Stranglethorn Vale", target={kind="npc", id=773, name="Krazek"}, section="Pick up the quests"}, -- 20
      {t="D", dungeonName="Zul'Farrak", text="go in: 10 quests", mapID=1446, x=38.7, y=20, zoneName="Tanaris", section="In Zul'Farrak"}, -- 21
      {t="C", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Divino-matic Rod", section="In Zul'Farrak"}, -- 22
      {t="C", q=2770, name="Gahz'rilla", level=50, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Gahz'rilla's Electrified Scale", section="In Zul'Farrak"}, -- 23
      {t="C", q=2846, name="Tiara of the Deep", level=46, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Tiara of the Deep", section="In Zul'Farrak"}, -- 24
      {t="C", q=2865, name="Scarab Shells", level=45, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Collect 5 Uncracked Scarab Shell", section="In Zul'Farrak"}, -- 25
      {t="C", q=2991, name="Nekrum's Medallion", level=47, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Nekrum's Medallion", section="In Zul'Farrak"}, -- 26
      {t="C", q=3042, name="Troll Temper", level=45, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Collect 20 Troll Temper", section="In Zul'Farrak"}, -- 27
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="In Zul'Farrak"}, -- 28
      {t="C", q=96770, name="The Witch Doctor's Head", level=46, foreverOnly=true, mapID=1446, x=38.7, y=20, zoneName="Tanaris", note="In Zul'Farrak: Get Zum'rah's Head", section="In Zul'Farrak"}, -- 29
      {t="T", q=2864, name="Tran'rek", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Hand them in"}, -- 30
      {t="T", q=2865, name="Scarab Shells", level=45, mapID=1446, x=51.6, y=26.8, zoneName="Tanaris", target={kind="npc", id=7876, name="Tran'rek"}, section="Hand them in"}, -- 31
      {t="T", q=3042, name="Troll Temper", level=45, mapID=1446, x=51.4, y=28.7, zoneName="Tanaris", target={kind="npc", id=7804, name="Trenton Lighthammer"}, section="Hand them in"}, -- 32
      {t="T", q=2768, name="Divino-matic Rod", level=47, mapID=1446, x=52.5, y=28.5, zoneName="Tanaris", target={kind="npc", id=7407, name="Chief Engineer Bilgewhizzle"}, section="Hand them in"}, -- 33
      {t="T", q=2770, name="Gahz'rilla", level=50, mapID=1441, x=78.1, y=77.1, zoneName="Thousand Needles", target={kind="npc", id=4453, name="Wizzle Brassbolts"}, section="Hand them in"}, -- 34
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Hand them in"}, -- 35
      {t="T", q=2846, name="Tiara of the Deep", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Hand them in"}, -- 36
      {t="T", q=2861, name="Tabetha's Task", level=46, mapID=1445, x=46.1, y=57.1, zoneName="Dustwallow Marsh", target={kind="npc", id=6546, name="Tabetha"}, section="Hand them in"}, -- 37
      {t="T", q=2991, name="Nekrum's Medallion", level=47, mapID=1419, x=66.9, y=19.5, zoneName="Blasted Lands", target={kind="npc", id=8022, name="Thadius Grimshade"}, section="Hand them in"}, -- 38
      {t="T", q=96770, name="The Witch Doctor's Head", level=46, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Hand them in"}, -- 39
    },
  },
  ["dungeon:mara"] = { kind="dungeon", dungeon="mara", name="Maraudon", min=46, max=55, level=48, questIds={7028, 7041, 7044, 7046, 7065, 7066, 7067, 7070, 93404},
    steps = {
      {t="A", q=7041, name="Vyletongue Corruption", level=47, mapID=1442, x=42.8, y=83.9, zoneName="Stonetalon Mountains", target={kind="npc", id=11715, name="Talendria"}, section="Pick up the quests"}, -- 1
      {t="A", q=7065, name="Corruption of Earth and Seed", level=51, mapID=1442, x=38.5, y=85.5, zoneName="Stonetalon Mountains", target={kind="npc", id=13698, name="Keeper Marandis"}, section="Pick up the quests"}, -- 2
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
      {t="A", q=7070, name="Shadowshard Fragments", level=42, mapID=1445, x=66.4, y=49.3, zoneName="Dustwallow Marsh", target={kind="npc", id=4967, name="Archmage Tervosh"}, section="Pick up the quests"}, -- 21
      {t="D", dungeonName="Maraudon", text="go in: 9 quests", mapID=1443, x=29.1, y=62.5, zoneName="Desolace", section="In Maraudon"}, -- 22
      {t="C", q=7028, name="Twisted Evils", level=47, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Collect 25 Theradric Crystal Carving", section="In Maraudon"}, -- 23
      {t="C", q=7041, name="Vyletongue Corruption", level=47, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Kill 8 Noxxious Scion, Get Filled Cerulean Vial", section="In Maraudon"}, -- 24
      {t="C", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Get Celebrian Diamond, Get Celebrian Rod", section="In Maraudon"}, -- 25
      {t="T", q=7044, name="Legends of Maraudon", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - to Celebras the Redeemed", section="In Maraudon"}, -- 26
      {t="A", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - from Celebras the Redeemed", section="In Maraudon"}, -- 27
      {t="C", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Use Incantation of Celebras", section="In Maraudon"}, -- 28
      {t="T", q=7046, name="The Scepter of Celebras", level=49, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=13716, name="Celebras the Redeemed"}, note="Inside Maraudon - to Celebras the Redeemed", section="In Maraudon"}, -- 29
      {t="C", q=7065, name="Corruption of Earth and Seed", level=51, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Kill Princess Theradras", section="In Maraudon"}, -- 30
      {t="A", q=7066, name="Seed of Life", level=51, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", target={kind="npc", id=12238, name="Zaetar's Spirit"}, note="Inside Maraudon - from Zaetar's Spirit", section="In Maraudon"}, -- 31
      {t="C", q=7067, name="The Pariah's Instructions", level=48, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Get Amulet of Union", section="In Maraudon"}, -- 32
      {t="C", q=7070, name="Shadowshard Fragments", level=42, mapID=1443, x=29.1, y=62.5, zoneName="Desolace", note="In Maraudon: Collect 10 Shadowshard Fragment", section="In Maraudon"}, -- 33
      {t="T", q=7067, name="The Pariah's Instructions", level=48, mapID=1443, x=50.4, y=86.6, zoneName="Desolace", target={kind="npc", id=13717, name="Centaur Pariah"}, section="Hand them in"}, -- 34
      {t="T", q=7028, name="Twisted Evils", level=47, mapID=1443, x=62.2, y=39.6, zoneName="Desolace", target={kind="npc", id=13656, name="Willow"}, section="Hand them in"}, -- 35
      {t="T", q=7065, name="Corruption of Earth and Seed", level=51, mapID=1442, x=38.5, y=85.5, zoneName="Stonetalon Mountains", target={kind="npc", id=13698, name="Keeper Marandis"}, section="Hand them in"}, -- 36
      {t="T", q=7041, name="Vyletongue Corruption", level=47, mapID=1442, x=42.8, y=83.9, zoneName="Stonetalon Mountains", target={kind="npc", id=11715, name="Talendria"}, section="Hand them in"}, -- 37
      {t="T", q=93404, name="Rot and Regret", level=49, foreverOnly=true, mapID=2652, x=69.7, y=71.8, zoneName="Shen'dralas", target={kind="npc", id=254674, name="Woodwyrd"}, section="Hand them in"}, -- 38
      {t="T", q=7070, name="Shadowshard Fragments", level=42, mapID=1445, x=66.4, y=49.3, zoneName="Dustwallow Marsh", target={kind="npc", id=4967, name="Archmage Tervosh"}, section="Hand them in"}, -- 39
      {t="T", q=7066, name="Seed of Life", level=51, mapID=1450, x=36.2, y=41.8, zoneName="Moonglade", target={kind="npc", id=11832, name="Keeper Remulos"}, section="Hand them in"}, -- 40
    },
  },
  ["dungeon:alcaz"] = { kind="dungeon", dungeon="alcaz", name="Alcaz Island Prison", min=48, max=53, level=50, questIds={95262, 96381, 96772},
    steps = {
      {t="A", q=96381, name="A Bit of Wet Work", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Pick up the quests"}, -- 1
      {t="A", q=95194, name="Our Man in Theramore", level=53, foreverOnly=true, mapID=1453, x=78.3, y=70.7, zoneName="Stormwind City", target={kind="npc", id=332, name="Master Mathias Shaw"}, section="Pick up the quests"}, -- 2
      {t="A", q=96772, name="The Dragon's Journal", level=53, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Pick up the quests"}, -- 3
      {t="T", q=95194, name="Our Man in Theramore", level=53, foreverOnly=true, mapID=1445, x=66.2, y=45.1, zoneName="Dustwallow Marsh", target={kind="npc", id=260146, name="Sully McCleary"}, section="Pick up the quests"}, -- 4
      {t="A", q=95196, name="Watch Yer Back", level=53, foreverOnly=true, mapID=1445, x=66.2, y=45.1, zoneName="Dustwallow Marsh", target={kind="npc", id=260146, name="Sully McCleary"}, section="Pick up the quests"}, -- 5
      {t="T", q=95196, name="Watch Yer Back", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Pick up the quests"}, -- 6
      {t="A", q=95198, name="The Return of the King?", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Pick up the quests"}, -- 7
      {t="T", q=95198, name="The Return of the King?", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Pick up the quests"}, -- 8
      {t="A", q=95262, name="The Secret Prison", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Pick up the quests"}, -- 9
      {t="D", dungeonName="Alcaz Island Prison", text="go in: 3 quests", mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="The basement of the old tower on Alcaz Island\nLater: State Secrets (after The Man in the Iron Chains)", section="In Alcaz Island Prison"}, -- 10
      {t="C", q=95262, name="The Secret Prison", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Kill Blazeroar", section="In Alcaz Island Prison"}, -- 11
      {t="T", q=95262, name="The Secret Prison", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="Inside Alcaz Island Prison", section="In Alcaz Island Prison"}, -- 12
      {t="C", q=96381, name="A Bit of Wet Work", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Kill 15 Strashaz Soldier, Kill 8 Strashaz Enchantress, Get Ca'zass's Head", section="In Alcaz Island Prison"}, -- 13
      {t="C", q=96772, name="The Dragon's Journal", level=53, foreverOnly=true, mapID=1445, x=75.3, y=14.1, zoneName="Dustwallow Marsh", note="In Alcaz Island Prison: Get Zarla's Journal", section="In Alcaz Island Prison"}, -- 14
      {t="T", q=96381, name="A Bit of Wet Work", level=53, foreverOnly=true, mapID=1445, x=63.4, y=42.3, zoneName="Dustwallow Marsh", target={kind="npc", id=260271, name="Sully McCleary"}, section="Hand them in"}, -- 15
      {t="T", q=96772, name="The Dragon's Journal", level=53, foreverOnly=true, mapID=1421, x=73.7, y=55.2, zoneName="Silverpine Forest", target={kind="npc", id=20735, name="Archmage Lan'dalock"}, section="Hand them in"}, -- 16
    },
  },
  ["dungeon:st"] = { kind="dungeon", dungeon="st", name="Sunken Temple", min=50, max=56, level=52, questIds={1446, 1475, 3373, 3446, 3447, 3528, 8733},
    steps = {
      {t="A", q=1448, name="In Search of The Temple", level=43, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Pick up the quests"}, -- 1
      {t="T", q=1448, name="In Search of The Temple", level=43, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Pick up the quests"}, -- 2
      {t="A", q=1449, name="To The Hinterlands", level=43, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Pick up the quests"}, -- 3
      {t="A", q=1446, name="Jammal'an the Prophet", level=53, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Pick up the quests"}, -- 4
      {t="T", q=1449, name="To The Hinterlands", level=43, mapID=1425, x=11.8, y=46.8, zoneName="The Hinterlands", target={kind="npc", id=5635, name="Falstad Wildhammer"}, section="Pick up the quests"}, -- 5
      {t="A", q=1450, name="Gryphon Master Talonaxe", level=43, mapID=1425, x=11.8, y=46.8, zoneName="The Hinterlands", target={kind="npc", id=5635, name="Falstad Wildhammer"}, section="Pick up the quests"}, -- 6
      {t="T", q=1450, name="Gryphon Master Talonaxe", level=43, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 7
      {t="A", q=1451, name="Rhapsody Shindigger", level=43, mapID=1425, x=9.8, y=44.5, zoneName="The Hinterlands", target={kind="npc", id=5636, name="Gryphon Master Talonaxe"}, section="Pick up the quests"}, -- 8
      {t="T", q=1451, name="Rhapsody Shindigger", level=43, mapID=1425, x=26.9, y=48.6, zoneName="The Hinterlands", target={kind="npc", id=5634, name="Rhapsody Shindigger"}, section="Pick up the quests"}, -- 9
      {t="A", q=1452, name="Rhapsody's Kalimdor Kocktail", level=43, mapID=1425, x=26.9, y=48.6, zoneName="The Hinterlands", target={kind="npc", id=5634, name="Rhapsody Shindigger"}, section="Pick up the quests"}, -- 10
      {t="C", q=1452, name="Rhapsody's Kalimdor Kocktail", level=43, mapID=1446, x=49.2, y=37.1, zoneName="Tanaris", note="Collect 3 Roc Gizzard, Collect 3 Ironfur Liver, Collect 3 Groddoc Liver", section="Pick up the quests"}, -- 11
      {t="A", q=3447, name="Secret of the Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 12
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 13
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 14
      {t="A", q=3445, name="The Sunken Temple", level=51, mapID=1444, x=31.8, y=45.6, zoneName="Feralas", target={kind="npc", id=7900, name="Angelas Moonbreeze"}, section="Pick up the quests"}, -- 15
      {t="T", q=3445, name="The Sunken Temple", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 16
      {t="A", q=3444, name="The Stone Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 17
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 18
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 19
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20.1, zoneName="Tanaris", note="Inside Zul'Farrak - Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="Pick up the quests"}, -- 20
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 21
      {t="A", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 22
      {t="C", q=3444, name="The Stone Circle", level=51, mapID=1413, x=62.5, y=38.5, zoneName="The Barrens", note="Get Stone Circle", section="Pick up the quests"}, -- 23
      {t="T", q=3444, name="The Stone Circle", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 24
      {t="A", q=3446, name="Into the Depths", level=51, mapID=1446, x=52.7, y=45.9, zoneName="Tanaris", target={kind="npc", id=7771, name="Marvon Rivetseeker"}, section="Pick up the quests"}, -- 25
      {t="T", q=1452, name="Rhapsody's Kalimdor Kocktail", level=43, mapID=1425, x=26.9, y=48.6, zoneName="The Hinterlands", target={kind="npc", id=5634, name="Rhapsody Shindigger"}, section="Pick up the quests"}, -- 26
      {t="A", q=1469, name="Rhapsody's Tale", level=43, mapID=1425, x=26.9, y=48.6, zoneName="The Hinterlands", target={kind="npc", id=5634, name="Rhapsody Shindigger"}, section="Pick up the quests"}, -- 27
      {t="C", q=4787, name="The Ancient Egg", level=50, mapID=1417, x=81.3, y=26.2, zoneName="Arathi Highlands", note="Get Ancient Egg", section="Pick up the quests"}, -- 28
      {t="T", q=1469, name="Rhapsody's Tale", level=43, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Pick up the quests"}, -- 29
      {t="A", q=1475, name="Into The Temple of Atal'Hakkar", level=50, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Pick up the quests"}, -- 30
      {t="T", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 31
      {t="A", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 32
      {t="D", dungeonName="Sunken Temple", text="go in: 7 quests", mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", section="In Sunken Temple"}, -- 33
      {t="C", q=1446, name="Jammal'an the Prophet", level=53, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Get Head of Jammal'an", section="In Sunken Temple"}, -- 34
      {t="C", q=1475, name="Into The Temple of Atal'Hakkar", level=50, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Collect 10 Atal'ai Tablet", section="In Sunken Temple"}, -- 35
      {t="A", q=3373, name="The Essence of Eranikus", level=55, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="item", id=10454, name="Essence of Eranikus"}, note="Starts from Essence of Eranikus", section="In Sunken Temple"}, -- 36
      {t="T", q=3373, name="The Essence of Eranikus", level=55, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148512, name="Essence Font"}, note="Inside Sunken Temple - to Essence Font", section="In Sunken Temple"}, -- 37
      {t="T", q=3446, name="Into the Depths", level=51, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148836, name="Altar of Hakkar"}, note="Inside Sunken Temple - to Altar of Hakkar", section="In Sunken Temple"}, -- 38
      {t="T", q=3447, name="Secret of the Circle", level=51, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="object", id=148838, name="Idol of Hakkar"}, note="Inside Sunken Temple - to Idol of Hakkar", section="In Sunken Temple"}, -- 39
      {t="C", q=3528, name="The God Hakkar", level=53, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", note="In Sunken Temple: Get Filled Egg of Hakkar", section="In Sunken Temple"}, -- 40
      {t="A", q=8733, name="Eranikus, Tyrant of the Dream", level=60, mapID=1435, x=69.9, y=53.6, zoneName="Swamp of Sorrows", target={kind="npc", id=15362, name="Malfurion Stormrage"}, note="Inside Sunken Temple - from Malfurion Stormrage", section="In Sunken Temple"}, -- 41
      {t="T", q=1475, name="Into The Temple of Atal'Hakkar", level=50, mapID=1453, x=69.5, y=40.4, zoneName="Stormwind City", target={kind="npc", id=5384, name="Brohann Caskbelly"}, section="Hand them in"}, -- 42
      {t="T", q=1446, name="Jammal'an the Prophet", level=53, mapID=1425, x=33.8, y=75.2, zoneName="The Hinterlands", target={kind="npc", id=5598, name="Atal'ai Exile"}, section="Hand them in"}, -- 43
      {t="T", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Hand them in"}, -- 44
      {t="T", q=8733, name="Eranikus, Tyrant of the Dream", level=60, mapID=1457, x=97.9, y=4.7, zoneName="Darnassus", target={kind="npc", id=15624, name="Forest Wisp"}, section="Hand them in"}, -- 45
    },
  },
  ["dungeon:brd"] = { kind="dungeon", dungeon="brd", name="Blackrock Depths", min=52, max=60, level=54, questIds={3801, 4083, 4123, 4126, 4128, 4136, 4201, 4241, 4242, 4263, 4264, 4282, 4286, 4324, 4341, 4342, 4361, 4362},
    steps = {
      {t="A", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Pick up the quests"}, -- 1
      {t="A", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=65.1, y=23.9, zoneName="Burning Steppes", target={kind="npc", id=9536, name="Maxwort Uberglint"}, section="Pick up the quests"}, -- 2
      {t="A", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Pick up the quests"}, -- 3
      {t="A", q=4286, name="The Good Stuff", level=56, mapID=2548, x=17.6, y=58.9, zoneName="Riverglades", target={kind="npc", id=9177, name="Oralius"}, section="Pick up the quests"}, -- 4
      {t="A", q=4262, name="Overmaster Pyron", level=52, mapID=2548, x=18.1, y=59.8, zoneName="Riverglades", target={kind="npc", id=9561, name="Jalinda Sprig"}, section="Pick up the quests"}, -- 5
      {t="C", q=4262, name="Overmaster Pyron", level=52, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Kill Overmaster Pyron", section="Pick up the quests"}, -- 6
      {t="T", q=4262, name="Overmaster Pyron", level=52, mapID=2548, x=18.1, y=59.8, zoneName="Riverglades", target={kind="npc", id=9561, name="Jalinda Sprig"}, section="Pick up the quests"}, -- 7
      {t="A", q=4263, name="Incendius!", level=56, mapID=2548, x=18.1, y=59.8, zoneName="Riverglades", target={kind="npc", id=9561, name="Jalinda Sprig"}, section="Pick up the quests"}, -- 8
      {t="A", q=4128, name="Ragnar Thunderbrew", level=55, mapID=1419, x=63.6, y=20.6, zoneName="Blasted Lands", target={kind="npc", id=9540, name="Enohar Thunderbrew"}, section="Pick up the quests"}, -- 9
      {t="A", q=4126, name="Hurley Blackbreath", level=55, mapID=1426, x=46.8, y=52.4, zoneName="Dun Morogh", target={kind="npc", id=1267, name="Ragnar Thunderbrew"}, section="Pick up the quests"}, -- 10
      {t="A", q=4324, name="Yuka Screwspigot", level=53, mapID=1446, x=67, y=24, zoneName="Tanaris", target={kind="npc", id=9706, name="Yorba Screwspigot"}, section="Pick up the quests"}, -- 11
      {t="D", dungeonName="Blackrock Depths", text="go in: 18 quests", mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Later: A Taste of Flame (after 10 quests from Divine Retribution), Jail Break! (after 11 quests from Dragonkin Menace), The Princess's Surprise (after Kharan's Tale), The Challenge (after 15 quests from An Earnest Proposition)", section="In Blackrock Depths"}, -- 12
      {t="A", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=164869, name="Spectral Chalice"}, note="Inside Blackrock Depths - from Spectral Chalice", section="In Blackrock Depths"}, -- 13
      {t="C", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 2 Star Ruby, Collect 20 Gold Bar, Collect 10 Truesilver Bar", section="In Blackrock Depths"}, -- 14
      {t="T", q=4083, name="The Spectral Chalice", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=164869, name="Spectral Chalice"}, note="Inside Blackrock Depths - to Spectral Chalice", section="In Blackrock Depths"}, -- 15
      {t="C", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get The Heart of the Mountain", section="In Blackrock Depths"}, -- 16
      {t="C", q=4126, name="Hurley Blackbreath", level=55, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Lost Thunderbrew Recipe", section="In Blackrock Depths"}, -- 17
      {t="C", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Ribbly's Head", section="In Blackrock Depths"}, -- 18
      {t="A", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9500, name="Mistress Nagmara"}, note="Inside Blackrock Depths - from Mistress Nagmara", section="In Blackrock Depths"}, -- 19
      {t="C", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 4 Gromsblood, Collect 10 Giant Silver Vein, Get Nagmara's Filled Vial", section="In Blackrock Depths"}, -- 20
      {t="T", q=4201, name="The Love Potion", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9500, name="Mistress Nagmara"}, note="Inside Blackrock Depths - to Mistress Nagmara", section="In Blackrock Depths"}, -- 21
      {t="T", q=4241, name="Marshal Windsor", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths - to Marshal Windsor", section="In Blackrock Depths"}, -- 22
      {t="C", q=4263, name="Incendius!", level=56, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Lord Incendius", section="In Blackrock Depths"}, -- 23
      {t="T", q=4264, name="A Crumpled Up Note", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths - to Marshal Windsor", section="In Blackrock Depths"}, -- 24
      {t="C", q=4282, name="A Shred of Hope", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Get Marshal Windsor's Lost Information, Get Marshal Windsor's Lost Information", section="In Blackrock Depths"}, -- 25
      {t="T", q=4282, name="A Shred of Hope", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths - to Marshal Windsor", section="In Blackrock Depths"}, -- 26
      {t="C", q=4286, name="The Good Stuff", level=56, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Collect 20 Dark Iron Fanny Pack", section="In Blackrock Depths"}, -- 27
      {t="T", q=4341, name="Kharan Mighthammer", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9021, name="Kharan Mighthammer"}, note="Inside Blackrock Depths - to Kharan Mighthammer", section="In Blackrock Depths"}, -- 28
      {t="C", q=4342, name="Kharan's Tale", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Kharan Mighthammer", section="In Blackrock Depths"}, -- 29
      {t="T", q=4342, name="Kharan's Tale", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9021, name="Kharan Mighthammer"}, note="Inside Blackrock Depths - to Kharan Mighthammer", section="In Blackrock Depths"}, -- 30
      {t="C", q=4362, name="The Fate of the Kingdom", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Depths: Kill Emperor Dagran Thaurissan", section="In Blackrock Depths"}, -- 31
      {t="T", q=4362, name="The Fate of the Kingdom", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=8929, name="Princess Moira Bronzebeard"}, note="Inside Blackrock Depths - to Princess Moira Bronzebeard", section="In Blackrock Depths"}, -- 32
      {t="T", q=3801, name="Dark Iron Legacy", level=52, mapID=1428, x=29, y=28.9, zoneName="Burning Steppes", target={kind="npc", id=8888, name="Franclorn Forgewright"}, section="Hand them in"}, -- 33
      {t="T", q=4123, name="The Heart of the Mountain", level=55, mapID=1428, x=65.1, y=23.9, zoneName="Burning Steppes", target={kind="npc", id=9536, name="Maxwort Uberglint"}, section="Hand them in"}, -- 34
      {t="T", q=4136, name="Ribbly Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Hand them in"}, -- 35
      {t="T", q=4324, name="Yuka Screwspigot", level=53, mapID=1428, x=66, y=22, zoneName="Burning Steppes", target={kind="npc", id=9544, name="Yuka Screwspigot"}, section="Hand them in"}, -- 36
      {t="T", q=4286, name="The Good Stuff", level=56, mapID=2548, x=17.6, y=58.9, zoneName="Riverglades", target={kind="npc", id=9177, name="Oralius"}, section="Hand them in"}, -- 37
      {t="T", q=4242, name="Abandoned Hope", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Hand them in"}, -- 38
      {t="T", q=4263, name="Incendius!", level=56, mapID=2548, x=18.1, y=59.8, zoneName="Riverglades", target={kind="npc", id=9561, name="Jalinda Sprig"}, section="Hand them in"}, -- 39
      {t="T", q=4126, name="Hurley Blackbreath", level=55, mapID=1426, x=46.8, y=52.4, zoneName="Dun Morogh", target={kind="npc", id=1267, name="Ragnar Thunderbrew"}, section="Hand them in"}, -- 40
      {t="T", q=4128, name="Ragnar Thunderbrew", level=55, mapID=1426, x=46.8, y=52.4, zoneName="Dun Morogh", target={kind="npc", id=1267, name="Ragnar Thunderbrew"}, section="Hand them in"}, -- 41
      {t="T", q=4361, name="The Bearer of Bad News", level=59, mapID=1455, x=39.1, y=56.2, zoneName="Ironforge", target={kind="npc", id=2784, name="King Magni Bronzebeard"}, section="Hand them in"}, -- 42
    },
  },
  ["dungeon:blackmaw"] = { kind="dungeon", dungeon="blackmaw", name="Blackmaw Hold", min=55, max=60, level=57, questIds={92069, 92344, 97173},
    steps = {
      {t="A", q=92345, name="Beneath Nordrassil", level=55, foreverOnly=true, mapID=1447, x=11.8, y=78.4, zoneName="Azshara", target={kind="npc", id=239822, name="Commander Truesong"}, section="Pick up the quests"}, -- 1
      {t="A", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=42.4, y=42.6, zoneName="Azshara", target={kind="npc", id=8405, name="Ogtinc"}, section="Pick up the quests"}, -- 2
      {t="T", q=92345, name="Beneath Nordrassil", level=55, foreverOnly=true, mapID=1457, x=35.4, y=8.4, zoneName="Darnassus", target={kind="npc", id=4217, name="Mathrengyl Bearwalker"}, section="Pick up the quests"}, -- 3
      {t="A", q=92344, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1457, x=35.4, y=8.4, zoneName="Darnassus", target={kind="npc", id=4217, name="Mathrengyl Bearwalker"}, section="Pick up the quests"}, -- 4
      {t="A", q=97173, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1421, x=73.7, y=55.3, zoneName="Silverpine Forest", target={kind="npc", id=31439, name="Archmage Timear"}, section="Pick up the quests"}, -- 5
      {t="D", dungeonName="Blackmaw Hold", text="go in: 3 quests", mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="A furbolg tunnel; the portal is at its far end, near the Winterspring border", section="In Blackmaw Hold"}, -- 6
      {t="C", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Get Claws of the Great Bear, Get Tusks of the Unbroken", section="In Blackmaw Hold"}, -- 7
      {t="C", q=92344, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Collect 10 Nordrassil Root Cap", section="In Blackmaw Hold"}, -- 8
      {t="C", q=97173, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1447, x=38.4, y=32.6, zoneName="Azshara", note="In Blackmaw Hold: Get Blackmaw Ritual Totem", section="In Blackmaw Hold"}, -- 9
      {t="T", q=92069, name="Claws That Rend, Tusks that Gore", level=58, foreverOnly=true, mapID=1447, x=42.4, y=42.6, zoneName="Azshara", target={kind="npc", id=8405, name="Ogtinc"}, section="Hand them in"}, -- 10
      {t="T", q=92344, name="Get to the Roots of It", level=55, foreverOnly=true, mapID=1457, x=35.4, y=8.4, zoneName="Darnassus", target={kind="npc", id=4217, name="Mathrengyl Bearwalker"}, section="Hand them in"}, -- 11
      {t="T", q=97173, name="Blackmaw Magic", level=59, foreverOnly=true, mapID=1421, x=73.7, y=55.3, zoneName="Silverpine Forest", target={kind="npc", id=31439, name="Archmage Timear"}, section="Hand them in"}, -- 12
    },
  },
  ["dungeon:brs"] = { kind="dungeon", dungeon="brs", name="Blackrock Spire", min=55, max=60, level=57, questIds={4701, 4729, 4735, 4742, 4765, 4766, 4788, 4862, 4866, 4867, 4907, 5001, 5002, 5047, 5089, 5127, 5160, 7761, 8966, 8989},
    steps = {
      {t="A", q=4766, name="Mayara Brightwing", level=60, mapID=1453, x=76.9, y=47.8, zoneName="Stormwind City", target={kind="npc", id=2285, name="Count Remington Ridgewell"}, section="Pick up the quests"}, -- 1
      {t="A", q=4866, name="Mother's Milk", level=60, mapID=1428, x=65, y=23.8, zoneName="Burning Steppes", target={kind="npc", id=9563, name="Ragged John"}, section="Pick up the quests"}, -- 2
      {t="A", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 3
      {t="A", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Pick up the quests"}, -- 4
      {t="A", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Pick up the quests"}, -- 5
      {t="C", q=4726, name="Broodling Essence", level=52, mapID=1428, x=61.1, y=31.2, zoneName="Burning Steppes", note="Collect 8 Broodling Essence", section="Pick up the quests"}, -- 6
      {t="T", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 7
      {t="A", q=4808, name="Felnok Steelspring", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 8
      {t="A", q=4764, name="Doomrigger's Clasp", level=60, mapID=2548, x=17.7, y=59.2, zoneName="Riverglades", target={kind="npc", id=9565, name="Mayara Brightwing"}, section="Pick up the quests"}, -- 9
      {t="A", q=4701, name="Put Her Down", level=59, mapID=2548, x=18.3, y=59.1, zoneName="Riverglades", target={kind="npc", id=9562, name="Helendis Riverhorn"}, section="Pick up the quests"}, -- 10
      {t="C", q=4764, name="Doomrigger's Clasp", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Get Doomrigger's Clasp", section="Pick up the quests"}, -- 11
      {t="T", q=4764, name="Doomrigger's Clasp", level=60, mapID=2548, x=17.7, y=59.2, zoneName="Riverglades", target={kind="npc", id=9565, name="Mayara Brightwing"}, section="Pick up the quests"}, -- 12
      {t="A", q=4765, name="Delivery to Ridgewell", level=60, mapID=2548, x=17.7, y=59.2, zoneName="Riverglades", target={kind="npc", id=9565, name="Mayara Brightwing"}, section="Pick up the quests"}, -- 13
      {t="T", q=4808, name="Felnok Steelspring", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 14
      {t="A", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 15
      {t="A", q=4907, name="Tinkee Steamboil", level=60, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 16
      {t="C", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.2, y=41.7, zoneName="Winterspring", note="Collect 8 Uncracked Chillwind Horn", section="Pick up the quests"}, -- 17
      {t="T", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 18
      {t="A", q=4810, name="Return to Tinkee", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 19
      {t="A", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 20
      {t="C", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", note="Kill Lorax", classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 21
      {t="T", q=5126, name="Lorax's Tale", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, classes={"warrior", "paladin", "shaman"}, section="Pick up the quests"}, -- 22
      {t="A", q=5127, name="The Demon Forge", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, section="Pick up the quests"}, -- 23
      {t="A", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 24
      {t="C", q=3520, name="Screecher Spirits", level=44, mapID=1444, x=60.2, y=62.2, zoneName="Feralas", note="Kill 3 Screecher Spirit", section="Pick up the quests"}, -- 25
      {t="T", q=3520, name="Screecher Spirits", level=44, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 26
      {t="A", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 27
      {t="C", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=38.7, y=20.1, zoneName="Tanaris", note="Inside Zul'Farrak - Get First Mosh'aru Tablet, Get Second Mosh'aru Tablet", section="Pick up the quests"}, -- 28
      {t="T", q=3527, name="The Prophecy of Mosh'aru", level=47, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 29
      {t="A", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 30
      {t="T", q=4810, name="Return to Tinkee", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 31
      {t="A", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 32
      {t="C", q=4734, name="Egg Freezing", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 33
      {t="T", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 34
      {t="A", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 35
      {t="C", q=4787, name="The Ancient Egg", level=50, mapID=1417, x=81.3, y=26.2, zoneName="Arathi Highlands", note="Get Ancient Egg", section="Pick up the quests"}, -- 36
      {t="T", q=4787, name="The Ancient Egg", level=50, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 37
      {t="A", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 38
      {t="C", q=3528, name="The God Hakkar", level=53, note="Get Filled Egg of Hakkar", section="Pick up the quests"}, -- 39
      {t="T", q=3528, name="The God Hakkar", level=53, mapID=1446, x=67, y=22.4, zoneName="Tanaris", target={kind="npc", id=8579, name="Yeh'kinya"}, section="Pick up the quests"}, -- 40
      {t="A", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 41
      {t="C", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1423, x=63.4, y=7.8, zoneName="Eastern Plaguelands", note="Get Third Mosh'aru Tablet, Get Fourth Mosh'aru Tablet", section="Pick up the quests"}, -- 42
      {t="T", q=5065, name="The Lost Tablets of Mosh'aru", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 43
      {t="A", q=4788, name="The Final Tablets", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Pick up the quests"}, -- 44
      {t="D", dungeonName="Blackrock Spire", text="go in: 20 quests", mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Later: Maxwell's Mission (after Bijou's Belongings), General Drakkisath's Demise (after General Drakkisath's Command), Drakefire Amulet (after 15 quests from Dragonkin Menace), Mea Culpa, Lord Valthalak (after 26 quests from Bodley's Unfortunate Fate)", section="In Blackrock Spire"}, -- 45
      {t="C", q=4701, name="Put Her Down", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Halycon", section="In Blackrock Spire"}, -- 46
      {t="C", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Caged Worg Pup", section="In Blackrock Spire"}, -- 47
      {t="C", q=4735, name="Egg Collection", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Use Rookery Egg", section="In Blackrock Spire"}, -- 48
      {t="A", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire - from Scarshield Infiltrator", section="In Blackrock Spire"}, -- 49
      {t="C", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Gemstone of Spirestone, Get Gemstone of Smolderthorn, Get Gemstone of Bloodaxe, Get Unadorned Seal of Ascension", section="In Blackrock Spire"}, -- 50
      {t="T", q=4742, name="Seal of Ascension", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10299, name="Scarshield Infiltrator"}, note="Inside Blackrock Spire - to Scarshield Infiltrator", section="In Blackrock Spire"}, -- 51
      {t="C", q=4788, name="The Final Tablets", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Fifth Mosh'aru Tablet, Get Sixth Mosh'aru Tablet", section="In Blackrock Spire"}, -- 52
      {t="C", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Collect 15 Spire Spider Egg", section="In Blackrock Spire"}, -- 53
      {t="A", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10799, name="Warosh"}, note="Inside Blackrock Spire - from Warosh", section="In Blackrock Spire"}, -- 54
      {t="C", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Warosh's Mojo", section="In Blackrock Spire"}, -- 55
      {t="T", q=4867, name="Urok Doomhowl", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10799, name="Warosh"}, note="Inside Blackrock Spire - to Warosh", section="In Blackrock Spire"}, -- 56
      {t="C", q=5001, name="Bijou's Belongings", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Bijou's Belongings", section="In Blackrock Spire"}, -- 57
      {t="T", q=5001, name="Bijou's Belongings", level=59, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10257, name="Bijou"}, note="Inside Blackrock Spire - to Bijou", section="In Blackrock Spire"}, -- 58
      {t="A", q=5047, name="Finkle Einhorn, At Your Service!", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10776, name="Pip Quickwit"}, note="Inside Blackrock Spire - from Pip Quickwit", section="In Blackrock Spire"}, -- 59
      {t="C", q=5127, name="The Demon Forge", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Get Soul Stained Pike, Get Unforged Rune Covered Breastplate", section="In Blackrock Spire"}, -- 60
      {t="A", q=5160, name="The Matron Protectorate", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=10740, name="Awbee"}, note="Inside Blackrock Spire - from Awbee", section="In Blackrock Spire"}, -- 61
      {t="A", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="item", id=18987, name="Blackhand's Command"}, note="Starts from Blackhand's Command", section="In Blackrock Spire"}, -- 62
      {t="T", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=179880, name="Drakkisath's Brand"}, note="Inside Blackrock Spire - to Drakkisath's Brand", section="In Blackrock Spire"}, -- 63
      {t="C", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Mor Grayhoof, Get Left Piece of Lord Valthalak's Amulet", classes={"warrior", "mage"}, section="In Blackrock Spire"}, -- 64
      {t="C", q=8989, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="In Blackrock Spire: Kill Mor Grayhoof, Get Lord Valthalak's Amulet", races={"human", "dwarf", "nightelf", "skyborne"}, classes={"paladin", "shaman", "druid"}, section="In Blackrock Spire"}, -- 65
      {t="T", q=8966, name="The Left Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, classes={"warrior", "mage"}, section="Hand them in"}, -- 66
      {t="T", q=8989, name="The Right Piece of Lord Valthalak's Amulet", level=60, mapID=1428, x=32.2, y=25.8, zoneName="Burning Steppes", target={kind="npc", id=16033, name="Bodley"}, races={"human", "dwarf", "nightelf", "skyborne"}, classes={"paladin", "shaman", "druid"}, section="Hand them in"}, -- 67
      {t="T", q=4866, name="Mother's Milk", level=60, mapID=1428, x=65, y=23.8, zoneName="Burning Steppes", target={kind="npc", id=9563, name="Ragged John"}, section="Hand them in"}, -- 68
      {t="T", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Hand them in"}, -- 69
      {t="T", q=4907, name="Tinkee Steamboil", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Hand them in"}, -- 70
      {t="T", q=4729, name="Kibler's Exotic Pets", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Hand them in"}, -- 71
      {t="T", q=4862, name="En-Ay-Es-Tee-Why", level=59, mapID=1428, x=65.9, y=21.9, zoneName="Burning Steppes", target={kind="npc", id=10260, name="Kibler"}, section="Hand them in"}, -- 72
      {t="T", q=5002, name="Message to Maxwell", level=59, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Hand them in"}, -- 73
      {t="T", q=5089, name="General Drakkisath's Command", level=60, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Hand them in"}, -- 74
      {t="T", q=4766, name="Mayara Brightwing", level=60, mapID=2548, x=17.7, y=59.2, zoneName="Riverglades", target={kind="npc", id=9565, name="Mayara Brightwing"}, section="Hand them in"}, -- 75
      {t="T", q=4701, name="Put Her Down", level=59, mapID=2548, x=18.3, y=59.1, zoneName="Riverglades", target={kind="npc", id=9562, name="Helendis Riverhorn"}, section="Hand them in"}, -- 76
      {t="T", q=4765, name="Delivery to Ridgewell", level=60, mapID=1453, x=76.9, y=47.8, zoneName="Stormwind City", target={kind="npc", id=2285, name="Count Remington Ridgewell"}, section="Hand them in"}, -- 77
      {t="T", q=4788, name="The Final Tablets", level=58, mapID=1446, x=66.9, y=24, zoneName="Tanaris", target={kind="npc", id=10460, name="Prospector Ironboot"}, section="Hand them in"}, -- 78
      {t="T", q=5127, name="The Demon Forge", level=60, mapID=1452, x=63.8, y=73.8, zoneName="Winterspring", target={kind="npc", id=10918, name="Lorax"}, section="Hand them in"}, -- 79
      {t="T", q=5160, name="The Matron Protectorate", level=60, mapID=1452, x=54.5, y=51.2, zoneName="Winterspring", target={kind="npc", id=10929, name="Haleh"}, section="Hand them in"}, -- 80
      {t="T", q=5047, name="Finkle Einhorn, At Your Service!", level=60, mapID=1452, x=61, y=38.8, zoneName="Winterspring", target={kind="npc", id=10637, name="Malyfous Darkhammer"}, section="Hand them in"}, -- 81
    },
  },
  ["dungeon:diremaul"] = { kind="dungeon", dungeon="diremaul", name="Dire Maul", min=55, max=60, level=57, questIds={5518, 5525, 5528, 7441, 7461, 7463, 7482, 7488, 7494, 7498, 7499, 7500, 7501, 7502, 7503, 7504, 7505, 7506, 7507, 7703, 8948, 8949, 8950},
    steps = {
      {t="A", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=76.9, y=37.3, zoneName="Feralas", target={kind="npc", id=14355, name="Azj'Tordin"}, section="Pick up the quests"}, -- 1
      {t="A", q=7482, name="Elven Legends", level=60, mapID=1444, x=31.6, y=43.5, zoneName="Feralas", target={kind="npc", id=14374, name="Scholar Runethorn"}, section="Pick up the quests"}, -- 2
      {t="A", q=7488, name="Lethtendris's Web", level=57, mapID=1444, x=30.4, y=46.2, zoneName="Feralas", target={kind="npc", id=7877, name="Latronicus Moonspear"}, section="Pick up the quests"}, -- 3
      {t="A", q=7494, name="Feathermoon Stronghold", level=57, mapID=1453, x=56.4, y=74.1, zoneName="Stormwind City", target={kind="npc", id=2198, name="Crier Goodman"}, section="Pick up the quests"}, -- 4
      {t="D", dungeonName="Dire Maul", text="go in: 23 quests", mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="Later: The Treasure of the Shen'dralar (after The Madness Within), The Forging of Quel'Serrar (after Foror's Compendium), The Left Piece of Lord Valthalak's Amulet (after 21 quests from Bodley's Unfortunate Fate), The Right Piece of Lord Valthalak's Amulet (after 24 quests from Bodley's Unfortunate Fate)", section="In Dire Maul"}, -- 5
      {t="A", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - from Knot Thimblejack", section="In Dire Maul"}, -- 6
      {t="C", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Collect 4 Bolt of Runecloth, Collect 8 Rugged Leather, Collect 2 Rune Thread, Get Ogre Tannin", section="In Dire Maul"}, -- 7
      {t="T", q=5518, name="The Gordok Ogre Suit", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - to Knot Thimblejack", section="In Dire Maul"}, -- 8
      {t="A", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - from Knot Thimblejack", section="In Dire Maul"}, -- 9
      {t="C", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Gordok Shackle Key", section="In Dire Maul"}, -- 10
      {t="T", q=5525, name="Free Knot!", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14338, name="Knot Thimblejack"}, note="Inside Dire Maul - to Knot Thimblejack", section="In Dire Maul"}, -- 11
      {t="A", q=5528, name="The Gordok Taste Test", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14322, name="Stomper Kreeg"}, note="Inside Dire Maul - from Stomper Kreeg", section="In Dire Maul"}, -- 12
      {t="T", q=5528, name="The Gordok Taste Test", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14322, name="Stomper Kreeg"}, note="Inside Dire Maul - to Stomper Kreeg", section="In Dire Maul"}, -- 13
      {t="C", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Book of Incantations", section="In Dire Maul"}, -- 14
      {t="C", q=7461, name="The Madness Within", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Kill Immol'thar, Kill Prince Tortheldrin", section="In Dire Maul"}, -- 15
      {t="T", q=7461, name="The Madness Within", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14358, name="Shen'dralar Ancient"}, note="Inside Dire Maul - to Shen'dralar Ancient", section="In Dire Maul"}, -- 16
      {t="A", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - from Lorekeeper Lydros", races={"human", "gnome", "skyborne"}, classes={"mage"}, section="In Dire Maul"}, -- 17
      {t="C", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Hydrospawn Essence", races={"human", "gnome", "skyborne"}, classes={"mage"}, section="In Dire Maul"}, -- 18
      {t="T", q=7463, name="Arcane Refreshment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - to Lorekeeper Lydros", races={"human", "gnome", "skyborne"}, classes={"mage"}, section="In Dire Maul"}, -- 19
      {t="C", q=7482, name="Elven Legends", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Use Skeletal Remains of Telmius Dreamseeker", section="In Dire Maul"}, -- 20
      {t="C", q=7488, name="Lethtendris's Web", level=57, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Lethtendris's Web", section="In Dire Maul"}, -- 21
      {t="A", q=7498, name="Garona: A Study on Stealth and Treachery", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18356, name="Garona: A Study on Stealth and Treachery"}, note="Starts from Garona: A Study on Stealth and Treachery", classes={"rogue"}, section="In Dire Maul"}, -- 22
      {t="T", q=7498, name="Garona: A Study on Stealth and Treachery", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", classes={"rogue"}, section="In Dire Maul"}, -- 23
      {t="A", q=7499, name="Codex of Defense", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18357, name="Codex of Defense"}, note="Starts from Codex of Defense", classes={"warrior"}, section="In Dire Maul"}, -- 24
      {t="T", q=7499, name="Codex of Defense", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", classes={"warrior"}, section="In Dire Maul"}, -- 25
      {t="A", q=7500, name="The Arcanist's Cookbook", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18358, name="The Arcanist's Cookbook"}, note="Starts from The Arcanist's Cookbook", races={"human", "gnome", "skyborne"}, classes={"mage"}, section="In Dire Maul"}, -- 26
      {t="T", q=7500, name="The Arcanist's Cookbook", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14383, name="Lorekeeper Kildrath"}, note="Inside Dire Maul - to Lorekeeper Kildrath", races={"human", "gnome", "skyborne"}, classes={"mage"}, section="In Dire Maul"}, -- 27
      {t="A", q=7501, name="The Light and How To Swing It", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18359, name="The Light and How to Swing It"}, note="Starts from The Light and How to Swing It", races={"human", "dwarf"}, classes={"paladin"}, section="In Dire Maul"}, -- 28
      {t="T", q=7501, name="The Light and How To Swing It", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"human", "dwarf"}, classes={"paladin"}, section="In Dire Maul"}, -- 29
      {t="A", q=7502, name="Harnessing Shadows", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18360, name="Harnessing Shadows"}, note="Starts from Harnessing Shadows", races={"human", "gnome"}, classes={"warlock"}, section="In Dire Maul"}, -- 30
      {t="T", q=7502, name="Harnessing Shadows", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"human", "gnome"}, classes={"warlock"}, section="In Dire Maul"}, -- 31
      {t="A", q=7503, name="The Greatest Race of Hunters", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18361, name="The Greatest Race of Hunters"}, note="Starts from The Greatest Race of Hunters", races={"human", "dwarf", "nightelf", "skyborne"}, classes={"hunter"}, section="In Dire Maul"}, -- 32
      {t="T", q=7503, name="The Greatest Race of Hunters", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14382, name="Lorekeeper Mykos"}, note="Inside Dire Maul - to Lorekeeper Mykos", races={"human", "dwarf", "nightelf", "skyborne"}, classes={"hunter"}, section="In Dire Maul"}, -- 33
      {t="A", q=7504, name="Holy Bologna: What the Light Won't Tell You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18362, name="Holy Bologna: What the Light Won't Tell You"}, note="Starts from Holy Bologna: What the Light Won't Tell You", races={"human", "dwarf", "nightelf", "gnome"}, classes={"priest"}, section="In Dire Maul"}, -- 34
      {t="T", q=7504, name="Holy Bologna: What the Light Won't Tell You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"human", "dwarf", "nightelf", "gnome"}, classes={"priest"}, section="In Dire Maul"}, -- 35
      {t="A", q=7505, name="Frost Shock and You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18363, name="Frost Shock and You"}, note="Starts from Frost Shock and You", races={"dwarf"}, classes={"shaman"}, section="In Dire Maul"}, -- 36
      {t="T", q=7505, name="Frost Shock and You", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"dwarf"}, classes={"shaman"}, section="In Dire Maul"}, -- 37
      {t="A", q=7506, name="The Emerald Dream...", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="item", id=18364, name="The Emerald Dream"}, note="Starts from The Emerald Dream", races={"nightelf", "skyborne"}, classes={"druid"}, section="In Dire Maul"}, -- 38
      {t="T", q=7506, name="The Emerald Dream...", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14381, name="Lorekeeper Javon"}, note="Inside Dire Maul - to Lorekeeper Javon", races={"nightelf", "skyborne"}, classes={"druid"}, section="In Dire Maul"}, -- 39
      {t="T", q=7507, name="Foror's Compendium", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14368, name="Lorekeeper Lydros"}, note="Inside Dire Maul - to Lorekeeper Lydros", classes={"warrior", "paladin"}, section="In Dire Maul"}, -- 40
      {t="A", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14325, name="Captain Kromcrush"}, note="Inside Dire Maul - from Captain Kromcrush", section="In Dire Maul"}, -- 41
      {t="C", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Gauntlet of Gordok Might", section="In Dire Maul"}, -- 42
      {t="T", q=7703, name="Unfinished Gordok Business", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=14325, name="Captain Kromcrush"}, note="Inside Dire Maul - to Captain Kromcrush", section="In Dire Maul"}, -- 43
      {t="T", q=8948, name="Anthion's Old Friend", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=16032, name="Falrin Treeshaper"}, note="Inside Dire Maul - to Falrin Treeshaper", section="In Dire Maul"}, -- 44
      {t="C", q=8949, name="Falrin's Vendetta", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Collect 25 Ogre Warbeads", section="In Dire Maul"}, -- 45
      {t="T", q=8949, name="Falrin's Vendetta", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=16032, name="Falrin Treeshaper"}, note="Inside Dire Maul - to Falrin Treeshaper", section="In Dire Maul"}, -- 46
      {t="C", q=8950, name="The Instigator's Enchantment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", note="In Dire Maul: Get Jeering Spectre's Essence, Collect 4 Dark Rune, Collect 8 Large Brilliant Shard", section="In Dire Maul"}, -- 47
      {t="T", q=8950, name="The Instigator's Enchantment", level=60, mapID=1444, x=58.9, y=44.9, zoneName="Feralas", target={kind="npc", id=16032, name="Falrin Treeshaper"}, note="Inside Dire Maul - to Falrin Treeshaper", section="In Dire Maul"}, -- 48
      {t="T", q=7441, name="Pusillin and the Elder Azj'Tordin", level=58, mapID=1444, x=76.9, y=37.3, zoneName="Feralas", target={kind="npc", id=14355, name="Azj'Tordin"}, section="Hand them in"}, -- 49
      {t="T", q=7482, name="Elven Legends", level=60, mapID=1444, x=31.6, y=43.5, zoneName="Feralas", target={kind="npc", id=14374, name="Scholar Runethorn"}, section="Hand them in"}, -- 50
      {t="T", q=7488, name="Lethtendris's Web", level=57, mapID=1444, x=30.4, y=46.2, zoneName="Feralas", target={kind="npc", id=7877, name="Latronicus Moonspear"}, section="Hand them in"}, -- 51
      {t="T", q=7494, name="Feathermoon Stronghold", level=57, mapID=1444, x=30.4, y=46.2, zoneName="Feralas", target={kind="npc", id=7877, name="Latronicus Moonspear"}, section="Hand them in"}, -- 52
    },
  },
  ["dungeon:scholo"] = { kind="dungeon", dungeon="scholo", name="Scholomance", min=58, max=60, level=59, questIds={4771, 5343, 5382, 5384, 5515, 5529},
    steps = {
      {t="A", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 1
      {t="C", q=4726, name="Broodling Essence", level=52, mapID=1428, x=61.1, y=31.2, zoneName="Burning Steppes", note="Collect 8 Broodling Essence", section="Pick up the quests"}, -- 2
      {t="T", q=4726, name="Broodling Essence", level=52, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 3
      {t="A", q=4808, name="Felnok Steelspring", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 4
      {t="A", q=5343, name="Barov Family Fortune", level=60, mapID=1416, x=79.8, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11023, name="Weldon Barov"}, section="Pick up the quests"}, -- 5
      {t="A", q=5529, name="Plagued Hatchlings", level=58, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 6
      {t="T", q=4808, name="Felnok Steelspring", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 7
      {t="A", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 8
      {t="C", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.2, y=41.7, zoneName="Winterspring", note="Collect 8 Uncracked Chillwind Horn", section="Pick up the quests"}, -- 9
      {t="T", q=4809, name="Chillwind Horns", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 10
      {t="A", q=4810, name="Return to Tinkee", level=54, mapID=1452, x=61.6, y=38.6, zoneName="Winterspring", target={kind="npc", id=10468, name="Felnok Steelspring"}, section="Pick up the quests"}, -- 11
      {t="T", q=4810, name="Return to Tinkee", level=54, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 12
      {t="A", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 13
      {t="C", q=4734, name="Egg Freezing", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 14
      {t="T", q=4734, name="Egg Freezing", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 15
      {t="A", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 16
      {t="C", q=4735, name="Egg Collection", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Use Rookery Egg", section="Pick up the quests"}, -- 17
      {t="T", q=4735, name="Egg Collection", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 18
      {t="A", q=5522, name="Leonid Barthalomew", level=60, mapID=1428, x=65.2, y=24, zoneName="Burning Steppes", target={kind="npc", id=10267, name="Tinkee Steamboil"}, section="Pick up the quests"}, -- 19
      {t="T", q=5522, name="Leonid Barthalomew", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 20
      {t="A", q=5531, name="Betina Bigglezink", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 21
      {t="T", q=5531, name="Betina Bigglezink", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 22
      {t="A", q=4771, name="Dawn's Gambit", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 23
      {t="D", dungeonName="Scholomance", text="go in: 6 quests", mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="Later: The Lich, Ras Frostwhisper (after 9 quests from Krastinov's Bag of Horrors), The Left Piece of Lord Valthalak's Amulet (after 21 quests from Bodley's Unfortunate Fate), The Right Piece of Lord Valthalak's Amulet (after 24 quests from Bodley's Unfortunate Fate)", section="In Scholomance"}, -- 24
      {t="C", q=4771, name="Dawn's Gambit", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Vectus", section="In Scholomance"}, -- 25
      {t="C", q=5343, name="Barov Family Fortune", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Get The Deed to Brill, Get The Deed to Caer Darrow, Get The Deed to Southshore, Get The Deed to Tarren Mill", section="In Scholomance"}, -- 26
      {t="C", q=5382, name="Doctor Theolen Krastinov, the Butcher", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Doctor Theolen Krastinov, Use Remains of Eva Sarkhoff, Use Remains of Lucien Sarkhoff", section="In Scholomance"}, -- 27
      {t="C", q=5515, name="Krastinov's Bag of Horrors", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Get Krastinov's Bag of Horrors", section="In Scholomance"}, -- 28
      {t="C", q=5384, name="Kirtonos the Herald", level=60, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill Kirtonos the Herald", section="In Scholomance"}, -- 29
      {t="C", q=5529, name="Plagued Hatchlings", level=58, mapID=1422, x=69.4, y=72.8, zoneName="Western Plaguelands", note="In Scholomance: Kill 20 Plagued Hatchling", section="In Scholomance"}, -- 30
      {t="T", q=5382, name="Doctor Theolen Krastinov, the Butcher", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 31
      {t="T", q=5515, name="Krastinov's Bag of Horrors", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 32
      {t="T", q=5384, name="Kirtonos the Herald", level=60, mapID=1422, x=70.2, y=73.7, zoneName="Western Plaguelands", target={kind="npc", id=11216, name="Eva Sarkhoff"}, section="Hand them in"}, -- 33
      {t="T", q=5343, name="Barov Family Fortune", level=60, mapID=1416, x=79.8, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11023, name="Weldon Barov"}, section="Hand them in"}, -- 34
      {t="T", q=4771, name="Dawn's Gambit", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 35
      {t="T", q=5529, name="Plagued Hatchlings", level=58, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 36
    },
  },
  ["dungeon:strat"] = { kind="dungeon", dungeon="strat", name="Stratholme", min=58, max=60, level=59, questIds={5125, 5213, 5214, 5243, 5251, 5262, 5282, 5848, 8945},
    steps = {
      {t="A", q=5542, name="Demon Dogs", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 1
      {t="C", q=5542, name="Demon Dogs", level=56, mapID=1422, x=66.1, y=23.8, zoneName="Western Plaguelands", note="Kill 20 Plaguehound Runt, Kill 5 Plaguehound, Kill 5 Frenzied Plaguehound", section="Pick up the quests"}, -- 2
      {t="T", q=5542, name="Demon Dogs", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 3
      {t="A", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 4
      {t="C", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=74.8, y=42.2, zoneName="Western Plaguelands", note="Kill 30 Plaguebat", section="Pick up the quests"}, -- 5
      {t="T", q=5543, name="Blood Tinged Skies", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 6
      {t="A", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 7
      {t="C", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=66.6, y=22.9, zoneName="Western Plaguelands", note="Collect 15 Slab of Carrion Worm Meat", section="Pick up the quests"}, -- 8
      {t="T", q=5544, name="Carrion Grubbage", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 9
      {t="A", q=5742, name="Redemption", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 10
      {t="T", q=5742, name="Redemption", level=56, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 11
      {t="A", q=5781, name="Of Forgotten Memories", level=57, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 12
      {t="C", q=5781, name="Of Forgotten Memories", level=57, mapID=1423, x=23.9, y=74.2, zoneName="Eastern Plaguelands", note="Get Taelan's Hammer", section="Pick up the quests"}, -- 13
      {t="T", q=5781, name="Of Forgotten Memories", level=57, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 14
      {t="A", q=5845, name="Of Lost Honor", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 15
      {t="C", q=5845, name="Of Lost Honor", level=58, mapID=1423, x=62.5, y=26.8, zoneName="Eastern Plaguelands", note="Get Symbol of Lost Honor", section="Pick up the quests"}, -- 16
      {t="A", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=70.9, y=48.4, zoneName="Eastern Plaguelands", target={kind="npc", id=11033, name="Smokey LaRue"}, section="Pick up the quests"}, -- 17
      {t="A", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Pick up the quests"}, -- 18
      {t="A", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 19
      {t="A", q=5281, name="The Restless Souls", level=60, mapID=1423, x=69.9, y=53.7, zoneName="Eastern Plaguelands", target={kind="npc", id=11038, name="Caretaker Alen"}, section="Pick up the quests"}, -- 20
      {t="C", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=26.5, y=10.4, zoneName="Eastern Plaguelands", note="Inside Stratholme - Collect 10 Plagued Flesh Sample", section="Pick up the quests"}, -- 21
      {t="T", q=5281, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Pick up the quests"}, -- 22
      {t="A", q=5282, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Pick up the quests"}, -- 23
      {t="T", q=5845, name="Of Lost Honor", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 24
      {t="A", q=5846, name="Of Love and Family", level=58, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Pick up the quests"}, -- 25
      {t="T", q=5846, name="Of Love and Family", level=58, mapID=1422, x=65.8, y=75.4, zoneName="Western Plaguelands", target={kind="npc", id=11936, name="Artist Renfray"}, section="Pick up the quests"}, -- 26
      {t="A", q=5848, name="Of Love and Family", level=60, mapID=1422, x=65.8, y=75.4, zoneName="Western Plaguelands", target={kind="npc", id=11936, name="Artist Renfray"}, section="Pick up the quests"}, -- 27
      {t="T", q=5212, name="The Flesh Does Not Lie", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 28
      {t="A", q=5213, name="The Active Agent", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Pick up the quests"}, -- 29
      {t="D", dungeonName="Stratholme", text="go in: 9 quests", mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="Main gate\nLater: Above and Beyond (after The Truth Comes Crashing Down), Menethil's Gift (after Krastinov's Bag of Horrors), The Left Piece of Lord Valthalak's Amulet (after 21 quests from Bodley's Unfortunate Fate), The Right Piece of Lord Valthalak's Amulet (after 24 quests from Bodley's Unfortunate Fate)", section="In Stratholme"}, -- 30
      {t="A", q=5125, name="Aurius' Reckoning", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", target={kind="npc", id=10917, name="Aurius"}, note="Inside Stratholme - from Aurius", section="In Stratholme"}, -- 31
      {t="T", q=5125, name="Aurius' Reckoning", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", target={kind="npc", id=10917, name="Aurius"}, note="Inside Stratholme - to Aurius", section="In Stratholme"}, -- 32
      {t="C", q=5213, name="The Active Agent", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Scourge Data", section="In Stratholme"}, -- 33
      {t="C", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Grimm's Premium Tobacco", section="In Stratholme"}, -- 34
      {t="C", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Collect 5 Stratholme Holy Water", section="In Stratholme"}, -- 35
      {t="C", q=5251, name="The Archivist", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill Archivist Galford, Use Scarlet Archive", section="In Stratholme"}, -- 36
      {t="C", q=5282, name="The Restless Souls", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill 15 Restless Soul", section="In Stratholme"}, -- 37
      {t="C", q=5848, name="Of Love and Family", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Get Of Love and Family", section="In Stratholme"}, -- 38
      {t="C", q=8945, name="Dead Man's Plea", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", note="In Stratholme: Kill Ysida Harmon", section="In Stratholme"}, -- 39
      {t="T", q=8945, name="Dead Man's Plea", level=60, mapID=1423, x=26.8, y=11.6, zoneName="Eastern Plaguelands", target={kind="npc", id=16031, name="Ysida Harmon"}, note="Inside Stratholme - to Ysida Harmon", section="In Stratholme"}, -- 40
      {t="T", q=5282, name="The Restless Souls", level=60, mapID=1422, x=73.5, y=15.3, zoneName="Western Plaguelands", target={kind="npc", id=11140, name="Egan"}, section="Hand them in"}, -- 41
      {t="T", q=5848, name="Of Love and Family", level=60, mapID=1422, x=67.3, y=24.2, zoneName="Western Plaguelands", target={kind="npc", id=1855, name="Tirion Fordring"}, section="Hand them in"}, -- 42
      {t="T", q=5214, name="The Great Ezra Grimm", level=60, mapID=1423, x=70.9, y=48.4, zoneName="Eastern Plaguelands", target={kind="npc", id=11033, name="Smokey LaRue"}, section="Hand them in"}, -- 43
      {t="T", q=5243, name="Houses of the Holy", level=60, mapID=1423, x=71.9, y=48.3, zoneName="Eastern Plaguelands", target={kind="npc", id=11036, name="Leonid Barthalomew the Revered"}, section="Hand them in"}, -- 44
      {t="T", q=5213, name="The Active Agent", level=60, mapID=1423, x=71.7, y=49.9, zoneName="Eastern Plaguelands", target={kind="npc", id=11035, name="Betina Bigglezink"}, section="Hand them in"}, -- 45
      {t="T", q=5251, name="The Archivist", level=60, mapID=1423, x=71.6, y=50.1, zoneName="Eastern Plaguelands", target={kind="npc", id=11039, name="Duke Nicholas Zverenhoff"}, section="Hand them in"}, -- 46
      {t="T", q=5262, name="The Truth Comes Crashing Down", level=60, mapID=1423, x=71.6, y=50.1, zoneName="Eastern Plaguelands", target={kind="npc", id=11039, name="Duke Nicholas Zverenhoff"}, section="Hand them in"}, -- 47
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
  ["attune:onyxia"] = { kind="attune", name="Onyxia's Lair", desc="The Drakefire Amulet, for Onyxia's Lair", level=48, questIds={6502},
    steps = {
      {t="A", q=4182, name="Dragonkin Menace", level=54, mapID=2548, x=18.3, y=59.1, zoneName="Riverglades", target={kind="npc", id=9562, name="Helendis Riverhorn"}, section="Onyxia's Lair"}, -- 1
      {t="C", q=4182, name="Dragonkin Menace", level=54, mapID=2548, x=17.6, y=55, zoneName="Riverglades", note="Kill 15 Black Broodling, Kill 10 Black Dragonspawn, Kill 4 Black Wyrmkin, Kill Black Drake", section="Onyxia's Lair"}, -- 2
      {t="T", q=4182, name="Dragonkin Menace", level=54, mapID=2548, x=18.3, y=59.1, zoneName="Riverglades", target={kind="npc", id=9562, name="Helendis Riverhorn"}, section="Onyxia's Lair"}, -- 3
      {t="A", q=4183, name="The True Masters", level=54, mapID=2548, x=18.3, y=59.1, zoneName="Riverglades", target={kind="npc", id=9562, name="Helendis Riverhorn"}, section="Onyxia's Lair"}, -- 4
      {t="T", q=4183, name="The True Masters", level=54, mapID=1433, x=24.9, y=44.4, zoneName="Redridge Mountains", target={kind="npc", id=344, name="Magistrate Solomon"}, section="Onyxia's Lair"}, -- 5
      {t="A", q=4184, name="The True Masters", level=54, mapID=1433, x=24.9, y=44.4, zoneName="Redridge Mountains", target={kind="npc", id=344, name="Magistrate Solomon"}, section="Onyxia's Lair"}, -- 6
      {t="T", q=4184, name="The True Masters", level=54, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 7
      {t="A", q=4185, name="The True Masters", level=54, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 8
      {t="T", q=4185, name="The True Masters", level=54, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 9
      {t="A", q=4186, name="The True Masters", level=54, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 10
      {t="T", q=4186, name="The True Masters", level=54, mapID=1433, x=24.9, y=44.4, zoneName="Redridge Mountains", target={kind="npc", id=344, name="Magistrate Solomon"}, section="Onyxia's Lair"}, -- 11
      {t="A", q=4223, name="The True Masters", level=54, mapID=1433, x=24.9, y=44.4, zoneName="Redridge Mountains", target={kind="npc", id=344, name="Magistrate Solomon"}, section="Onyxia's Lair"}, -- 12
      {t="T", q=4223, name="The True Masters", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 13
      {t="A", q=4224, name="The True Masters", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 14
      {t="T", q=4224, name="The True Masters", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 15
      {t="A", q=4241, name="Marshal Windsor", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 16
      {t="T", q=4241, name="Marshal Windsor", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 17
      {t="A", q=4242, name="Abandoned Hope", level=54, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 18
      {t="T", q=4242, name="Abandoned Hope", level=54, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 19
      {t="A", q=4264, name="A Crumpled Up Note", level=58, mapID=1428, x=25.6, y=21.6, zoneName="Burning Steppes", target={kind="item", id=11446, name="A Crumpled Up Note"}, note="Starts from A Crumpled Up Note", section="Onyxia's Lair"}, -- 20
      {t="T", q=4264, name="A Crumpled Up Note", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 21
      {t="A", q=4282, name="A Shred of Hope", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 22
      {t="C", q=4282, name="A Shred of Hope", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Depths - Get Marshal Windsor's Lost Information, Get Marshal Windsor's Lost Information", section="Onyxia's Lair"}, -- 23
      {t="T", q=4282, name="A Shred of Hope", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 24
      {t="A", q=4322, name="Jail Break!", level=58, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="npc", id=9023, name="Marshal Windsor"}, note="Inside Blackrock Depths", section="Onyxia's Lair"}, -- 25
      {t="T", q=4322, name="Jail Break!", level=58, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 26
      {t="A", q=6402, name="Stormwind Rendezvous", level=60, mapID=2548, x=17.7, y=59.1, zoneName="Riverglades", target={kind="npc", id=9560, name="Marshal Maxwell"}, section="Onyxia's Lair"}, -- 27
      {t="T", q=6402, name="Stormwind Rendezvous", level=60, mapID=1453, x=73.6, y=91.1, zoneName="Stormwind City", target={kind="npc", id=12580, name="Reginald Windsor"}, section="Onyxia's Lair"}, -- 28
      {t="A", q=6403, name="The Great Masquerade", level=60, mapID=1453, x=73.6, y=91.1, zoneName="Stormwind City", target={kind="npc", id=12580, name="Reginald Windsor"}, section="Onyxia's Lair"}, -- 29
      {t="T", q=6403, name="The Great Masquerade", level=60, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 30
      {t="A", q=6501, name="The Dragon's Eye", level=60, mapID=1453, x=80.2, y=38.3, zoneName="Stormwind City", target={kind="npc", id=1748, name="Highlord Bolvar Fordragon"}, section="Onyxia's Lair"}, -- 31
      {t="T", q=6501, name="The Dragon's Eye", level=60, mapID=1452, x=54.5, y=51.2, zoneName="Winterspring", target={kind="npc", id=10929, name="Haleh"}, section="Onyxia's Lair"}, -- 32
      {t="A", q=6502, name="Drakefire Amulet", level=60, mapID=1452, x=54.5, y=51.2, zoneName="Winterspring", target={kind="npc", id=10929, name="Haleh"}, section="Onyxia's Lair"}, -- 33
      {t="C", q=6502, name="Drakefire Amulet", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", note="Inside Blackrock Spire - Get Blood of the Black Dragon Champion", section="Onyxia's Lair"}, -- 34
      {t="T", q=6502, name="Drakefire Amulet", level=60, mapID=1452, x=54.5, y=51.2, zoneName="Winterspring", target={kind="npc", id=10929, name="Haleh"}, section="Onyxia's Lair"}, -- 35
    },
  },
  ["attune:scholo"] = { kind="attune", name="Skeleton Key", desc="The key to Scholomance", level=50, questIds={5505},
    steps = {
      {t="A", q=5092, name="Clear the Way", level=52, mapID=1416, x=78.7, y=29, zoneName="Alterac Mountains", target={kind="npc", id=10838, name="Commander Ashlam Valorfist"}, section="Skeleton Key"}, -- 1
      {t="C", q=5092, name="Clear the Way", level=52, mapID=1422, x=47.3, y=84.3, zoneName="Western Plaguelands", note="Kill 10 Skeletal Flayer, Kill 10 Slavering Ghoul", section="Skeleton Key"}, -- 2
      {t="T", q=5092, name="Clear the Way", level=52, mapID=1416, x=78.7, y=29, zoneName="Alterac Mountains", target={kind="npc", id=10838, name="Commander Ashlam Valorfist"}, section="Skeleton Key"}, -- 3
      {t="A", q=5097, name="All Along the Watchtowers", level=56, mapID=1416, x=78.7, y=29, zoneName="Alterac Mountains", target={kind="npc", id=10838, name="Commander Ashlam Valorfist"}, section="Skeleton Key"}, -- 4
      {t="C", q=5097, name="All Along the Watchtowers", level=56, mapID=1422, x=40.1, y=71.6, zoneName="Western Plaguelands", note="Kill Andorhal Tower One, Kill Andorhal Tower Two, Kill Andorhal Tower Three, Kill Andorhal Tower Four", section="Skeleton Key"}, -- 5
      {t="T", q=5097, name="All Along the Watchtowers", level=56, mapID=1416, x=78.7, y=29, zoneName="Alterac Mountains", target={kind="npc", id=10838, name="Commander Ashlam Valorfist"}, section="Skeleton Key"}, -- 6
      {t="A", q=5533, name="Scholomance", level=55, mapID=1416, x=78.7, y=29, zoneName="Alterac Mountains", target={kind="npc", id=10838, name="Commander Ashlam Valorfist"}, section="Skeleton Key"}, -- 7
      {t="T", q=5533, name="Scholomance", level=55, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 8
      {t="A", q=5537, name="Skeletal Fragments", level=57, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 9
      {t="C", q=5537, name="Skeletal Fragments", level=57, mapID=1422, x=47.3, y=84.3, zoneName="Western Plaguelands", note="Collect 15 Skeletal Fragments", section="Skeleton Key"}, -- 10
      {t="T", q=5537, name="Skeletal Fragments", level=57, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 11
      {t="A", q=5538, name="Mold Rhymes With...", level=57, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 12
      {t="T", q=5538, name="Mold Rhymes With...", level=57, mapID=1446, x=51.5, y=28.8, zoneName="Tanaris", target={kind="npc", id=5411, name="Krinkle Goodsteel"}, section="Skeleton Key"}, -- 13
      {t="A", q=5801, name="Fire Plume Forged", level=57, mapID=1446, x=51.5, y=28.8, zoneName="Tanaris", target={kind="npc", id=5411, name="Krinkle Goodsteel"}, section="Skeleton Key"}, -- 14
      {t="C", q=5801, name="Fire Plume Forged", level=57, mapID=1449, x=48.9, y=47, zoneName="Un'Goro Crater", note="Get Unfinished Skeleton Key", section="Skeleton Key"}, -- 15
      {t="T", q=5801, name="Fire Plume Forged", level=57, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 16
      {t="A", q=5803, name="Araj's Scarab", level=60, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 17
      {t="C", q=5803, name="Araj's Scarab", level=60, mapID=1422, x=45.3, y=69.2, zoneName="Western Plaguelands", note="Get Araj's Scarab", section="Skeleton Key"}, -- 18
      {t="T", q=5803, name="Araj's Scarab", level=60, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 19
      {t="A", q=5505, name="The Key to Scholomance", level=60, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 20
      {t="T", q=5505, name="The Key to Scholomance", level=60, mapID=1416, x=78.6, y=28.6, zoneName="Alterac Mountains", target={kind="npc", id=11056, name="Alchemist Arbington"}, section="Skeleton Key"}, -- 21
    },
  },
  ["attune:bwl"] = { kind="attune", name="Blackwing Lair", desc="Blackhand's Command, for Blackwing Lair", level=55, questIds={7761},
    steps = {
      {t="A", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=34.9, y=27.9, zoneName="Burning Steppes", target={kind="item", id=18987, name="Blackhand's Command"}, note="Starts from Blackhand's Command", section="Blackwing Lair"}, -- 1
      {t="T", q=7761, name="Blackhand's Command", level=60, mapID=1428, x=29.4, y=38.3, zoneName="Burning Steppes", target={kind="object", id=179880, name="Drakkisath's Brand"}, note="Inside Blackrock Spire", section="Blackwing Lair"}, -- 2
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
