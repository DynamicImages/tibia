-- The Hidden City of Beregar: elevator pair (teleports 1949).
-- One MoveEvent per aid (Batch 1 lesson: multi-aid binds failed to
-- fire). Gate is the fork GoingDown flag == 2, else the gate message
-- and no teleport. Down: aid 50092 at (32611, 31497, 14) ->
-- (32612, 31499, 15). Up: aid 50093 at (32611, 31497, 15) ->
-- (32612, 31499, 14).
local BER = Storage.Quest.U8_4.TheHiddenCityOfBeregar

local elevatorDown = MoveEvent()
function elevatorDown.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(BER.GoingDown) == 2 then
		player:teleportTo(Position(32612, 31499, 15))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't know how to use this yet.")
	end
	return true
end
elevatorDown:type("stepin")
elevatorDown:aid(50092)
elevatorDown:register()

local elevatorUp = MoveEvent()
function elevatorUp.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(BER.GoingDown) == 2 then
		player:teleportTo(Position(32612, 31499, 14))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't know how to use this yet.")
	end
	return true
end
elevatorUp:type("stepin")
elevatorUp:aid(50093)
elevatorUp:register()
