-- The Inquisition Quest: the witches' grimoire chest (Mission 2: Eclipse).
-- Chest at 32649,31932,1 in World.otbm (uid 1016, verified by OTBM scan).
-- Gives the witches' grimoire (item 8702 in this datapack's items.xml).
-- One grimoire per player; the storage doubles as the quest-log anchor.

local GRIMOIRE_ITEMID = 8702 -- "the witches' grimoire"

local grimoireChest = Action()

function grimoireChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.inquisitionWitchesGrimoire) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		return true
	end

	if player:getFreeCapacity() < ItemType(GRIMOIRE_ITEMID):getWeight() then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	player:setStorageValue(PlayerStorageKeys.inquisitionWitchesGrimoire, 1)
	player:addItem(GRIMOIRE_ITEMID, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found the witches' grimoire.")
	return true
end

grimoireChest:uid(1016)
grimoireChest:register()
