-- RevScript conversion (mechanical) of data/actions/scripts/quests/banshee_queen_reward.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local bansheeQueenReward = Action()

-- Banshee Quest: reward chest (uid 15043).
-- Claimable once after receiving the queen's kiss. Grants the classic
-- reward set: boots of haste, giant sword, tower shield, stealth ring,
-- 10 stone skin amulets and 100 platinum coins.
-- Ported from 7.4 actions/scripts/quest/banshee-queen-quest.lua
local rewards = {
	{ id = 2195, count = 1 },   -- boots of haste
	{ id = 2393, count = 1 },   -- giant sword
	{ id = 2528, count = 1 },   -- tower shield
	{ id = 2165, count = 1 },   -- stealth ring
	{ id = 2197, count = 10 },  -- stone skin amulet
	{ id = 2152, count = 100 }, -- platinum coin
}

function bansheeQueenReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15043 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.bansheeQuestReward) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It's empty.")
		return true
	end

	local totalWeight = 0
	for _, reward in ipairs(rewards) do
		totalWeight = totalWeight + ItemType(reward.id):getWeight() * reward.count
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need more capacity to loot this!")
		return true
	end

	for _, reward in ipairs(rewards) do
		player:addItem(reward.id, reward.count)
	end
	player:setStorageValue(PlayerStorageKeys.bansheeQuestReward, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found the loot of the Banshee Quest.")
	return true
end

bansheeQueenReward:uid(15043)
bansheeQueenReward:register()
