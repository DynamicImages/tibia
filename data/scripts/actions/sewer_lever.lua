-- Rookgaard sewer lever / rat bridge (adapted replacement for the
-- "rat-bridge" row in data/scripts/actions/quests/lever_system.lua).
--
-- DEPLOY NOTE: the lever_system.lua row binds the SAME two lever tiles by
-- position. The coordinator must REMOVE that row (or regenerate
-- lever_system.lua from intent.json without it) when deploying this file,
-- or both handlers will fire on every pull. This file is staged as a
-- standalone action, not as an edit to lever_system.lua (report-only +
-- build/prove scope: no branch edits by this audit).
--
-- BINDING (ours, kept): onUse on the lever items at (32098, 32204, 8)
-- and (32104, 32204, 8). Canary binds aid 50239 (actions/rookgaard/
-- sewer_lever.lua) — our lever tiles carry NO aid (verified: dirt-floor
-- 352 ground + switch 2772 on top, no aid/uid), so Canary's aid binding
-- would never fire here. Position binding is the only portable choice.
--
-- DOWN-STATE IDS (ours, kept — NOT Canary's): sides 508/509, middle 4611.
-- Source: lever-system-work/intent.json rat-bridge row — "rat_bridge.lua
-- (rig-proven 2026-10-24); b-ends 7.4-508/509 translated to 8.6 cids
-- 508/509 (sprite-verified large stone carving panels; middle 4611 water
-- retained)". Canary's down-state (ground 352 + side items 4634/4636)
-- does NOT match our map's established design and is not used.
--
-- MECHANISM (Canary sewer_lever.lua — the fix for the known DECAY WART):
-- ours' toggle matches the middle tile by EXACT id (4611), so after the
-- middle decays (4611 -> 4599 in 60s) the toggle back UP silently skips
-- the middle tile and the bridge stays broken. Canary transforms
-- tile:getGround() UNCONDITIONALLY, so decay cannot break it (4599 ->
-- 5770 works, and 5770 -> 4611 restores fresh water). Canary also
-- relocates creatures/items off the bridge tiles before removing the
-- bridge; ours' toggle strands anything standing on a toggled tile.
-- Both mechanisms are adopted here; the ids they operate on are ours.
--
-- LEVER POLARITY (Canary's reading, prover-verified — see PROOF.md):
-- the item passed to onUse is the PRE-use state: a pulled 2772 lever
-- turns the bridge ON (ground -> 5770, levers -> 2773); a pulled 2773
-- lever turns it OFF (relocate, then ground -> 508/4611/509, levers ->
-- 2772). Current map state is levers 2772 + bridge UP (5770), i.e. the
-- first pull from today's state is a sync pull (bridge already ON);
-- the prover test accounts for this (pull, pull, pull: sync, OFF, ON).
--
-- Provenance: binding + down-state ids from ours (serving/intent.json);
-- unconditional ground transform + relocation + lever sync from Canary
-- actions/rookgaard/sewer_lever.lua; relocate positions (32102, 32205, 8)
-- for items/other creatures and (32103, 32205, 8) for monsters from
-- Canary verbatim.

local leverPositions = { Position(32098, 32204, 8), Position(32104, 32204, 8) }
local bridgePositions = {
	{ position = Position(32099, 32205, 8), downId = 508 },
	{ position = Position(32100, 32205, 8), downId = 4611 },
	{ position = Position(32101, 32205, 8), downId = 509 },
}
local relocatePosition = Position(32102, 32205, 8)
local relocateMonsterPosition = Position(32103, 32205, 8)
local bridgeId = 5770
local leverOff, leverOn = 2772, 2773

local function relocateOffTile(tile)
	local items = {}
	for _, item in ipairs(tile:getItems()) do
		if item:getId() ~= bridgeId and item ~= tile:getGround() then
			items[#items + 1] = item
		end
	end
	for _, item in ipairs(items) do
		item:moveTo(relocatePosition)
	end
	for _, creature in ipairs(tile:getCreatures()) do
		if creature:isMonster() then
			creature:teleportTo(relocateMonsterPosition)
		else
			creature:teleportTo(relocatePosition)
		end
	end
end

local function syncLevers(newId)
	for _, pos in ipairs(leverPositions) do
		local tile = Tile(pos)
		local lever = tile and (tile:getItemById(leverOff) or tile:getItemById(leverOn))
		if lever then
			lever:transform(newId)
		end
	end
end

local sewerLever = Action()
function sewerLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local turnOn = item:getId() == leverOff
	if turnOn then
		for _, bridge in ipairs(bridgePositions) do
			local tile = Tile(bridge.position)
			local ground = tile and tile:getGround()
			if ground then
				ground:transform(bridgeId)
			end
		end
		syncLevers(leverOn)
	else
		for _, bridge in ipairs(bridgePositions) do
			local tile = Tile(bridge.position)
			if tile then
				relocateOffTile(tile)
				local ground = tile:getGround()
				if ground then
					ground:transform(bridge.downId)
				end
			end
		end
		syncLevers(leverOff)
	end
	return true
end
sewerLever:position(leverPositions[1], leverPositions[2])
sewerLever:register()
