-- The Thieves Guild Quest (8.2) - Theodore Loveless' key
-- Use key (7934) on door (aid 51394) during Mission 06

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(PlayerStorageKeys.thievesGuild.Mission06) == 2 then
		if target:getActionId() == 51394 and item:getId() == 7934 then
			player:removeItem(7934, 1)
			player:say("In your haste you break the key while slipping in.", TALKTYPE_MONSTER_SAY)
			player:teleportTo(Position(32359, 32788, 6))
			return true
		end
	end
	return false
end

action:id(7934)
action:register()
