-- Demon Oak Quest - Gravestone teleport to reward room
-- After Oldrak confirms victory (Done == 2), using the gravestone (uid 9007,
-- serving map tile 32710,32398,7; uid1001 was angelion lineage, absent map)
-- teleports the player to the reward room inside the felled tree

local rewardRoomPosition = Position(32714, 32398, 8)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_2.TheDemonOak.Done) == 2 then
		player:teleportTo(rewardRoomPosition)
		rewardRoomPosition:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	return false
end

action:uid(9007)
action:register()
