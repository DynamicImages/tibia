-- The Outlaw Camp Quest: reward chest (bright sword + red gem in a bag).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/the_outlaw_camp/actions_the_outlaw_camp_quest.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): NO quest-log framework.
-- Canary gates the reward on player:canGetReward(rewardId, "outlaw") and
-- records player:questKV("outlaw"):set("completed", true). This tree has
-- no such gate for this quest, so the gate is rewritten to raw storage:
-- Storage.Quest.U6_4.OutlawCampQuest (= 40079, already in this
-- tree's data/lib/core/storages.lua). Storage == 1 means claimed;
-- anything else grants once and sets 1. Reward ids verified in this
-- tree's data/items/items.xml: 2853 bag, 3295 bright sword, 3039 red gem.
-- Message text preserved verbatim ("You have found a bag.").
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- uid 14091 is ABSENT map-wide -- no chest item carries it. Prover proof
-- used a prover-map-only stamp (uid 14091 on a fixture item, restored
-- at close); the staged file is deploy-ready, the MAP placement is the
-- open item.
-- RELATED (coordinator reconciliation, NOT staged here): the prover tree
-- (not the branch) holds bright_sword_chest.lua binding uid 15042 for
-- the same reward pair (no bag). If that file is ever deployed, this
-- file must NOT also deploy for the same chamber, or the reward grants
-- twice under two bindings. The branch itself has no chest script.
-- DEPLOY PATH: data/scripts/actions/quests/outlaw_camp_chest.lua
local outlawQuest = Action()

function outlawQuest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local bagId = 2853
	local rewardIds = {
		{ 3295, 1 }, -- bright sword
		{ 3039, 1 }, -- red gem
	}

	if player:getStorageValue(Storage.Quest.U6_4.OutlawCampQuest) == 1 then
		return true
	end

	local bag = player:addItem(bagId, 1)
	if bag then
		for _, reward in ipairs(rewardIds) do
			local rewardId, rewardCount = reward[1], reward[2]
			bag:addItem(rewardId, rewardCount)
		end
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
		player:setStorageValue(Storage.Quest.U6_4.OutlawCampQuest, 1)
	end

	return true
end

outlawQuest:uid(14091)
outlawQuest:register()
