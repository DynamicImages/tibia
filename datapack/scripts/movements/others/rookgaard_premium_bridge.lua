-- Rookgaard premium bridge gate (position-bound, no aid stamps exist here).
-- The two bridge tiles at (32057, 32192, 7) and (32057, 32193, 7) are
-- plain item 452 wooden floor with no actionid, so the gate binds by
-- position instead of aid. Crossing runs east-west through x32057;
-- the free side is east, the premium side is west.
-- Non-premium players stepping onto either bridge tile are bounced
-- back east to the fail position (32066, 32192, 7) with a blue magic
-- effect and a message. Premium players cross freely, from either side.
-- Because the gate fires on stepin from either direction, it also
-- ejects a non-premium player already standing west who steps east
-- onto the bridge.

local failPosition = Position(32066, 32192, 7)

local premiumBridge = MoveEvent()

function premiumBridge.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	-- GMs bypass the premium rule (2026-11-05): explicit, so passage
	-- never depends on the group's isalwayspremium flag alone.
	if player:getGroup():getAccess() then
		return true
	end

	if player:isPremium() then
		return true
	end

	player:teleportTo(failPosition)
	failPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Only premium account players may cross this bridge.")
	return true
end

premiumBridge:type("stepin")
premiumBridge:position(Position(32057, 32192, 7), Position(32057, 32193, 7))
premiumBridge:register()
