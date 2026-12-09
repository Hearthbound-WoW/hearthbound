-- A tiny route for the jump-ahead tests (Tests/guide_tests.py): a detour (steps 2-4) the
-- route makes only while quest 900 is in your log, landing on step 5.
local _, ns = ...
ns.HordeGuides = ns.HordeGuides or {}
ns.HordeGuides.forever = {
  {t="A", q=4641, name="Your Place In The World", section="Test (1-5)", zoneName="Durotar"}, -- 1
  {t="F", text="Thunder Bluff", skipTo=5, skipWhen={notOnQuest={900}}, section="Test (1-5)", zoneName="Durotar"}, -- 2
  {t="A", q=901, name="The Detour", skipTo=5, skipWhen={notOnQuest={900}}, section="Test (1-5)", zoneName="Mulgore"}, -- 3
  {t="T", q=900, name="Carried Along", skipTo=5, skipWhen={notOnQuest={900}}, section="Test (1-5)", zoneName="Mulgore"}, -- 4
  {t="A", q=902, name="The Landing", section="Test (1-5)", zoneName="The Barrens"}, -- 5
  {t="T", q=902, name="The Landing", section="Test (1-5)", zoneName="The Barrens"}, -- 6
}
