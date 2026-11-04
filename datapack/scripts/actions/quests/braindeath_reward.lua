-- Braindeath Quest reward (8.50, Fenrock near Beregar)
-- Use-object: stone coffin (1983), uid 4005, at (32546, 31522, 11).
-- Wiki: after killing the Braindeath, open the RIGHT Coffin; reward is a
-- Red Backpack containing 2 Great Health Potions, Mana Potion, Shovel,
-- Rope, 13 Platinum Coins.
-- Map fill (verified 2026-11-03 from World.otbm, md5 7097c5aceeef5d9c93a1aacb38d9864e):
--   red backpack (2867) holding great health potion (239) x2, mana potion
--   (268) x1, shovel (3457) x1, rope (3003) x1, platinum coin (3035) x13.
-- Identical to the wiki reward, including the red-backpack container.
-- One-shot on Storage.Quest.U8_5.Braindeath (42231; see NOTES.md patch).
-- No quests.xml entry: plain uid chest quest (annihilator/POI pattern).
-- NOTE: the second coffin the wiki implies was not located; only this
-- reward-exact coffin is bound. The Braindeath kill itself is not gated
-- by this script (see NOTES.md).

local STORAGE = Storage.Quest.U8_5.Braindeath

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local braindeathReward = Action()
function braindeathReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	totalWeight = totalWeight + itemWeight(2867, 1)
	totalWeight = totalWeight + itemWeight(239, 2)
	totalWeight = totalWeight + itemWeight(268, 1)
	totalWeight = totalWeight + itemWeight(3457, 1)
	totalWeight = totalWeight + itemWeight(3003, 1)
	totalWeight = totalWeight + itemWeight(3035, 13)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local backpack = player:addItem(2867, 1)
	if not backpack then
		return false
	end
	backpack:addItem(239, 2)
	backpack:addItem(268, 1)
	backpack:addItem(3457, 1)
	backpack:addItem(3003, 1)
	backpack:addItem(3035, 13)

	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a red backpack.")
	return true
end

braindeathReward:uid(4005)
braindeathReward:register()
