-- Druid Outfits Quest: Ceiron's waterskin sample (7.8 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/druid_outfits_quest/actions_ceirons_waterskin.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): storage only. Canary
-- Storage.Quest.U7_8.DruidOutfits.CeironsWaterskin maps 1:1 onto this
-- tree's Storage.Quest.U7_8.DruidOutfits.CeironsWaterskin (= 40786,
-- already in data/lib/core/storages.lua). No new key.
-- Item ids verified in this tree's data/items/items.xml: 5938/5939
-- Ceiron's waterskin (empty/filled), 5662 water source.
-- SERVING-MECHANISM CHECK (conditional candidacy, PASSED for this
-- file): the waterskin items and the storage key exist in this tree,
-- and no serving script for this action exists in this tree.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- uid 40096 is ABSENT map-wide -- no water source carries it. Prover
-- proof used a prover-map-only stamp (water source 5662 + uid 40096
-- fixture, restored at close); the staged file is deploy-ready, the
-- MAP placement is the open item.
-- DEPLOY PATH: data/scripts/actions/quests/druid_ceirons_waterskin.lua
local ceironsWaterskin = Action()

function ceironsWaterskin.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target.itemid == 5662 and target.uid == 40096 and player:getStorageValue(Storage.Quest.U7_8.DruidOutfits.CeironsWaterskin) ~= 1 then
		toPosition:sendMagicEffect(CONST_ME_LOSEENERGY)
		item:transform(5939)
		player:setStorageValue(Storage.Quest.U7_8.DruidOutfits.CeironsWaterskin, 1)
		player:say("You have successfully collected a special water sample from the hydra cave.", TALKTYPE_MONSTER_SAY)
	end

	return true
end

ceironsWaterskin:id(5938)
ceironsWaterskin:register()
