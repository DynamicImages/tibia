-- RevScript of data/actions/scripts/quests/white_pearl.lua (White Pearl Quest).
-- Reward: 1x white pearl (2143) per wiki (Serpentine Tower Quest).
-- Quest flow: pot on fire -> forcefield -> quest room chest (uid 15040).

local whitePearl = Action()

function whitePearl.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.whitePearlQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	-- Wiki: ONE white pearl (not four)
	player:addItem(2143, 1)
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a white pearl.")
	return true
end

whitePearl:uid(15040)
whitePearl:register()
