-- The New Frontier Quest: snake-head teleport (7th Tome of Knowledge). STAGED ONLY.
-- Source: Canary movements_snake_head_teleport.lua, verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier.SnakeHeadTeleport (42731 in our tree).
-- Tiles (33004/33005, 31540, 0) exist on both branch and live maps (magic forcefield
-- 1949 present, no aid -- position binding is the correct form here).
local tpPos = {
	{ x = 33004, y = 31540, z = 0 },
	{ x = 33005, y = 31540, z = 0 },
}

local destination = Position(33197, 31347, 6)
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local teleport = MoveEvent()

function teleport.onStepIn(player, item, position, fromPosition)
	if not player then
		return true
	end
	if player:getStorageValue(TheNewFrontier.SnakeHeadTeleport) == 1 then
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

for a = 1, #tpPos do
	teleport:position(tpPos[a])
end
teleport:register()
