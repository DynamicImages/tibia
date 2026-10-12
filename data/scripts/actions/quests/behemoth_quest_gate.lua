-- Behemoth Quest gate switch (Edron behemoth area)
-- Registered on uniqueid: 25281 (the dedicated 7.4 "switch/edron-behemoth quest
-- open.lua" switch uid). Flipping the lever opens/closes a 5-tile stone wall
-- blocking the passage into the behemoth area.
--
-- The wall uses item id 1304 (stone wall variant, not pickupable).
-- Verified: items.xml defines 1304 as stone; the real 8.6 World.otbm has 1304
-- on all 5 gate tiles (33295-33299, 31677, 15); the original 7.4 script also
-- used 1304. (An earlier port wrongly used 1293, the pickupable single stone,
-- based on a false claim that 1304 "does not exist in 8.6". Fixed 2026-10-11
-- per ground_truth.json dispute #1.)

local gatePositions = {
	Position(33295, 31677, 15),
	Position(33296, 31677, 15),
	Position(33297, 31677, 15),
	Position(33298, 31677, 15),
	Position(33299, 31677, 15),
}

local stoneId = 1304 -- stone wall variant (not pickupable)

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
	if item.uid ~= 25281 then
		return false
	end

	if item.itemid == 1945 then
		openGate()
		item:transform(1946)
	elseif item.itemid == 1946 then
		closeGate()
		item:transform(1945)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

action:uid(25281)
action:register()
