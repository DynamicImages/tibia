-- Ape City: parchment decyphering (aid 12124, stone tile 419 at
-- (33305, 32861, 13)). Stepin.
-- If the fork ApeCity Questline is 7 and ParchmentDecyphering is not
-- already 1, stepping sets it to 1. The glyph line is spoken on every
-- step regardless of state.
local APE = Storage.Quest.U7_6.TheApeCity

local parchment = MoveEvent()
function parchment.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(APE.Questline) == 7
			and player:getStorageValue(APE.ParchmentDecyphering) ~= 1 then
		player:setStorageValue(APE.ParchmentDecyphering, 1)
	end
	player:say("!-! -O- I_I (/( --I Morgathla", TALKTYPE_MONSTER_SAY)
	return true
end
parchment:type("stepin")
parchment:aid(12124)
parchment:register()
