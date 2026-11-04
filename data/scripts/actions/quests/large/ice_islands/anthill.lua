-- The Ice Islands Quest (8.0) - Anthill ecological terrorism
-- Use jug (7243) on anthill (1079), then jug of ants (7244) on mast

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	local targetId = target:getId()
	local mast = { x = 32360, y = 31365, z = 7 }

	if targetId == 1079 and itemId == 7243 then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 6 then
			toPosition:sendMagicEffect(CONST_ME_GROUNDSHAKER)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission03, 2)
			player:say("You fill the jug with ants.", TALKTYPE_MONSTER_SAY)
			item:transform(7244)
		end
	elseif targetId == 4940 and itemId == 7244
	and toPosition.x == mast.x and toPosition.y == mast.y and toPosition.z == mast.z then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 6 then
			toPosition:sendMagicEffect(CONST_ME_HITAREA)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 7)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission03, 3)
			player:say("You released ants on the hill.", TALKTYPE_MONSTER_SAY)
			-- KEY-RECONCILIATION 2026-11-03 (mast quirk): the used item IS
			-- 7244 (jug of ants); orts2 mast branch transforms it back to
			-- an empty jug (7243) instead of removing anything. The old
			-- removeItem(7243) removed a jug the player no longer held
			-- (no-op, ants jug kept) or a spare empty jug. Transforming
			-- the used item matches orts2 the_ice_islands.lua mast branch.
			item:transform(7243)
		end
	end
	return true
end

action:id(7243, 7244)
action:register()
