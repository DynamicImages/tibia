-- Frost Dragon Quest reward (8.00, Okolnir near Svargrond)
-- Use-object: box (2473), uid 50038, at (32146, 31430, 8).
-- The only uid container in the Okolnir dungeon bbox; Frost Dragon and
-- Frost Dragon Hatchling spawns surround it.
-- Map fill (verified 2026-11-03 from World.otbm, md5 7097c5aceeef5d9c93a1aacb38d9864e):
--   bag (2853) holding shard (7290) x1, bullseye potion (7443) x1,
--   platinum coin (3035) x10.
-- Wiki reward (Frost Dragon Quest, 8.00): 1 Shard, 1 Bullseye Potion,
-- 10 Platinum Coins -- identical.
-- One-shot on Storage.Quest.U8_0.FrostDragon (41182; see NOTES.md patch).
-- No quests.xml entry: plain uid chest quest (annihilator/POI pattern).

local STORAGE = Storage.Quest.U8_0.FrostDragon

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local frostDragonReward = Action()
function frostDragonReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	totalWeight = totalWeight + itemWeight(2853, 1)
	totalWeight = totalWeight + itemWeight(7290, 1)
	totalWeight = totalWeight + itemWeight(7443, 1)
	totalWeight = totalWeight + itemWeight(3035, 10)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end
	bag:addItem(7290, 1)
	bag:addItem(7443, 1)
	bag:addItem(3035, 10)

	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
	return true
end

frostDragonReward:uid(50038)
frostDragonReward:register()
