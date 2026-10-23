-- Behemoth Quest gate switch (Edron behemoth area)
-- Registered on uniqueid: 25281 (the dedicated 7.4 "switch/edron-behemoth quest
-- open.lua" switch uid). Flipping the lever opens/closes a 5-tile stone wall
-- blocking the passage into the behemoth area.
--
-- The wall uses item id 1791 ("stone"). Ground truth 2026-10-21 (single-pass
-- OTBM scan): the real 8.6 World.otbm holds 1791 on all 5 gate tiles
-- (33295-33299, 31677, 15), NOT 1304. The 2026-10-11 header claiming 1304 was
-- wrong; the script now matches the map. (An earlier port wrongly used 1293,
-- the pickupable single stone, based on a false claim that 1304 "does not
-- exist in 8.6".)
--
-- Lever ids: this datapack's items.xml defines 1945/1946 as "mill" — the real
-- quest levers are 2772/2773 ("switch"). Fixed 2026-10-21 (P3).

local gatePositions = {
	Position(33295, 31677, 15),
	Position(33296, 31677, 15),
	Position(33297, 31677, 15),
	Position(33298, 31677, 15),
	Position(33299, 31677, 15),
}

local stoneId = 1791 -- "stone": what the real 8.6 map holds on the gate tiles

local function openGate()
	for _, gatePos in ipairs(gatePositions) do
		local tile = Tile(gatePos)
		if tile then
			local stone = tile:getItemById(stoneId)
			if stone then
				stone:remove()
			end
		end
	end
end

local function closeGate()
	for _, gatePos in ipairs(gatePositions) do
		Game.createItem(stoneId, 1, gatePos)
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getUniqueId() ~= 25281 then
		return false
	end

	if item:getId() == 2772 then
		openGate()
		item:transform(2773)
	elseif item:getId() == 2773 then
		closeGate()
		item:transform(2772)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

action:uid(25281)
action:register()
