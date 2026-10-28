-- Queen of the Banshees: last door (aid 50021, closed doors 5113 at
-- (32246, 31861, 14) and (32246, 31862, 14)).
-- Gate: the queen's kiss (fork-native PlayerStorageKeys.bansheeQuestKiss,
-- the key the serving banshee_queen_flame.lua already reads) must be 1
-- and LastSeal must still be below 1. Passing transforms the closed
-- door to its open pair (5114) and teleports the player through to the
-- tile beyond the door, away from where they stood. Otherwise the door
-- stays shut with the sealed message. This shadows the generic
-- quest-door handler for this aid only; the pack's 5114 -> 5115
-- transform does not match this fork's 5113/5114 door pair.
local BANSHEE = Storage.Quest.U7_2.TheQueenOfTheBanshees
local CLOSED_DOOR = 5113
local OPEN_DOOR = 5114

local lastDoor = Action()
function lastDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.bansheeQuestKiss) ~= 1
			or player:getStorageValue(BANSHEE.LastSeal) >= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"The door seems to be sealed against unwanted intruders.")
		return true
	end
	if item:getId() == CLOSED_DOOR then
		item:transform(OPEN_DOOR)
	end
	local doorPos = item:getPosition()
	local px, py = player:getPosition().x, player:getPosition().y
	local dx = doorPos.x > px and 1 or (doorPos.x < px and -1 or 0)
	local dy = doorPos.y > py and 1 or (doorPos.y < py and -1 or 0)
	player:teleportTo(Position(doorPos.x + dx, doorPos.y + dy, doorPos.z), true)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
lastDoor:aid(50021)
lastDoor:register()
