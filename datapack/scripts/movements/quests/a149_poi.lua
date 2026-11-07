-- A149 B4 — Pits of Inferno stepins + waterfall (POI)
-- Aids: 4001, 4002, 7799, 50022
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/pits_of_Inferno.lua
--   and data/scripts/movements/others/waterfall.lua (mechanisms paraphrased).
-- Fork itemid notes:
--   * Switches are 2772 (OFF) / 2773 (ON); packs use 1945/1946, which are
--     MILLS on this fork.
--   * 4002 BRIDGE GEOMETRY UNVERIFIED: orts2's bridge tile (32851, 32309, 11)
--     holds dirt 4799 + dirt 4797 on the live map — NO lava 598 (598 is a
--     "strange carving" on this fork, not lava). The handler is ported
--     faithfully and will no-op on the current map; the real bridge tile
--     on our map is unidentified. Do NOT guess it. Prover/mapper item.
--   * 4001 POSITION GATING: a second aid-4001 tile exists (door 1632 at
--     (32691, 32131, 10)) with no key item on the map. Only the trigger
--     tile (32848, 32277, 9) is bound here; the door tile gets no rule.
--   * 4001 ADJACENT GAP: the stone only appears when lever uid 3300 at
--     (32850, 32268, 10) is ON (2773). If no serving handler flips uid 3300,
--     the stone can never trigger — check serving for a uid-3300 handler
--     before deploy. Trigger tile confirmed: 431 aid 4001 at (32848, 32277, 9);
--     stone tile (32849, 32282, 10) holds stone 1791 only (no 1304 yet).
-- One MoveEvent per aid; 4002 needs a stepin AND a stepout MoveEvent.

-- 4001: stone stepin, position-gated to the trigger tile.
local poiStone4001 = MoveEvent()
function poiStone4001.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not (position.x == 32848 and position.y == 32277 and position.z == 9) then
		return true
	end
	local stoneTile = Tile(Position(32849, 32282, 10))
	local leverTile = Tile(Position(32850, 32268, 10))
	local leverOn = leverTile and leverTile:getItemById(2773)
	if stoneTile and not stoneTile:getItemById(1304) and leverOn then
		Game.createItem(1304, 1, Position(32849, 32282, 10))
		leverOn:transform(2772)
		player:say("You hear a rumbling from far away.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
poiStone4001:aid(4001)
poiStone4001:register()

-- 4002: drawbridge stepin/stepout pair. Stepin turns lava 598 into bridge
-- 1284 and removes dirt 4808/4810; stepout relocates the tile contents,
-- turns the bridge back into lava, and recreates the dirt.
local drawbridgeStepIn = MoveEvent()
function drawbridgeStepIn.onStepIn(creature, item, position, fromPosition)
	local bridgeTile = Tile(Position(32851, 32309, 11))
	if not bridgeTile then
		return true
	end
	local lava = bridgeTile:getItemById(598)
	if lava then
		lava:transform(1284)
	end
	local dirt = bridgeTile:getItemById(4808)
	if dirt then
		dirt:remove()
	end
	dirt = bridgeTile:getItemById(4810)
	if dirt then
		dirt:remove()
	end
	return true
end
drawbridgeStepIn:aid(4002)
drawbridgeStepIn:register()

local drawbridgeStepOut = MoveEvent()
drawbridgeStepOut:type("stepout")
function drawbridgeStepOut.onStepOut(creature, item, position, fromPosition)
	local bridgeTile = Tile(Position(32851, 32309, 11))
	if not bridgeTile then
		return true
	end
	bridgeTile:relocateTo(Position(32852, 32310, 11))
	local bridge = bridgeTile:getItemById(1284)
	if bridge then
		bridge:transform(598)
	end
	Game.createItem(4808, 1, Position(32851, 32309, 11))
	Game.createItem(4810, 1, Position(32851, 32309, 11))
	return true
end
drawbridgeStepOut:aid(4002)
drawbridgeStepOut:register()

-- 7799: trap. Teleports the player one floor down with a FIREATTACK at
-- the destination.
local poiTrap7799 = MoveEvent()
function poiTrap7799.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local destination = Position(position.x, position.y, position.z + 1)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_FIREATTACK)
	return true
end
poiTrap7799:aid(7799)
poiTrap7799:register()

-- 50022: waterfall stepin, position-dispatched. Only the first branch's
-- tile carries aid 50022 on our map; the full handler is ported because
-- the other branches can never fire here.
local waterfall50022 = MoveEvent()
function waterfall50022.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if position.x == 32966 and position.y == 32626 and position.z == 5 then
		local destination = Position(32968, 32626, 5)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_WATERSPLASH)
	elseif position.x == 32968 and position.y == 32630 and position.z == 7 then
		position:sendMagicEffect(CONST_ME_WATERSPLASH)
	elseif position.x == 32968 and position.y == 32629 and position.z == 7 then
		player:teleportTo(Position(32968, 32631, 8))
		player:setDirection(DIRECTION_SOUTH)
	elseif position.x == 32967 and position.y == 32630 and position.z == 8 then
		player:teleportTo(Position(32971, 32620, 8))
		player:setDirection(DIRECTION_EAST)
	end
	return true
end
waterfall50022:aid(50022)
waterfall50022:register()
