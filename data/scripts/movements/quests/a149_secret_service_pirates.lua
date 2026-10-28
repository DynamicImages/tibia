-- Secret Service: pirate ambush (aid 12571, wooden flooring 7357 at
-- (32640, 32735, 7)). Stepin.
-- If fork SecretService TBIMission03 is 1, stepping sets it to 2 and
-- spawns two Pirate Buccaneers beside the trigger tile. Any other
-- state is inert.
local SECRET = Storage.Quest.U8_1.SecretService

local pirates = MoveEvent()
function pirates.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(SECRET.TBIMission03) == 1 then
		player:setStorageValue(SECRET.TBIMission03, 2)
		Game.createMonster("Pirate Buccaneer", Position(32641, 32733, 7))
		Game.createMonster("Pirate Buccaneer", Position(32642, 32733, 7))
	end
	return true
end
pirates:type("stepin")
pirates:aid(12571)
pirates:register()
