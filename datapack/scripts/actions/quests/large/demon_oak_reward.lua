-- Demon Oak Quest - Reward chest inside the felled tree
-- Gives the quest reward after the tree is defeated and Oldrak confirms (Done == 2)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- KEY-RECONCILIATION 2026-11-03: U8_2 has no Reward key, and the
	-- once-flag must not be a private key no one else reads. Orts2's
	-- oak chest sets Done = 3 on taking the reward, and serving Avar Tar
	-- reads Done == 3 (with Annihilator) for the helmet addon — so Done
	-- 1 = defeated, 2 = Oldrak told the secret, 3 = reward taken.
	if player:getStorageValue(Storage.Quest.U8_2.TheDemonOak.Done) == 3 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The tree is empty.")
		return true
	end

	if player:getStorageValue(Storage.Quest.U8_2.TheDemonOak.Done) ~= 2 then
		return false
	end

	-- Reward: demonbone and rare items from the heart of the tree
	player:addItem(7431, 1) -- demonbone
	player:addItem(3035, 50) -- 50 platinum coins
	player:setStorageValue(Storage.Quest.U8_2.TheDemonOak.Done, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You found the heart of the demon oak!")
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

action:uid(1002)
action:register()
