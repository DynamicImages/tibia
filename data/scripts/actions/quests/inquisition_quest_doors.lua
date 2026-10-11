-- The Inquisition Quest: storage-gated doors in the Thais temple.
-- * Back-room door (32316,32264,8): item 5105 "closed door", aid 12161.
--   Opens once the player started Mission 1 (inquisitionMission01 >= 1).
-- * Reward-room door (32320,32258,9): item 5105 "closed door", uid 9021.
--   Opens once Henricus granted the final demon hunter addon
--   (inquisitionRewardDoor == 1). Both verified in World.otbm by OTBM scan.
-- Door pair: 5105 (closed) <-> 5106 (open). Transform preserves aid/uid.

local MISSION_DOOR_AID = 12161
local REWARD_DOOR_UID = 9021
local CLOSED_DOOR = 5105
local OPEN_DOOR = 5106

local questDoors = Action()

function questDoors.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()

	if itemId == OPEN_DOOR then
		item:transform(CLOSED_DOOR)
		return true
	end

	if itemId ~= CLOSED_DOOR then
		return false
	end

	local allowed = false
	if item:getActionId() == MISSION_DOOR_AID then
		allowed = player:getStorageValue(PlayerStorageKeys.inquisitionMission01) >= 1
	elseif item:getUniqueId() == REWARD_DOOR_UID then
		allowed = player:getStorageValue(PlayerStorageKeys.inquisitionRewardDoor) == 1
	end

	if allowed then
		item:transform(OPEN_DOOR)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The door seems to be sealed against unwanted intruders.")
	end
	return true
end

questDoors:aid(MISSION_DOOR_AID)
questDoors:uid(REWARD_DOOR_UID)
questDoors:register()
