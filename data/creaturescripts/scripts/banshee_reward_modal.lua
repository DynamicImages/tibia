-- Banshee Quest: modal window answer handler.
-- Registered as "BansheeRewardModal" (type modalwindow) in creaturescripts.xml
-- and attached to players on login. Grants exactly ONE of the six rewards
-- chosen in the chest dialog (see data/actions/scripts/quests/banshee_queen_reward.lua).
local MODAL_WINDOW_ID = 15043
local BUTTON_CHOOSE = 1

local rewards = {
	{ id = 2195, count = 1 },   -- boots of haste
	{ id = 2393, count = 1 },   -- giant sword
	{ id = 2528, count = 1 },   -- tower shield
	{ id = 2165, count = 1 },   -- stealth ring
	{ id = 2197, count = 1 },   -- stone skin amulet (1x, not 10x)
	{ id = 2152, count = 100 }, -- platinum coin
}

function onModalWindow(player, modalWindowId, buttonId, choiceId)
	if modalWindowId ~= MODAL_WINDOW_ID then
		return false
	end

	-- Cancel button or dialog closed: nothing happens, player can try again.
	if buttonId ~= BUTTON_CHOOSE then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You decide to choose later.")
		return true
	end

	local reward = rewards[choiceId]
	if not reward then
		return false
	end

	-- Already claimed (double-click / race safety).
	if player:getStorageValue(PlayerStorageKeys.bansheeQuestReward) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It's empty.")
		return true
	end

	local weight = ItemType(reward.id):getWeight() * reward.count
	if player:getFreeCapacity() < weight then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need more capacity to take this reward!")
		return true
	end

	player:addItem(reward.id, reward.count)
	player:setStorageValue(PlayerStorageKeys.bansheeQuestReward, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have taken your reward from the Banshee Quest.")
	return true
end
