-- The Ice Islands Quest (8.0) - Anthill ecological terrorism
-- Use jug (7243) on anthill (1079), then jug of ants (7244) on mast

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	local targetId = target:getId()
	local mast = { x = 32360, y = 31365, z = 7 }

	if targetId == 1079 and itemId == 7243 then
		if player:getStorageValue(PlayerStorageKeys.TheIceIslands.Questline) == 6 then
			toPosition:sendMagicEffect(CONST_ME_GROUNDSHAKER)
			player:setStorageValue(PlayerStorageKeys.TheIceIslands.Mission03, 2)
			player:say("You fill the jug with ants.", TALKTYPE_MONSTER_SAY)
			item:transform(7244)
		end
	elseif targetId == 4940 and itemId == 7244
	and toPosition.x == mast.x and toPosition.y == mast.y and toPosition.z == mast.z then
		if player:getStorageValue(PlayerStorageKeys.TheIceIslands.Questline) == 6 then
			toPosition:sendMagicEffect(CONST_ME_HITAREA)
			player:setStorageValue(PlayerStorageKeys.TheIceIslands.Questline, 7)
			player:setStorageValue(PlayerStorageKeys.TheIceIslands.Mission03, 3)
			player:say("You released ants on the hill.", TALKTYPE_MONSTER_SAY)
			player:removeItem(7243, 1)
		end
	end
	return true
end

action:id(7243, 7244)
action:register()
