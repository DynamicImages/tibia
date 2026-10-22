-- Banshee Quest: reward modal handler.
-- The reward chest action (data/scripts/actions/quests/banshee_queen_reward.lua,
-- uid 15043) opens ModalWindow 15043 with six choices; this creaturescript
-- receives the player's answer and grants the chosen reward exactly once,
-- gated by PlayerStorageKeys.bansheeQuestReward (600515) - the same key the
-- chest action checks before opening the window.
-- Reward ids are LIVE client-id space, identical to the action's table
-- (verified against data/items/items.xml: 3079 boots of haste, 3281 giant
-- sword, 3428 tower shield, 3049 stealth ring, 3081 stone skin amulet,
-- 3035 platinum coin).
-- Written 2026-10-22: the action shipped without this handler, so answering
-- the modal granted nothing. Registration follows the party_icons.lua
-- pattern (self-contained login event), matching the action's contract
-- ("registered as BansheeRewardModal on login").

local MODAL_WINDOW_ID = 15043
local BUTTON_CHOOSE = 1

local rewards = {
	{ id = 3079, count = 1 },   -- boots of haste
	{ id = 3281, count = 1 },   -- giant sword
	{ id = 3428, count = 1 },   -- tower shield
	{ id = 3049, count = 1 },   -- stealth ring
	{ id = 3081, count = 1 },   -- stone skin amulet (1x, not 10x)
	{ id = 3035, count = 100 }, -- platinum coin
}

local loginEvent = CreatureEvent("BansheeRewardModalLogin")

function loginEvent.onLogin(player)
	player:registerEvent("BansheeRewardModal")
	return true
end

loginEvent:type("login")
loginEvent:register()

local modalEvent = CreatureEvent("BansheeRewardModal")

function modalEvent.onModalWindow(player, modalWindowId, buttonId, choiceId)
	if modalWindowId ~= MODAL_WINDOW_ID then
		return true
	end

	if buttonId ~= BUTTON_CHOOSE then
		return true
	end

	-- Defense in depth: the chest action already refuses to open the
	-- window once the reward is taken, but a forged answer must not
	-- grant a second reward either.
	if player:getStorageValue(PlayerStorageKeys.bansheeQuestReward) ~= -1 then
		return true
	end

	local reward = rewards[choiceId]
	if not reward then
		return true
	end

	local itemType = ItemType(reward.id)
	if player:getFreeCapacity() < itemType:getWeight() * reward.count then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:addItem(reward.id, reward.count)
	player:setStorageValue(PlayerStorageKeys.bansheeQuestReward, 1)
	if reward.count > 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You have found %dx %s.", reward.count, itemType:getName()))
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. itemType:getName() .. ".")
	end
	return true
end

modalEvent:type("modalwindow")
modalEvent:register()
