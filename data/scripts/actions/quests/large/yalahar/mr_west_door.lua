-- In Service of Yalahar Quest (8.4) - Mr. West doors
-- UID 3081/3082: doors requiring questline >= 24

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	if uid == 3081 then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) >= 24 then
			if item:getId() == 5287 then
				player:teleportTo(toPosition, true)
				item:transform(5288)
				player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.MrWestDoor, 1)
			end
		end
	elseif uid == 3082 then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) >= 24 then
			if item:getId() == 6260 then
				player:teleportTo(toPosition, true)
				item:transform(6261)
				player:setStorageValue(PlayerStorageKeys.InServiceofYalahar.MrWestDoor, 2)
			end
		end
	end
	return true
end

action:uid(3081, 3082)
action:register()
