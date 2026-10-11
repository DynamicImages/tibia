-- The Inquisition Quest: Ungreez's sealed door (Mission 6: The Demon Ungreez).
-- Door at 33146,31639,11 in World.otbm (item 5114 "closed door", aid 1004,
-- verified by OTBM scan). Only players on the Ungreez mission (questline 18)
-- may pass; the door walks them through to the other side.
-- Ported from canary actions_ungreez_door.lua (door swing adapted: this
-- datapack's items.xml has no open-door counterpart for 5114, so the door
-- teleports the player through instead of transforming).

local ungrezzDoor = Action()

function ungrezzDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) == 18 then
		player:teleportTo(toPosition, true)
		toPosition:sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The door seems to be sealed against unwanted intruders.")
	end
	return true
end

ungrezzDoor:aid(1004)
ungrezzDoor:register()
