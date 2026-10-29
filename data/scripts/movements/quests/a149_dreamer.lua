-- A149 B4 — Dreamer sacrifice teleports + White Pearl / Serpentine Tower
-- Aids: 50149, 50150 (stepins), 5630, 5631 (stepins), 5632, 5633 (actions)
-- Source mechanisms (mechanism only, never text/keys):
--   * research-inputs/crystalserver-zimbadev data-global/scripts/quests/dreamers_challenge_quest/movement_sacrifice_teleport.lua
--   * research-inputs/orts2 data/scripts/movements/quests/white_pearl.lua
--     and data/scripts/movements/quests/serpentine_tower.lua
-- Fork storage keys (verified; serving dreamers_challenge header):
--   Storage.Quest.U7_9.NightmareOutfits.Outfits = 41012,
--   Storage.Quest.U7_9.BrotherhoodOutfits.Outfits = 41015
-- Dreamer notes:
--   * POSITION GATING: carts (item 7132) at (32675, 31974, 15) and
--     (32677, 31974, 15) carry aids 50149/50150 but are NOT sacrifice
--     teleports. 50149 fires ONLY at the POI teleport 1949 at
--     (32840, 32226, 14); 50150 ONLY at (32788, 32227, 14).
--   * EFFECT FIX vs crystal: crystal sends the Sacrifice-4 effect to the
--     Sacrifice-2 position (tangled else-branch). This port sends POFF at
--     the ACTUAL destination in every branch.
--   * TELEPORT SAFETY (dreamers precedent, same as b4_poi_bazir): ground
--     check + bounce to fromPosition. All four Dreamer destinations read
--     as empty tile nodes on the 2026-10-26 live map, so these bounce
--     until the mapper fills them (LANDING OPEN in the per-aid table).
-- Serpentine notes:
--   * Switches 2772/2773 (fork) for orts2 1945/1946.
--   * 5633 wall relocate targets: same-x column at y 32869, z 9
--     (assumption — orts2 lists the four targets without per-wall mapping).
--   * Tile:relocateTo exists in fork lib (data/lib/core/tile.lua).
-- One MoveEvent per aid; one Action per serpentine aid.

local nightmareOutfits = Storage.Quest.U7_9.NightmareOutfits.Outfits
local brotherhoodOutfits = Storage.Quest.U7_9.BrotherhoodOutfits.Outfits

local function teleportOrBounce(player, destination, fromPosition)
	local tile = Tile(destination)
	if tile and tile:getGround() then
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_POFF)
	else
		player:teleportTo(fromPosition)
	end
end

-- 50149: Nightmare sacrifice. Outfits >= 2 -> Sacrifice 2, else Sacrifice.
local dreamerSacrifice50149 = MoveEvent()
function dreamerSacrifice50149.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not (position.x == 32840 and position.y == 32226 and position.z == 14) then
		return true
	end
	if player:getStorageValue(nightmareOutfits) >= 2 then
		teleportOrBounce(player, Position(32835, 32225, 14), fromPosition)
	else
		teleportOrBounce(player, Position(32844, 32228, 14), fromPosition)
	end
	return true
end
dreamerSacrifice50149:aid(50149)
dreamerSacrifice50149:register()

-- 50150: Brotherhood sacrifice. Outfits >= 2 -> Sacrifice 4, else Sacrifice 3.
local dreamerSacrifice50150 = MoveEvent()
function dreamerSacrifice50150.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not (position.x == 32788 and position.y == 32227 and position.z == 14) then
		return true
	end
	if player:getStorageValue(brotherhoodOutfits) >= 2 then
		teleportOrBounce(player, Position(32784, 32226, 14), fromPosition)
	else
		teleportOrBounce(player, Position(32790, 32227, 14), fromPosition)
	end
	return true
end
dreamerSacrifice50150:aid(50150)
dreamerSacrifice50150:register()

-- 5630: White Pearl. If the pot (2562) stands at (33145, 32862, 7),
-- teleport past it; otherwise teleport onto the pot tile. MAGIC_GREEN.
local whitePearl5630 = MoveEvent()
function whitePearl5630.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local potTile = Tile(Position(33145, 32862, 7))
	local destination = Position(33145, 32863, 7)
	if potTile and potTile:getItemById(2562) then
		destination = Position(33151, 32864, 7)
	end
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	return true
end
whitePearl5630:aid(5630)
whitePearl5630:register()

-- 5631: White Pearl exit. Teleport + MAGIC_GREEN.
local whitePearl5631 = MoveEvent()
function whitePearl5631.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local destination = Position(33147, 32864, 7)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	return true
end
whitePearl5631:aid(5631)
whitePearl5631:register()

-- 5632: Serpentine torch. If the wall (1100) stands at (33151, 32866, 8),
-- remove it with MAGIC_RED at the player; otherwise POFF.
local serpentineTorch5632 = Action()
function serpentineTorch5632.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local wallTile = Tile(Position(33151, 32866, 8))
	local wall = wallTile and wallTile:getItemById(1100)
	if wall then
		wall:remove()
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	else
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
	end
	return true
end
serpentineTorch5632:aid(5632)
serpentineTorch5632:register()

-- 5633: Serpentine lever. OFF (2772) -> remove the four stone walls (1498)
-- and flip ON (2773). ON -> clear the wall tiles into the y-32869 column,
-- recreate the walls, flip OFF. Pre-transform id is captured BEFORE
-- transforming (fork engine returns the NEW id after transform).
local serpentineWalls = {
	{ wall = Position(33148, 32867, 9), relocate = Position(33148, 32869, 9) },
	{ wall = Position(33149, 32867, 9), relocate = Position(33149, 32869, 9) },
	{ wall = Position(33148, 32868, 9), relocate = Position(33148, 32869, 9) },
	{ wall = Position(33149, 32868, 9), relocate = Position(33149, 32869, 9) },
}
local serpentineLever5633 = Action()
function serpentineLever5633.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local preId = item:getId()
	if preId == 2772 then
		for _, entry in ipairs(serpentineWalls) do
			local wallTile = Tile(entry.wall)
			local wall = wallTile and wallTile:getItemById(1498)
			if wall then
				wall:remove()
			end
		end
		item:transform(2773)
	elseif preId == 2773 then
		for _, entry in ipairs(serpentineWalls) do
			local wallTile = Tile(entry.wall)
			if wallTile then
				wallTile:relocateTo(entry.relocate)
			end
			Game.createItem(1498, 1, entry.wall)
		end
		item:transform(2772)
	end
	return true
end
serpentineLever5633:aid(5633)
serpentineLever5633:register()
