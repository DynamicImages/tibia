-- RevScript conversion (mechanical) of data/actions/scripts/quests/annihilator_reward.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local annihilatorReward = Action()

-- Annihilator reward chests (real 8.6 map, uniqueids 4015-4018)
-- One reward per player ever, gated by PlayerStorageKeys.annihilatorReward (30015).
-- Chest order west -> east: demon armor, magic sword, stonecutter axe, present.

local rewards = {
	[4015] = { id = 2494 }, -- demon armor
	[4016] = { id = 2400 }, -- magic sword
	[4017] = { id = 2431 }, -- stonecutter axe
	[4018] = { id = 1990, extra = 2326 }, -- present (+ annihilation bear)
}

function annihilatorReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local reward = rewards[item:getUniqueId()]
	if not reward then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.annihilatorReward) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local itemType = ItemType(reward.id)
	if itemType:getId() == 0 then
		return false
	end

	if player:getFreeCapacity() < itemType:getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:addItem(reward.id, 1)
	if reward.extra then
		player:addItem(reward.extra, 1)
	end
	player:setStorageValue(PlayerStorageKeys.annihilatorReward, 1)
	player:addAchievement("Annihilator")
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. itemType:getName() .. ".")
	return true
end

annihilatorReward:uid(4015, 4016, 4017, 4018)
annihilatorReward:register()
