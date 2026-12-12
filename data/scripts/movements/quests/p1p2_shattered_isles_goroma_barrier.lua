-- The Shattered Isles Quest: Goroma energy barrier (stepin aid 4000).
-- Source mechanism (paraphrased): orts2 missions/the_shattered_isles.lua.
-- Gate: PlayerStorageKeys U7_8 TheCounterspell (40837) == 4 passes
-- (namespace settled 2026-12-12; flat 600343 was never set by crystal
-- Chondur, barrier never passed). Anything else is repelled with an
-- energy effect and a 2-tile east push from the stepped tile.
-- Aid 4000 absent serving map: handler dormant until stamp (W50).
local SHATTERED = Storage.Quest.U7_8.TheShatteredIsles

local goromaBarrier = MoveEvent()
function goromaBarrier.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(SHATTERED.TheCounterspell) ~= 4 then
		position:sendMagicEffect(CONST_ME_ENERGYHIT)
		player:teleportTo(Position(position.x + 2, position.y, position.z))
		return true
	end
	return true
end
goromaBarrier:type("stepin")
goromaBarrier:aid(4000)
goromaBarrier:register()
