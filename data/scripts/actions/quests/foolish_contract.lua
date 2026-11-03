-- What a Foolish Quest, mission 9 (sign Sam's contract) — adapted from Canary
-- data-otservbr-global/scripts/quests/what_a_foolish_quest/action_contract.lua
-- TFS 1.8 adaptation: target.itemid -> target:getId() (serving idiom).
-- No position dependence; no storage key needed beyond Canary's Contract
-- (41524, already in our storages.lua). Item names diverge, ids match:
-- 127 inkwell (Canary "magical inkwell"), 129 contract, 128 signed contract.
local whatFoolishContract = Action()
function whatFoolishContract.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- FIX C1: guard the target like serving botany_sampling does. Without
	-- it, use-with attempts whose target does not resolve to an item log
	-- "attempt to call a nil value (method 'getId')" (142 such errors in
	-- prover runs 1-3, all from inventory-target matrix attempts and
	-- wrong-stackpos brute attempts; the correct ground-target path was
	-- unaffected). The guard turns those into a clean false.
	if not target or not target:isItem() then
		return false
	end

	if target:getId() ~= 129 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Contract) ~= 1 then
		return false
	end

	player:say("You sign the contract", TALKTYPE_MONSTER_SAY)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	item:remove()
	target:transform(128)
	return true
end

whatFoolishContract:id(127)
whatFoolishContract:register()
