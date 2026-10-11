-- The Inquisition Quest: entrance to the Demon Forge (Mission 7).
-- Step-in on the magic forcefield (item 1387, uid 9014) at 33192,31691,14 in
-- World.otbm (verified by OTBM scan). Requires: touched at least one Pits of
-- Inferno throne, level 100+, and inquisition questline >= 20.
-- Ported from canary movements_entrance.lua (throne storages mapped to this
-- datapack's PlayerStorageKeys.pitsOfInfernoThrone* keys).

local throneConfig = {
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneInfernatil, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneTafariel, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneVerminor, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneApocalypse, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneBazir, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThroneAshfalor, value = 1 },
	{ storage = PlayerStorageKeys.pitsOfInfernoThronePumin, value = 10 },
}

local function hasTouchedOneThrone(player)
	for i = 1, #throneConfig do
		local config = throneConfig[i]
		if player:getStorageValue(config.storage) == config.value then
			return true
		end
	end
	return false
end

local DESTINATION = Position(33168, 31683, 15)

local entrance = MoveEvent()

function entrance.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	if hasTouchedOneThrone(player) and player:getLevel() >= 100 and player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) >= 20 then
		player:teleportTo(DESTINATION)
		DESTINATION:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end

	player:teleportTo(fromPosition, true)
	position:sendMagicEffect(CONST_ME_TELEPORT)
	fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The demonic presence repels you. (Requires level 100, an Inferno throne touched, and Henricus' final mission.)")
	return true
end

entrance:type("stepin")
entrance:uid(9014)
entrance:register()
