-- Paradox Tower entrance sacrifice (held-legs 2026-12-12)
-- Era datum otservme-fam + s3kk paradox_entrance.lua: skulls on 4 tiles
-- (32563/32565/32567/32569,31957,1), step aid13001 tile (32566,31957,1),
-- skulls removed, poison fields created, teleport (32481,31926,7).
-- Serving ids name-joined: skull 3114, poison field 105.
-- FirstParadoxAcess=10105 setter is modern crystal bookkeeping only
-- (era scripts set no storage); set here so serving storage has a setter.
local skullTiles = {
	Position(32563, 31957, 1),
	Position(32565, 31957, 1),
	Position(32567, 31957, 1),
	Position(32569, 31957, 1),
}
local destination = Position(32481, 31926, 7)

local moveEvent = MoveEvent()
function moveEvent.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local skulls = {}
	for _, tilePos in ipairs(skullTiles) do
		local tile = Tile(tilePos)
		local skull = tile and tile:getItemById(3114)
		if not skull then
			return true
		end
		skulls[#skulls + 1] = skull
	end
	for i, skull in ipairs(skulls) do
		skull:remove()
		Game.createItem(105, 1, skullTiles[i])
		skullTiles[i]:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	end
	if player:getStorageValue(Storage.Quest.U7_24.TheParadoxTower.FirstParadoxAcess) < 1 then
		player:setStorageValue(Storage.Quest.U7_24.TheParadoxTower.FirstParadoxAcess, 1)
	end
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

moveEvent:aid(13001)
moveEvent:register()
