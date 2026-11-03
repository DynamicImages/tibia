-- The Pits of Inferno Quest: the oil lever guarding the nightmare-knight vault.
-- Registered on uniqueid 10203.
--
-- SWAPPED version (2026-11-03, verdict OIL-PASSAGE-VERDICT-2026-11-03.md,
-- verdict (b) SWAP). v2 (oil_lever_fixed_v2.lua) was mechanically proven but
-- INVERTED relative to real Tibia: under v2, pouring oil CLOSED the
-- crossing (5770 walkable deck -> 622 unwalkable water) and the oil-free
-- pull reopened it. Real Tibia POI is the opposite: oil OPENS the bridge
-- ("You need oil to lubricate the Lever to open a bridge",
-- "Oil and pull the lever, and walk across the bridge").
--
-- This file keeps v2's proven fixes EXACTLY and swaps only the two
-- branches' guards + ground operations. Messages stay on their lever ids,
-- and under the swap "lowers" is literally true (deck lowers into place):
--   2772-pull, oil-gated: require bridge ABSENT + oil present -> create
--     5770 (deck into place = OPEN = crossable), lever -> 2773, "lowers".
--   2773-pull, oil-independent: require bridge present -> remove 5770,
--     create 622 (deck away = CLOSED = water gap), lever -> 2772, "rises".
--   else -> "rusty" (unchanged, incl. the no-oil pull).
--
-- Kept from v2: oil pool 2886 + fluid type 7 (branch 2025/11 was wrong;
-- the engine pours 2886/fluid 7), and 622 replacement instead of v1's
-- groundless void (void tiles cannot be walked on).
--
-- COMPANION MAP EDIT (deploy window, NOT this file): the map rests at
-- gate = 5770 (OPEN) with lever 2772, so the swapped 2772 oil-pull
-- (bridge-absent guard) would answer "rusty" forever on the current map.
-- The window must ALSO set the initial gate state to CLOSED:
--   tile (32802,32336,11): ground 5770 -> 622, AND remove the duplicate
--   stamped 5770 child, so the tile is clean water. Lever stays 2772 at
--   (32800,32339,11). Oil tile (32795,32337,11) stays empty (oil is
--   player-poured at runtime).
-- MAP NOTE: lever uid 10203 stamped 2026-10-21 onto the switch (2772) at
-- (32800,32339,11) (previously uid 1021, unreferenced elsewhere).

local GATE_POS = Position(32802, 32336, 11)
local OIL_POS = Position(32795, 32337, 11)
local DRAWBRIDGE = 5770
local VAULT_FLOOR = 622
local OIL_POOL = 2886
local OIL_FLUID_TYPE = 7

local function tileHasDrawbridge()
	local tile = Tile(GATE_POS)
	return tile and tile:getItemById(DRAWBRIDGE) ~= nil
end

local function oilIsPresent()
	local tile = Tile(OIL_POS)
	if not tile then
		return false
	end
	local oil = tile:getItemById(OIL_POOL)
	return oil ~= nil and oil:getFluidType() == OIL_FLUID_TYPE
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == 2772 and not tileHasDrawbridge() and oilIsPresent() then
		Game.createItem(DRAWBRIDGE, 1, GATE_POS)
		item:transform(2773)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge lowers with a creaking sound.")
	elseif item:getId() == 2773 and tileHasDrawbridge() then
		local tile = Tile(GATE_POS)
		local bridge = tile and tile:getItemById(DRAWBRIDGE)
		if bridge then
			bridge:remove()
		end
		Game.createItem(VAULT_FLOOR, 1, GATE_POS)
		item:transform(2772)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge rises.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The lever is creaking and rusty.")
	end
	return true
end

action:uid(10203)
action:register()
