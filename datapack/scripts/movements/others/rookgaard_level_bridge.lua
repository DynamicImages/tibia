-- Rookgaard level bridge gate (position-bound, no aid stamps exist here).
-- Sourced rule (coordinator-verified): level 1 players are BLOCKED from
-- crossing this bridge; level 2+ pass. This is the northern bridge out of
-- Rookgaard's city, guarded by Dallheim (spawn (32092, 32180, 6), 5 tiles
-- south of the bridge line): TibiaWiki's Dallheim page notes "He also
-- stops level 1 players from crossing the bridge", and Route:Level_1
-- notes the northern bridge has "switch tiles that may not be crossed by
-- level 1s". Dallheim's own dialogue (data/npc/crystalserver/shops/buy/
-- dallheim.lua) is dialogue only -- it does not itself block crossing,
-- so this movement gate is the missing piece, not a duplicate.
-- The two bridge tiles at (32091, 32175, 6) and (32092, 32175, 6) are
-- plain item 452 wooden floor with no actionid, so the gate binds by
-- position instead of aid, same pattern as rookgaard_premium_bridge.lua
-- (MoveEvent:position, proven in this fork).
-- Crossing runs north-south through y32175; town side is south,
-- wilderness (wolves, bears, snakes, spiders per Dallheim) is north.
-- An under-level player stepping onto either bridge tile from either
-- direction is bounced back to fromPosition with a blue magic effect
-- and Dallheim's own first sentence as the message. The map-mark clause
-- of Dallheim's line is left out deliberately: the gate does not mark
-- the map. Level 2+ passes silently, both directions.
-- This is NOT the Oracle's level-8 leaving rule (town/vocation choice
-- for leaving Rookgaard to the mainland -- a separate mechanism), and
-- it does NOT seal the hidden cave bypass: the gate binds only these
-- two bridge tiles, so the bypass route stays open as sourced.

local levelBridge = MoveEvent()

function levelBridge.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	-- GMs bypass the level rule (2026-11-05): a god/gamemaster is not
	-- stopped by Dallheim's level-1 rule; without this, a level-1 GM
	-- character cannot cross at all.
	if player:getGroup():getAccess() then
		return true
	end

	if player:getLevel() >= 2 then
		return true
	end

	player:teleportTo(fromPosition)
	fromPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are much too young and inexperienced to cross the bridge.")
	return true
end

levelBridge:type("stepin")
levelBridge:position(Position(32091, 32175, 6), Position(32092, 32175, 6))
levelBridge:register()
