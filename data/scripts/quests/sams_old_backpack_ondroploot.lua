-- Sam's Old Backpack Quest: the Old and Used Backpack (3244) drop.
-- STAGED 2026-11-12 (quest-driver run 55) — NOT YET APPLIED to the serving tree.
-- Apply per window-staging/sams-backpack-drop-2026-11-12/APPLY.md, then prove
-- with tools/prover/pass2h_sams_drop.py (proof plan in APPLY.md §3).
--
-- SOURCE (no invention):
-- * TibiaWiki, Orc page (read 2026-11-12): "A single Orc that rarely spawns
--   in the Orc Fort drops an Old and Used Backpack. See also: Sam's Old
--   Backpack Quest." The Orcs page adds: "all orcs can also drop an Old and
--   Used Backpack. However, this drop is very rare and only if the orc
--   spawned at Orc Fort."
-- * Our items.xml already carries 3244 ("old and used backpack",
--   "A label on the backpack reads: Property of Sam, Thais."), so no item
--   work is owed. The turn-in chain is prover-proven (pass2e run 5, 29/29,
--   2026-11-10) and the reward chest (uid 9226) is in-world at
--   (32455,31968,14), used in-world by that proof. ONLY the acquisition leg
--   was missing: no monster in our tree drops 3244 (grep 2026-11-12), and
--   no reference pack implements the drop either (Canary: item only, no
--   loot/script; OTG: no 3244 at all; Angelion: 24 map hits, all loose
--   decoration, no uid/aid/quest context).
--
-- MECHANISM (faithful to the source, engine-idiomatic):
-- * onDropLoot Event callback (precedent: data/scripts/quests/soulpit/
--   ondroploot_soul_core.lua, same corpse:addItem injection, same
--   Event():register() style). No monster-file wiring is needed.
-- * Gate 1 — monster type is the base "Orc" only (the wiki's dropper is
--   "a single Orc", not Orc Warrior/Spearman/Shaman/etc.).
-- * Gate 2 — the orc SPAWNED at Orc Fort (Ulderek's Rock), via
--   monster:getSpawnPosition() (registered in src/luamonster.cpp, returns
--   masterPos). The fort's base-Orc spawn centres, measured from our
--   World-spawn.xml (9 centres, the complete set in x 32300-32800,
--   y 31400-31800): x 32578-32595, y 31640-31686, z 7-10. No margin added:
--   masterPos IS a spawn centre from that file. Rookgaard's Orc Fortress
--   is a different fortress and is correctly excluded — Sam is a mainland
--   NPC and the quest is mainland (the reward chest sits at 32455,31968,14).
-- * Rate: 1 in 2000 (0.05%). JUDGMENT, not source: the wiki says "very
--   rare" and gives no number, and its 35,611-sample Orc loot table records
--   zero backpacks (consistent with spawn-gating, not a flat rate). Chosen
--   rarer than the rarest normal Orc loot in our table (orc tooth,
--   210/100000 = 0.21%) and than the wiki-measured tooth (0.081%).
--   If a sourced rate ever surfaces, change DROP_DENOMINATOR only.
--
-- PROOF (owed, see APPLY.md §3): prover-tree copy with DROP_DENOMINATOR = 1
-- (guaranteed roll) must drop 3244 from a fort-spawned Orc corpse and must
-- NOT drop it from an Orc spawned outside the fort. The serving file keeps
-- 2000; the rate itself is a documented judgment call, not a provable fact.

local dropCallback = Event()

local BACKPACK_ID = 3244 -- old and used backpack
local DROP_DENOMINATOR = 2000 -- 1 in 2000 fort Orcs; JUDGMENT, see header
local ORC_FORT = { xMin = 32578, xMax = 32595, yMin = 31640, yMax = 31686, zMin = 7, zMax = 10 }

local function inOrcFort(pos)
	if not pos then
		return false
	end
	return pos.x >= ORC_FORT.xMin and pos.x <= ORC_FORT.xMax
		and pos.y >= ORC_FORT.yMin and pos.y <= ORC_FORT.yMax
		and pos.z >= ORC_FORT.zMin and pos.z <= ORC_FORT.zMax
end

function dropCallback.onDropLoot(monster, corpse)
	if not monster or not corpse then
		return
	end

	local monsterType = monster:getType()
	if not monsterType or monsterType:getName() ~= "Orc" then
		return
	end

	if not inOrcFort(monster:getSpawnPosition()) then
		return
	end

	if math.random(DROP_DENOMINATOR) ~= 1 then
		return
	end

	corpse:addItem(BACKPACK_ID, 1)
end

dropCallback:register()
