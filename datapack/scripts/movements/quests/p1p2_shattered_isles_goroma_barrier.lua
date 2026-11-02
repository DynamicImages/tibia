-- The Shattered Isles Quest: Goroma energy barrier (stepin aid 4000).
-- Source mechanism (paraphrased): orts2 missions/the_shattered_isles.lua.
-- Gate: fork Storage.TheShatteredIsles.TheCounterspell == 4 passes;
-- anything else is repelled with an energy effect and a 2-tile east push
-- from the stepped tile (pack position arithmetic -- verify the push
-- direction against our Goroma map at apply time; see README).
local SHATTERED = Storage.TheShatteredIsles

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
