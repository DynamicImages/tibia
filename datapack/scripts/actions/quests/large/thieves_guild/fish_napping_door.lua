-- The Thieves Guild Quest (8.2) - Fish napping door
-- AID 51394: slip through door during Mission 06

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.thievesGuild.Mission06) == 3 then
		player:say("You slip through the door", TALKTYPE_MONSTER_SAY)
		player:teleportTo(Position(32359, 32786, 6))
	end
	return true
end

action:aid(51394)
action:register()
