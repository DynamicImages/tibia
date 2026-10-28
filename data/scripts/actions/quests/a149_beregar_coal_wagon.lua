-- The Hidden City of Beregar: coal wagon (aid 50117, cart 7131 at
-- (32699, 31492, 11)). Two-cart move, no storage gate:
-- using the 7131 cart moves it +2 x toward (32717, 31492, 11);
-- using an 8749 cart carrying aid 50117 moves it -2 x (and a 7131
-- sharing its tile moves with it, per the pack mechanism).
-- Either move says SQUEEEEAK at the new position. At the 7131
-- target the cart no longer moves. Always returns true.
local coalWagon = Action()
function coalWagon.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local position = item:getPosition()
	if item:getId() == 7131 then
		if position.x >= 32717 then
			return true
		end
		position.x = position.x + 2
		item:moveTo(position)
	elseif item:getId() == 8749 then
		position.x = position.x - 2
		local tile = Tile(item:getPosition())
		if tile then
			local other = tile:getItemById(7131)
			if other then
				other:moveTo(position)
			end
		end
		item:moveTo(position)
	else
		return true
	end
	player:say("SQUEEEEAK", TALKTYPE_MONSTER_SAY, false, 0, position)
	return true
end
coalWagon:aid(50117)
coalWagon:register()
