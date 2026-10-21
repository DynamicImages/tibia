-- The Pits of Inferno Quest: the oil lever guarding the nightmare-knight vault.
-- Registered on uniqueid 10203.
--
-- Ground truth (2026-10-21): the real 8.6 gate is a DRAWBRIDGE (5770), not a
-- magic wall. Map tile (32802,32336,11) was EMPTY (no 5770) and the oil tile
-- (32795,32337,11) was empty too — the drawbridge is stamped by the P3 pass
-- alongside the lever uid. Oil itself is player-poured at runtime.
--
-- Mechanic: pulling the lever (2772) while oil (item 2025, fluid type 11) is
-- present at (32795,32337,11) LOWERS the drawbridge (removes 5770, opening
-- the passage). Pulling it back (2773) RAISES the drawbridge (recreates 5770).
--
-- MAP NOTE: lever uid 10203 stamped 2026-10-21 onto the switch (2772) at
-- (32800,32339,11) (previously uid 1021, unreferenced elsewhere).

local GATE_POS = Position(32802, 32336, 11)
local OIL_POS = Position(32795, 32337, 11)
local DRAWBRIDGE = 5770
local OIL_POOL = 2025
local OIL_FLUID_TYPE = 11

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
	if item:getId() == 2772 and tileHasDrawbridge() and oilIsPresent() then
		local bridge = Tile(GATE_POS):getItemById(DRAWBRIDGE)
		if bridge then
			bridge:remove()
		end
		item:transform(2773)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge lowers with a creaking sound.")
	elseif item:getId() == 2773 and not tileHasDrawbridge() then
		Game.createItem(DRAWBRIDGE, 1, GATE_POS)
		item:transform(2772)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge rises.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The lever is creaking and rusty.")
	end
	return true
end

action:uid(10203)
action:register()
