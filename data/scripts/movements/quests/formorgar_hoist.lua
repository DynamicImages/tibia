-- Formorgar Mines Hoist Quest
-- Step-in hoist (Canary data-otservbr-global/scripts/quests/formogar_mine_hoist/movements_hoist.lua):
-- uids 3059/3060/3061 on the hoist tiles (32157,31125,9/10/11). The hoist only
-- works once the player has found BOTH the Map (Pile of Bones, uid 20003 ->
-- FormorgarMinesHoistSkeleton 41309) and the Instructions (Box, uid 20004 ->
-- FormorgarMinesHoistChest 41310). The lever beside the middle hoist
-- (2772 unpulled / 2773 pulled at 32156,31125,10) picks the middle hoist's
-- destination: unpulled -> one floor deeper, pulled -> one floor up.
-- Replaces the old aid-15100/15101 onUse action (actions/quests/formorgar_hoist.lua,
-- deleted): the hoist is stepped on, not used, and the old shape never had its
-- aids stamped on any map.

local HOIST_SKELETON = Storage.Quest.U8_0.TheIceIslands.FormorgarMinesHoistSkeleton
local HOIST_CHEST = Storage.Quest.U8_0.TheIceIslands.FormorgarMinesHoistChest
local LEVER_POS = Position(32156, 31125, 10)

local function canUseHoist(player)
	return player:getStorageValue(HOIST_SKELETON) == 1
		and player:getStorageValue(HOIST_CHEST) == 1
end

local function makeHoist(destinationFn)
	local event = MoveEvent()
	-- REQUIRED (engine): a fresh MoveEvent defaults to MOVE_EVENT_NONE
	-- (movement.h) and registers under that type, so without this the
	-- step-in never fires (discriminator run 111: walk + /pos onto the
	-- stamped uid tiles did nothing). Canary calls hoist:type("stepin").
	event:type("stepin")
	function event.onStepIn(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then
			return true
		end
		if not canUseHoist(player) then
			player:sendCancelMessage("You must first find the hoist instruction before using it.")
			player:teleportTo(fromPosition)
			return true
		end
		local destination = destinationFn()
		position:sendMagicEffect(CONST_ME_TELEPORT)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	return event
end

-- Destinations are the EAST-ADJACENT tiles (32158,31125,z), NOT the hoist
-- tiles themselves. The Canary shape lands the player ON the next hoist
-- tile, and on this engine a handler teleportTo re-triggers the arrival
-- tile's step-in (carving ping-pong, proven 2026-11-11: 6 pearls -> 0 from
-- one walk) -- with no consumable to stop it, the hoist would oscillate
-- forever. Landing adjacent (the carving fix, same shape) needs a
-- deliberate re-step for the next floor and is safe whether or not the
-- arrival step-in fires. The adjacent tiles hold only 2187 walkable
-- ground (region dump; probe-verified).

-- 3059: top floor (z9) -> east of middle (z10)
local hoistTop = makeHoist(function()
	return Position(32158, 31125, 10)
end)
hoistTop:uid(3059)
hoistTop:register()

-- 3060: middle (z10) -> east of deeper (z11) if the lever is unpulled
-- (2772), else east of up (z9)
local hoistMiddle = makeHoist(function()
	local leverTile = Tile(LEVER_POS)
	if leverTile and leverTile:getItemById(2772) then
		return Position(32158, 31125, 11)
	end
	return Position(32158, 31125, 9)
end)
hoistMiddle:uid(3060)
hoistMiddle:register()

-- 3061: bottom floor (z11) -> east of middle (z10)
local hoistBottom = makeHoist(function()
	return Position(32158, 31125, 10)
end)
hoistBottom:uid(3061)
hoistBottom:register()
