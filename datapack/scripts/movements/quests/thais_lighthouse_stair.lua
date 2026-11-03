-- Thais Lighthouse Quest: stair trigger (3.0 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/thais_lighthouse/movement-stair.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): Canary's two MoveEvent objects
-- sharing one Lua variable are kept as two distinctly-named objects
-- (stepin/stepout), and the stair position is wrapped in Position().
-- Item ids verified in this tree's data/items/items.xml: 429 stone
-- tile, 7767 stairs. No storage is involved.
-- FIX (residuals 2026-11-03, prover-proven): the staged
-- thais_lighthouse_stair.lua is PROVEN NOT WORKING -- ground
-- transform() is a no-op on this engine, so the Canary transform flip
-- never fired (the uid-25010 trigger binding itself fired: trigger
-- 2772 -> 430 -> 431, uid preserved). The proven flip is
-- remove-ground + Game.createItem: stepin replaces ground 429 with
-- 7767, stepout replaces ground 7767 with 429. Raw-step proof
-- 2026-11-03: walking onto the 7767-ground tile descends to
-- (32225, 32283, 10) (south exit -- the stair's inherent direction),
-- so the flip FUNCTIONS as stairs, not just as tile content.
-- SUPERSEDES adapted/thais_lighthouse_stair.lua. Deploy THIS file to
-- data/scripts/movements/quests/thais_lighthouse_stair.lua.
-- MAP NOTE (unchanged from the superseded file): uid 25010 is ABSENT
-- map-wide on the branch map; the stair tile (32225, 32282, 9) EXISTS
-- with ground 429. The MAP placement of the trigger item remains the
-- deploy window's open item.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
local stairPosition = Position(32225, 32282, 9)

local stairIn = MoveEvent()
stairIn:type("stepin")

function stairIn.onStepIn(creature, item, position, fromPosition)
	if item.uid == 25010 then
		local tile = Tile(stairPosition)
		local ground = tile and tile:getGround()
		if ground and ground:getId() == 429 then
			ground:remove()
			Game.createItem(7767, 1, stairPosition)
		end
		item:transform(430)
	end
	return true
end

stairIn:uid(25010)
stairIn:register()

local stairOut = MoveEvent()
stairOut:type("stepout")

function stairOut.onStepOut(creature, item, position, fromPosition)
	local tile = Tile(stairPosition)
	local ground = tile and tile:getGround()
	if ground and ground:getId() == 7767 then
		ground:remove()
		Game.createItem(429, 1, stairPosition)
	end
	item:transform(431)
	return true
end

stairOut:uid(25010)
stairOut:register()
