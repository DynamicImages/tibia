-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/pisofinal.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiPisoFinal = MoveEvent()

-- The Pits of Inferno Quest: the final throne gates.
-- Registered on actionids 51947-51953 (StepIn) -- the 7.4 Full Global
-- "pisofinal" movement.
--
-- Each tile requires the matching throne spirit (storages 10274-10280) to
-- have been absorbed; otherwise the player is bounced back to fromPosition.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local finalGates = {
	[51947] = {storage = PlayerStorageKeys.pitsOfInfernoThroneVerminor,   name = "Verminor"},
	[51948] = {storage = PlayerStorageKeys.pitsOfInfernoThroneInfernatil, name = "Infernatil"},
	[51949] = {storage = PlayerStorageKeys.pitsOfInfernoThroneTafariel,   name = "Tafariel"},
	[51950] = {storage = PlayerStorageKeys.pitsOfInfernoThroneApocalypse, name = "Apocalypse"},
	[51951] = {storage = PlayerStorageKeys.pitsOfInfernoThronePumin,      name = "Pumin"},
	[51952] = {storage = PlayerStorageKeys.pitsOfInfernoThroneBazir,      name = "Bazir"},
	[51953] = {storage = PlayerStorageKeys.pitsOfInfernoThroneAshfalor,   name = "Ashfalor"},
}

function poiPisoFinal.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	local gate = finalGates[item:getActionId()]
	if not gate then
		return true
	end

	if creature:getStorageValue(gate.storage) == 1 then
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	else
		creature:teleportTo(fromPosition, true)
		creature:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			string.format("You have not absorbed some of %s's spirit.", gate.name))
	end
	return true
end

poiPisoFinal:type("stepin")
poiPisoFinal:aid(51947, 51948, 51949, 51950, 51951, 51952, 51953)
poiPisoFinal:register()
