-- Wrath of the Emperor Quest (8.6) - Mission 12: Just Rewards wardrobe
-- UID 3200: gives rebel outfit (366/367)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission12) == 0 then
		player:addOutfit(366, 0)
		player:addOutfit(367, 0)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found some clothes in wardrobe")
		player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission12, 1)
		player:setStorageValue(1150, 1)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The wardrobe is empty.")
		player:setStorageValue(1150, 1)
	end
	return true
end

action:uid(3200)
action:register()
