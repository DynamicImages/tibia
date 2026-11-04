-- Lion Trophy Quest reward (8.00, Formorgar Mines)
-- Use-object: chest (2472), uid 50055, at (32154, 31116, 9), in the deep
-- Formorgar Mines complex (Nightmare / Crystal Spider dungeon west and
-- north-west of Svargrond).
-- Map fill (verified 2026-11-03 from World.otbm, md5 7097c5aceeef5d9c93a1aacb38d9864e):
--   bag (2853) holding lion trophy (7400) x1, shard (7290) x1,
--   platinum coin (3035) x2.
-- Wiki reward (Lion Trophy Quest, 8.00): Lion Trophy, Shard,
-- 2 Platinum Coins -- identical.
-- One-shot on Storage.Quest.U8_0.LionTrophy (41183; see NOTES.md patch).
-- No quests.xml entry: plain uid chest quest (annihilator/POI pattern).
-- Requirement (wiki): Ice Islands up to mission 9 (Formorgar Mines 1)
-- to enter the mines -- access gating is the mines door, not this script.

local STORAGE = Storage.Quest.U8_0.LionTrophy

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local lionTrophyReward = Action()
function lionTrophyReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	totalWeight = totalWeight + itemWeight(2853, 1)
	totalWeight = totalWeight + itemWeight(7400, 1)
	totalWeight = totalWeight + itemWeight(7290, 1)
	totalWeight = totalWeight + itemWeight(3035, 2)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end
	bag:addItem(7400, 1)
	bag:addItem(7290, 1)
	bag:addItem(3035, 2)

	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
	return true
end

lionTrophyReward:uid(50055)
lionTrophyReward:register()
