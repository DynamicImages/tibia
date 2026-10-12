-- Demon Oak Quest - Reward chest inside the felled tree
-- Gives the quest reward after the tree is defeated and Oldrak confirms (Done == 2)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.DemonOak.Done) ~= 2 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.DemonOak.Reward) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The tree is empty.")
		return true
	end

	-- Reward: demonbone and rare items from the heart of the tree
	player:addItem(7431, 1) -- demonbone
	player:addItem(2152, 50) -- 50 platinum coins
	player:setStorageValue(PlayerStorageKeys.DemonOak.Reward, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You found the heart of the demon oak!")
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

action:uid(1002)
action:register()
