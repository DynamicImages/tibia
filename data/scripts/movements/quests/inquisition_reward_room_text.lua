-- The Inquisition Quest: "choose wisely" warning in the reward room.
-- Step-in on the three tiles in front of the reward chests
-- (32318,32251,9), (32319,32251,9), (32320,32251,9) in World.otbm
-- (verified by OTBM scan; tiles hold item 7355).
-- Ported from canary movements_reward_room_text.lua.

local textPositions = {
	Position(32318, 32251, 9),
	Position(32319, 32251, 9),
	Position(32320, 32251, 9),
}

local rewardRoomText = MoveEvent()

function rewardRoomText.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or player:getStorageValue(PlayerStorageKeys.inquisitionRewardRoomText) == 1 then
		return true
	end

	player:setStorageValue(PlayerStorageKeys.inquisitionRewardRoomText, 1)
	player:say("You can choose exactly one of these chests. Choose wisely!", TALKTYPE_MONSTER_SAY)
	return true
end

rewardRoomText:type("stepin")
for i = 1, #textPositions do
	rewardRoomText:position(textPositions[i])
end
rewardRoomText:register()
