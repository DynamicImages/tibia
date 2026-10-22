-- Banshee Quest: reward chest (uid 15043).
-- Real Tibia behavior (wiki: The_Queen_of_the_Banshees_Quest):
-- the reward room has SIX chests and the player may CHOOSE ONE reward.
-- This script opens a modal dialog with the six choices; the actual
-- item grant happens in data/scripts/creaturescripts/others/banshee_reward_modal.lua
-- (registered as "BansheeRewardModal" on login).
local MODAL_WINDOW_ID = 15043
local BUTTON_CHOOSE = 1
local BUTTON_CANCEL = 2

local rewards = {
	{ id = 3079, count = 1 },   -- boots of haste
	{ id = 3281, count = 1 },   -- giant sword
	{ id = 3428, count = 1 },   -- tower shield
	{ id = 3049, count = 1 },   -- stealth ring
	{ id = 3081, count = 1 },   -- stone skin amulet (1x, not 10x)
	{ id = 3035, count = 100 }, -- platinum coin
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 15043 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.bansheeQuestReward) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It's empty.")
		return true
	end

	local window = ModalWindow(MODAL_WINDOW_ID, "Banshee Quest Reward",
		"The queen grants you one reward. Choose wisely - you may only take one.")
	window:addButton(BUTTON_CHOOSE, "Choose")
	window:addButton(BUTTON_CANCEL, "Cancel")
	window:setDefaultEnterButton(BUTTON_CHOOSE)
	window:setDefaultEscapeButton(BUTTON_CANCEL)

	for index, reward in ipairs(rewards) do
		local itemType = ItemType(reward.id)
		local name = itemType:getName()
		if reward.count > 1 then
			window:addChoice(index, string.format("%dx %s", reward.count, name))
		else
			window:addChoice(index, name)
		end
	end

	window:sendToPlayer(player)
	return true
end

action:uid(15043)
action:register()
