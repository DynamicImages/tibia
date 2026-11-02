-- The New Frontier Quest: corruption hole gate (8th Tome of Knowledge). STAGED ONLY.
-- Source: Canary movement_corruption_hole.lua, verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier.CorruptionHole (42732 in our tree).
-- Tile (33345, 31116, 7) holds a loose stone pile (593) on both branch and live maps.
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local corruptionhole = MoveEvent()

function corruptionhole.onStepIn(player, item, position, fromPosition)
	if not player then
		return true
	end
	if player:getStorageValue(TheNewFrontier.CorruptionHole) < 1 then
		player:teleportTo(fromPosition)
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

corruptionhole:position({ x = 33345, y = 31116, z = 7 })
corruptionhole:register()
