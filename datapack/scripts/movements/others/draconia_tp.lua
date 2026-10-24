-- Draconia - Lever portal (aid 4253)
-- The four levers on the tower's entrance floor must read
-- off/on/off/on; stepping into the magic forcefield then teleports to
-- Ab'Dendriel. Any other combination dumps the player in the corner of
-- the same room.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/draconia_tp.lua, registered there on actionid
-- 4253 - the same stamp our World.otbm carries on the forcefield at
-- (32805, 31587, 1)), converted to this fork's MoveEvent revscript
-- style. Item translation: angelion's lever ids 1945/1946 are the
-- switch items 2772 (off) / 2773 (on) in this fork's item space, and
-- our map's four levers at (32802-32805, 31584, 1) are all item 2772.

local config = {
	[4253] = {
		positions = {
			{ position = Position(32802, 31584, 1), itemId = 2772 },
			{ position = Position(32803, 31584, 1), itemId = 2773 },
			{ position = Position(32804, 31584, 1), itemId = 2772 },
			{ position = Position(32805, 31584, 1), itemId = 2773 },
		},
		successPosition = Position(32701, 31639, 6),
		failPosition = Position(32802, 31587, 1),
	},
}

local draconiaTp = MoveEvent()
function draconiaTp.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local teleport = config[item:getActionId()]
	if not teleport then
		return true
	end

	for i = 1, #teleport.positions do
		local lever = teleport.positions[i]
		local tile = Tile(lever.position)
		local leverItem = tile and tile:getItemById(lever.itemId)
		if not leverItem then
			player:teleportTo(teleport.failPosition)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end

	player:teleportTo(teleport.successPosition)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

draconiaTp:aid(4253)
draconiaTp:register()
