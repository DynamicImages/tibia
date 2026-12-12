-- Children of the Revolution — adapted from Canary v3.6.1.
-- Canary source: movements_stair.lua (MoveEvent :uid(3169) stepin).
-- Translation: Canary U8_54 family -> serving FLAT family. No new key.
-- STAIR 1977-GATE: Canary's stair body runs only when the stepped tile
--   holds item 1977 (stone stairs) — which only the click mechanism
--   creates (1897 -> 1977). Branch stepins drop the gate (transition
--   fires on any step). The adapted form keeps Canary's gate: the stair
--   transition is proof the click chain ran, not a free step.
--   Stair (33265,31116,8), uid 3169 on item 8288; upper stair
--   (33265,31116,7) holds 566 (stone stairway) which flips to 8281
--   (iron floor) for 150 s.
--   COLLISION: same :uid(3169) MoveEvent as branch stepins — do NOT
--   deploy alongside p1p2_children_revolution_stepins.lua.
--   PROVER STATUS: stair gate-negative proven (run 1); stair-via-click
--   transition proven (run 1 click-stair); full click chain pending.
local C = Storage.Quest.U8_54.ChildrenOfTheRevolution

local stairsPosition = Position(33265, 31116, 7)

local function revertStairs()
	Tile(stairsPosition):getItemById(8281):transform(566)
end

local stair = MoveEvent()
function stair.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	-- check if going upstairs
	if not Tile(position):getItemById(1977) then
		return true
	end
	local stairs = Tile(stairsPosition):getItemById(566)
	if stairs then
		stairs:transform(8281)
		addEvent(revertStairs, 5 * 30 * 1000)
	end
	player:say("The area around the gate is suspiciously quiet, you have a bad feeling about this.", TALKTYPE_MONSTER_SAY)
	if player:getStorageValue(C.Mission05) == 1 then
		player:setStorageValue(C.Mission05, 2)
	end
	return true
end
stair:type("stepin")
stair:uid(3169)
stair:register()
