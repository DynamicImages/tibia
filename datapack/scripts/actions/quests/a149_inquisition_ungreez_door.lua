-- Inquisition: Ungreez door (aid 1004, closed door 5113 at
-- (33146, 31639, 11)).
-- Gate: fork TheInquisitionQuest.Questline == 18 (the pack's step 18,
-- Mission 6: The Demon Ungreez), NOT generic storage(1004). At the
-- step, a closed door opens and the player is teleported onto the
-- door tile (the pack's teleport-to-door pattern); an already-open
-- door at the step passes the player onto the door tile the same way.
-- Before the step the handler is a silent no-op, so the door stays
-- closed instead of opening under the generic quest-door handler.
-- This shadows the generic handler for this aid only. The serving
-- boss_room.lua exitMovement:aid(1004) is a separate MoveEvent
-- registry entry and is untouched.
local INQUISITION = Storage.Quest.U8_2.TheInquisitionQuest
local CLOSED_DOOR = 5113
local OPEN_DOOR = 5114

local ungreezDoor = Action()
function ungreezDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(INQUISITION.Questline) ~= 18 then
		return true
	end
	if item:getId() == CLOSED_DOOR then
		item:transform(OPEN_DOOR)
	end
	player:teleportTo(toPosition, true)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
ungreezDoor:aid(1004)
ungreezDoor:register()
