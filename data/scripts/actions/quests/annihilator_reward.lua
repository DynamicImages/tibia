-- Annihilator reward chests (real 8.6 map, uniqueids 4015-4018)
-- One reward per player ever, gated by PlayerStorageKeys.annihilatorReward (30015).
-- Chest order west -> east: demon armor, magic sword, stonecutter axe, present.

local rewards = {
	[4015] = { id = 3388 }, -- demon armor
	[4016] = { id = 3288 }, -- magic sword
	[4017] = { id = 3319 }, -- stonecutter axe
	[4018] = { id = 906, extra = 3213 }, -- present (+ annihilation bear)
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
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
	-- Completion marker: the Edron door (a149_annihilator_door.lua,
	-- aid 2214) stays sealed while Storage.AnnihilatorDone (600000)
	-- == 1, and Avar Tar's base-outfit dialogue advances it 1 -> 2.
	-- No serving script set this key before (the door script's own
	-- header notes the gap); the reward claim IS the completion
	-- event, so it is set here. No new key invented.
	player:setStorageValue(Storage.AnnihilatorDone, 1)
	-- Port-queue 2026-10-30 (JUDGMENT CALL, parent review owed): also set
	-- the U7_24 outfit key. Avar Tar's base-outfit dialogue advances
	-- TheAnnihilator.Reward 1 -> 2, but NO serving script set it to 1 --
	-- the reward claim IS the completion event (Questlog's reward.lua
	-- sets its completion storage at claim, same shape), so it is set
	-- here. Trivially revertible: delete this one line.
	player:setStorageValue(Storage.Quest.U7_24.TheAnnihilator.Reward, 1)
	player:addAchievement("Annihilator")
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. itemType:getName() .. ".")
	return true
end

action:uid(4015, 4016, 4017, 4018)
action:register()
