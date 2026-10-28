-- Annihilator door (aid 2214, closed door 5113 at (33216, 31671, 13)).
-- Fork gate: Storage.AnnihilatorDone (600000). Once the quest is done
-- the door is sealed with a message. Before completion an open door
-- teleports the player through to the tile beyond it and closes
-- behind them (5114 -> 5113); a closed door before completion opens
-- (5113 -> 5114) so entry stays possible. Shadows the generic
-- quest-door handler for this aid only. The pack's 5114 -> 5115
-- transform does not match this fork's 5113/5114 door pair, and
-- storage key 2214 is NOT reused (it is DemonHelmetQuestBoots here).
-- NOTE: no serving script currently sets AnnihilatorDone to 1 (the
-- serving reward script uses PlayerStorageKeys.annihilatorReward);
-- the sealed branch therefore needs that key wired by the coordinator
-- before it can fire on live. Reported with this batch.
local CLOSED_DOOR = 5113
local OPEN_DOOR = 5114

local annihilatorDoor = Action()
function annihilatorDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.AnnihilatorDone) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"The door seems to be sealed against unwanted intruders.")
		return true
	end
	if item:getId() == OPEN_DOOR then
		local doorPos = item:getPosition()
		local px, py = player:getPosition().x, player:getPosition().y
		local dx = doorPos.x > px and 1 or (doorPos.x < px and -1 or 0)
		local dy = doorPos.y > py and 1 or (doorPos.y < py and -1 or 0)
		player:teleportTo(Position(doorPos.x + dx, doorPos.y + dy, doorPos.z), true)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		item:transform(CLOSED_DOOR)
	elseif item:getId() == CLOSED_DOOR then
		item:transform(OPEN_DOOR)
	end
	return true
end
annihilatorDoor:aid(2214)
annihilatorDoor:register()
