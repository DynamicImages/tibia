-- Annihilator reward chests (real-map chests uid 4015-4018, aid 2215,
-- 33227-33233,31656,13). One reward per player ever, gated by
-- PlayerStorageKeys.annihilatorReward (30015). Chest order west -> east:
-- demon armor, magic sword, stonecutter axe, present {annihilation bear}.
--
-- 2026-12-12 (quest-grounding/ORPHAN-ID.md): rebound uid -> aid 2215 to
-- match orts2+klonera registration (specialQuests choose-one) and
-- angelion-86 map uid/aid/position agreement; contents now cloned from
-- the map chest (present is 2856 containing the bear, not the old
-- handler-given 906 + separate bear). Other choose-one groups live in
-- choose_one_rewards.lua; this one keeps its completion markers here.

local action = Action()
function action.onUse(player, chest, fromPosition, target, toPosition, isHotkey)
	if chest:getActionId() ~= 2215 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.annihilatorReward) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local items = chest:getItems()
	if #items == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local totalWeight = 0
	for _, item in pairs(items) do
		totalWeight = totalWeight + item:getWeight()
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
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
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		string.format("You have found %s.", chest:getContentDescription()))
	for _, item in pairs(items) do
		player:addItemEx(item:clone(), true)
	end
	return true
end

action:aid(2215)
action:register()
