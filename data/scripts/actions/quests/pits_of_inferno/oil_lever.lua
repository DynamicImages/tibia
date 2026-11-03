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
-- Kept from v2: oil pool 2886 + 622 replacement instead of v1's
-- groundless void (void tiles cannot be walked on).
--
-- FIX 2026-11-03 (prover proof, QUEUE-ITEM-2+7): two defects in the
-- swapped file, both proven on the prover map before this fix:
--   (D1) The bridge state LIVES IN THE GROUND, not in an item.
--     5770 is a ground tile (isGroundTile): Game.createItem(5770) on
--     the gate REPLACES the ground (622 -> 5770) and leaves no item,
--     and createItem(622) replaces it back. So tileHasDrawbridge()
--     must read the ground (tile:getGround():getId() == 5770).
--     The old Tile:getItemById(5770) check was doubly wrong: it scans
--     getThing(0..n) where index 0 IS the ground, so it matched the
--     5770 ground and could never report "absent" -- the 2772
--     oil-pull could never fire (always "rusty"). (An item-only
--     getItems() scan was tried first and REJECTED by proof: lower
--     set the ground but left no item, so the raise could never
--     fire either -- the lever stuck at 2773. Ground check only.)
--     Defensive item removals stay in both branches for the live
--     map's duplicate stamped 5770 child (see companion note).
--   (D2) OIL_FLUID_TYPE was 7, but 7 is FLUID_MANA (const.h:
--     FLUID_MANA = FLUID_PURPLE = 7; FLUID_OIL = FLUID_BROWN + 8 = 11).
--     fluids.lua pours Game.createItem(2886, item.type), so a real oil
--     pour makes a type-11 pool, which the ==7 check rejected. The
--     header's old "engine pours 2886/fluid 7" claim was wrong: that
--     value is what a MANA pool carries (proven: /pooltype reported 7
--     for a mana pour, and the gate still said "rusty" -- via (D1)).
--     The 2025 script's fluid 11 was right all along; v2's 7 was the
--     regression. Restored to 11.
-- With (D1) fixed the guard reads the ground state the companion edit
-- establishes: on a CLOSED (622-ground) gate the oil-pull opens it,
-- on an OPEN (5770-ground) gate the raise closes it.
--
-- COMPANION MAP EDIT (deploy window, NOT this file): the map rests at
-- gate = 5770 (OPEN) with lever 2772 -- an inconsistent pair (open
-- bridge, unpulled lever). The window should still set the initial
-- gate state to CLOSED:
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
local OIL_FLUID_TYPE = 11 -- FLUID_OIL (const.h: FLUID_BROWN + 8); NOT 7 (= MANA)

-- The bridge state is the gate tile's GROUND (5770 deck vs 622 water):
-- createItem(5770/622) replaces ground, it never leaves an item. So
-- the check reads ground, never the item list.
local function tileHasDrawbridge()
	local tile = Tile(GATE_POS)
	local ground = tile and tile:getGround()
	return ground ~= nil and ground:getId() == DRAWBRIDGE
end

-- Defensive: remove a stale deck/water ITEM child if a map stamp left
-- one (the live map carries a duplicate stamped 5770 child); the
-- ground swap above is what actually opens/closes the crossing.
local function removeItemChildren(id)
	local tile = Tile(GATE_POS)
	if not tile then
		return
	end
	for _, it in ipairs(tile:getItems()) do
		if it:getId() == id then
			it:remove()
		end
	end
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
		removeItemChildren(VAULT_FLOOR)
		Game.createItem(DRAWBRIDGE, 1, GATE_POS)
		item:transform(2773)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge lowers with a creaking sound.")
	elseif item:getId() == 2773 and tileHasDrawbridge() then
		removeItemChildren(DRAWBRIDGE)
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
