-- STAGED ACTION SCRIPT (Kissing a Pig Quest, reward, 8.10). New
-- file, to live at data/scripts/actions/quests/kissing_a_pig_reward.lua.
-- Container (OTBM-verified in OUR map, md5
-- 7097c5aceeef5d9c93a1aacb38d9864e): chest 2472, aid 2000, uid
-- 1350, at (32385,32245,8) -- the farmhouse cellar west of the
-- Thais pig farm -- holding exactly firlefanz 896 and nothing
-- else. No serving script binds uid 1350 (grep 2026-11-03).
-- Pattern: the standard chest-quest shape (annihilator /
-- demon-helmet / inukaya): uid bind, done-check first ("It is
-- empty."), capacity-first grant with dynamic ItemType weights,
-- grant-then-set storage, failed addItem returns false WITHOUT
-- setting storage.
-- DESIGN CHOICE (labelled, not GT): the chest is gated ONLY by
-- its own one-time storage, like every other chest quest in the
-- tree -- NOT by PigCompleted. The spoiler's "after all missions,
-- get the reward in the cellar" is narrative order, not a proven
-- gate, and the tree-consistent behaviour is that any player who
-- reaches a quest chest claims it once. If the coordinator wants
-- the completion gate, add a PigCompleted == 1 check before the
-- done-check.
-- NOT STAGED: the quest lists' "5 Gold Coins". No transcript line
-- grants them and no map container holds them (this chest holds
-- firlefanz only); granting them would invent a mechanism (see
-- NOTES.md).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.RewardChest
-- (41374).

local STORAGE = Storage.Quest.U8_1.KissingAPig.RewardChest

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local firlefanz_chest = Action()
function firlefanz_chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = itemWeight(896, 1)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if not player:addItem(896, 1) then
		return false
	end
	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a firlefanz.")
	return true
end

firlefanz_chest:uid(1350)
firlefanz_chest:register()
