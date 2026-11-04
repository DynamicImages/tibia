-- Skeleton Decoration Quest reward (8.00, Tyrsung)
-- Use-object: barrel (2523), uid 50056, at (32431, 31235, 8).
-- Wiki: reward "on a table in a barrel in the northern part of the room"
-- (frost-giant room); reward is Skeleton Decoration, 89 gp, Shard.
-- Map fill (verified 2026-11-03 from World.otbm, md5 7097c5aceeef5d9c93a1aacb38d9864e):
--   bag (2853) holding skeleton decoration (6525) x1, gold coin (3031)
--   x89, shard (7290) x1 -- identical to the wiki reward, and the
--   container type (barrel) matches the wiki text.
-- One-shot on Storage.Quest.U8_0.SkeletonDecoration (41186; see NOTES.md patch).
-- No quests.xml entry: plain uid chest quest (annihilator/POI pattern).
-- Requirements (wiki): none.

local STORAGE = Storage.Quest.U8_0.SkeletonDecoration

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

local skeletonDecorationReward = Action()
function skeletonDecorationReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(STORAGE) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	totalWeight = totalWeight + itemWeight(2853, 1)
	totalWeight = totalWeight + itemWeight(6525, 1)
	totalWeight = totalWeight + itemWeight(3031, 89)
	totalWeight = totalWeight + itemWeight(7290, 1)

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	local bag = player:addItem(2853, 1)
	if not bag then
		return false
	end
	bag:addItem(6525, 1)
	bag:addItem(3031, 89)
	bag:addItem(7290, 1)

	player:setStorageValue(STORAGE, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bag.")
	return true
end

skeletonDecorationReward:uid(50056)
skeletonDecorationReward:register()
