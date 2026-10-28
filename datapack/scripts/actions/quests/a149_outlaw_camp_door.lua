-- Travelling Trader: outlaw camp door (aid 1108, closed door 1642 at
-- (32660, 32192, 8)).
-- Gate: fork TheTravellingTrader.Mission02 == 3. At the step the door
-- opens (1642 -> 1643) and the player is teleported through to the
-- tile beyond the door, away from where they stood. Before the step
-- the door stays shut with the sealed message. Shadows the generic
-- quest-door handler for this aid only.
local TRADER = Storage.Quest.U8_1.TheTravellingTrader
local CLOSED_DOOR = 1642
local OPEN_DOOR = 1643

local outlawDoor = Action()
function outlawDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TRADER.Mission02) ~= 3 then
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
outlawDoor:aid(1108)
outlawDoor:register()
