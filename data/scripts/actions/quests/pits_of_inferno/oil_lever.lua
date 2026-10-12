-- The Pits of Inferno Quest: the oil lever guarding the nightmare-knight vault.
-- Registered on uniqueid 10203.
--
-- Ground truth (2026-10-11): the real 8.6 gate is a DRAWBRIDGE (5770), not a
-- magic wall. Map tile (32802,32336,11) holds 5770. The earlier script used
-- 1497 (a decaying magic-wall rune field) which was wrong on two counts:
-- 1497 decays, and the gate is a drawbridge.
--
-- Mechanic: pulling the lever (1945) while oil (item 2025, fluid type 11) is
-- present at (32795,32337,11) LOWERS the drawbridge (removes 5770, opening
-- the passage). Pulling it back (1946) RAISES the drawbridge (recreates 5770).
--
-- MAP NOTE: lever uid 10203 is absent from world.otbm; nearest candidate is
-- lever 1945 uid 1021 at (32800,32339,11) — unverified, see Task 7 (map fix).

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
	if item:getId() == 1945 and tileHasDrawbridge() and oilIsPresent() then
		local bridge = Tile(GATE_POS):getItemById(DRAWBRIDGE)
		if bridge then
			bridge:remove()
		end
		item:transform(1946)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge lowers with a creaking sound.")
	elseif item:getId() == 1946 and not tileHasDrawbridge() then
		Game.createItem(DRAWBRIDGE, 1, GATE_POS)
		item:transform(1945)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The drawbridge rises.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The lever is creaking and rusty.")
	end
	return true
end

action:uid(10203)
action:register()
