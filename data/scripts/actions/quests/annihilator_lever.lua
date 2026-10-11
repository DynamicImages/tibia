-- RevScript conversion (mechanical) of data/actions/scripts/quests/annihilator.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local annihilatorLever = Action()

-- Annihilator quest lever (Edron demon room, 4 players, level 100+)
-- Registered on uniqueids: 2208 (lever in the real 8.6 map) and
-- 5000 (classic OT scripts convention).
--
-- The lever rests at itemid 1945 (unpulled / quest ready), matching the
-- state found in the real map. Pulling it (1945 -> 1946) starts the quest.
-- Using it again while pulled (1946) resets the lever (1946 -> 1945) once
-- the demon room is empty, clearing any leftover demons.

local requiredLevel = 100

-- Tiles the 4 players must stand on (in front of the lever)
local playerPositions = {
	Position(33222, 31671, 13),
	Position(33223, 31671, 13),
	Position(33224, 31671, 13),
	Position(33225, 31671, 13),
}

-- Where each player is teleported inside the demon room
local teleportPositions = {
	Position(33222, 31659, 13),
	Position(33221, 31659, 13),
	Position(33220, 31659, 13),
	Position(33219, 31659, 13),
}

-- Demon spawn points inside the room
local demonPositions = {
	Position(33219, 31657, 13),
	Position(33221, 31657, 13),
	Position(33220, 31661, 13),
	Position(33222, 31661, 13),
	Position(33223, 31659, 13),
	Position(33224, 31659, 13),
}

-- Demon room bounds (used for the occupied check and cleanup)
local room = {
	fromPosition = Position(33219, 31657, 13),
	toPosition = Position(33224, 31661, 13),
}

local function isRoomOccupied()
	for x = room.fromPosition.x, room.toPosition.x do
		for y = room.fromPosition.y, room.toPosition.y do
			local tile = Tile(Position(x, y, room.fromPosition.z))
			if tile then
				local creature = tile:getTopCreature()
				if creature and creature:isPlayer() then
					return true
				end
			end
		end
	end
	return false
end

local function clearRoom()
	for x = room.fromPosition.x, room.toPosition.x do
		for y = room.fromPosition.y, room.toPosition.y do
			local tile = Tile(Position(x, y, room.fromPosition.z))
			if tile then
				for _, creature in ipairs(tile:getCreatures()) do
					if not creature:isPlayer() then
						creature:remove()
					end
				end
			end
		end
	end
end

function annihilatorLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	if itemId == 1945 then
		-- Quest ready: verify the team
		local participants = {}
		for i, position in ipairs(playerPositions) do
			local tile = Tile(position)
			local creature = tile and tile:getTopCreature()
			if not creature or not creature:isPlayer() then
				player:sendCancelMessage("You need 4 players in your team.")
				return true
			end
			participants[i] = creature
		end

		for _, targetPlayer in ipairs(participants) do
			if targetPlayer:getLevel() < requiredLevel then
				player:sendCancelMessage("All players must be at least level " .. requiredLevel .. " to enter.")
				return true
			end
			if targetPlayer:getStorageValue(PlayerStorageKeys.annihilatorReward) ~= -1 then
				player:sendCancelMessage(targetPlayer:getName() .. " has already completed this quest.")
				return true
			end
		end

		-- Spawn the demons
		for _, demonPosition in ipairs(demonPositions) do
			local demon = Game.createMonster("Demon", demonPosition)
			if demon then
				demonPosition:sendMagicEffect(CONST_ME_TELEPORT)
			end
		end

		-- Teleport the team into the room
		for i, targetPlayer in ipairs(participants) do
			playerPositions[i]:sendMagicEffect(CONST_ME_POFF)
			targetPlayer:teleportTo(teleportPositions[i])
			teleportPositions[i]:sendMagicEffect(CONST_ME_ENERGYAREA)
		end

		item:transform(1946)
		return true
	end

	if itemId == 1946 then
		-- Lever pulled: reset only when the room is empty
		if isRoomOccupied() then
			player:sendCancelMessage("There is already a team inside the quest room.")
			return true
		end
		clearRoom()
		item:transform(1945)
		return true
	end

	return true
end

annihilatorLever:uid(2208, 5000)
annihilatorLever:register()
