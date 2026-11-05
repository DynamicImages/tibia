-- Rookgaard sewer lever / rat bridge — CORRECTED down-state (2026-11-05).
--
-- THE BUG (Jared, in game 2026-11-05): with the bridge DOWN the side tiles
-- showed stone carvings. Cause: the old file used down-state ground ids
-- 508/509, carried over from 7.4 without conversion. In 8.6 items.xml
-- 508/509 are literally named "strange carving". The 7.4->8.6 translation
-- in lever-system-work/intent.json ("sprite-verified large stone carving
-- panels") recorded the sprite without noticing the name: the sprite IS a
-- carving. The correct 8.6 down-state is Canary's, verified against this
-- fork's items.xml: ground 352 ("dirt floor") + side item 4634/4636
-- ("shallow water", no decay), middle ground 4611 ("shallow water",
-- decays to 4599 in 60s).
--
-- MECHANISM: Canary data-otservbr-global/scripts/actions/rookgaard/
-- sewer_lever.lua, config verbatim (bridge/lever/relocate positions and
-- ids), with three documented deviations:
--   (a) BINDING: position binding kept (ours). Canary binds aid 50239;
--       our lever tiles carry no aid (dirt-floor 352 ground + switch
--       2772 on top, no aid/uid), so Canary's aid binding would never
--       fire here.
--   (b) TURN-OFF createItem GUARDED: Canary calls
--       Game.createItem(bridge.itemId, 1, bridge.position) for every
--       tile including the middle, whose itemId is nil. This file only
--       creates when itemId is set, so the script never depends on the
--       engine tolerating a nil id. Observable behavior identical.
--   (c) RELOCATION skips the ground explicitly (Canary's moveToPosition
--       skips only the bridge id). In the ON->OFF path the ground IS the
--       bridge id (5770), so the observable behavior is identical; the
--       explicit skip only covers a decayed-mid-state edge (middle ground
--       already 4599 when OFF is pulled).
-- Turn-ON transforms the ground UNCONDITIONALLY (Canary), so a decayed
-- middle (4599) still comes back up; and removes the side water items.
-- Turn-OFF relocates creatures/items off the tiles first, transforms the
-- ground to the down-state ground, and creates the side water items.
--
-- LEVER POLARITY: the item passed to onUse is the PRE-use state: a pulled
-- 2772 lever turns the bridge ON (ground -> 5770, levers -> 2773); a
-- pulled 2773 lever turns it OFF (relocate, then ground -> 352/4611/352
-- + side items 4634/4636, levers -> 2772). The shipped map state is
-- levers 2772 + bridge UP (5770), so the first pull from map state is a
-- sync pull (bridge already ON).
--
-- DEPLOY (parent): replace data/scripts/actions/sewer_lever.lua with this
-- file. NO map change (live map already has 5770 ground = up-state).
-- WARNING: lever-system-work/intent.json STILL lists the "rat-bridge" row
-- (b-ends 508/509); regenerating lever_system.lua from it would re-add a
-- second handler on these same lever tiles AND the wrong ids. Do not
-- regenerate until that row is removed from intent.json. The branch
-- lever_system.lua itself has no rat-bridge row (removed W35).
--
-- Provenance: down-state ids + mechanism from Canary
-- actions/rookgaard/sewer_lever.lua; position binding + relocate
-- positions (32102, 32205, 8) items/others and (32103, 32205, 8)
-- monsters from Canary verbatim; item names verified in this fork's
-- data/items/items.xml (508/509 "strange carving", 352 "dirt floor",
-- 4611/4634/4636 "shallow water", 5770 "drawbridge", 2772/2773 "switch").

local config = {
	bridgePositions = {
		{ position = Position(32099, 32205, 8), groundId = 352, itemId = 4634 },
		{ position = Position(32100, 32205, 8), groundId = 4611 },
		{ position = Position(32101, 32205, 8), groundId = 352, itemId = 4636 },
	},
	leverPositions = {
		Position(32098, 32204, 8),
		Position(32104, 32204, 8),
	},
	relocatePosition = Position(32102, 32205, 8),
	relocateMonsterPosition = Position(32103, 32205, 8),
	bridgeId = 5770,
	leverOff = 2772,
	leverOn = 2773,
}

local function relocateOffTile(tile)
	local ground = tile:getGround()
	local items = {}
	for _, item in ipairs(tile:getItems()) do
		if item:getId() ~= config.bridgeId and item ~= ground then
			items[#items + 1] = item
		end
	end
	for _, item in ipairs(items) do
		item:moveTo(config.relocatePosition)
	end
	for _, creature in ipairs(tile:getCreatures()) do
		if creature:isMonster() then
			creature:teleportTo(config.relocateMonsterPosition)
		else
			creature:teleportTo(config.relocatePosition)
		end
	end
end

local function syncLevers(newId)
	for _, pos in ipairs(config.leverPositions) do
		local tile = Tile(pos)
		local lever = tile and (tile:getItemById(config.leverOff) or tile:getItemById(config.leverOn))
		if lever then
			lever:transform(newId)
		end
	end
end

local sewerLever = Action()
function sewerLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local turnOn = item:getId() == config.leverOff
	if turnOn then
		for _, bridge in ipairs(config.bridgePositions) do
			local tile = Tile(bridge.position)
			local ground = tile and tile:getGround()
			if ground then
				ground:transform(config.bridgeId)
			end
			if bridge.itemId then
				local side = tile and tile:getItemById(bridge.itemId)
				if side then
					side:remove()
				end
			end
		end
		syncLevers(config.leverOn)
	else
		for _, bridge in ipairs(config.bridgePositions) do
			local tile = Tile(bridge.position)
			if tile then
				relocateOffTile(tile)
				local ground = tile:getGround()
				if ground then
					ground:transform(bridge.groundId)
				end
				if bridge.itemId then
					Game.createItem(bridge.itemId, 1, bridge.position)
				end
			end
		end
		syncLevers(config.leverOff)
	end
	return true
end
sewerLever:position(config.leverPositions[1], config.leverPositions[2])
sewerLever:register()
