-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/trono.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiTrono = MoveEvent()

-- The Pits of Inferno Quest: the thrones of the Ruthless Seven.
-- Registered on actionids 51933, 51934, 51935, 51936, 51937, 51938, 51944
-- (StepIn) -- the 7.4 Full Global "trono" movement.
--
-- Stepping on a throne tile lets the player absorb the spirit of one of the
-- Ruthless Seven (once each, storages 10274-10280). When all seven spirits
-- have been absorbed, pitsOfInfernoQuest is set to 2 (quest log progress).
--
-- Deviation from the 7.4 reference: the Ashfalor throne (51937) had no
-- "already absorbed" reply in the source; the ported version sends the same
-- style of message as the other thrones for consistency.
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local thrones = {
	[51934] = {storage = PlayerStorageKeys.pitsOfInfernoThroneVerminor,   name = "Verminor"},
	[51938] = {storage = PlayerStorageKeys.pitsOfInfernoThroneInfernatil, name = "Infernatil"},
	[51933] = {storage = PlayerStorageKeys.pitsOfInfernoThroneTafariel,   name = "Tafariel"},
	[51936] = {storage = PlayerStorageKeys.pitsOfInfernoThroneApocalypse, name = "Apocalypse"},
	[51935] = {storage = PlayerStorageKeys.pitsOfInfernoThronePumin,      name = "Pumin"},
	[51944] = {storage = PlayerStorageKeys.pitsOfInfernoThroneBazir,      name = "Bazir"},
	[51937] = {storage = PlayerStorageKeys.pitsOfInfernoThroneAshfalor,   name = "Ashfalor"},
}

local spiritStorages = {
	PlayerStorageKeys.pitsOfInfernoThroneVerminor,
	PlayerStorageKeys.pitsOfInfernoThroneInfernatil,
	PlayerStorageKeys.pitsOfInfernoThroneTafariel,
	PlayerStorageKeys.pitsOfInfernoThroneApocalypse,
	PlayerStorageKeys.pitsOfInfernoThronePumin,
	PlayerStorageKeys.pitsOfInfernoThroneBazir,
	PlayerStorageKeys.pitsOfInfernoThroneAshfalor,
}

function poiTrono.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	local throne = thrones[item:getActionId()]
	if not throne then
		return true
	end

	if creature:getStorageValue(throne.storage) == -1 then
		creature:setStorageValue(throne.storage, 1)
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		creature:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			string.format("You have touched %s's throne and absorbed some of his spirit.", throne.name))

		local allAbsorbed = true
		for _, storage in ipairs(spiritStorages) do
			if creature:getStorageValue(storage) ~= 1 then
				allAbsorbed = false
				break
			end
		end
		if allAbsorbed then
			creature:setStorageValue(PlayerStorageKeys.pitsOfInfernoQuest, 2)
		end
	else
		creature:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			string.format("You have already absorbed some of %s's spirit.", throne.name))
	end
	return true
end

poiTrono:type("stepin")
poiTrono:aid(51933, 51934, 51935, 51936, 51937, 51938, 51944)
poiTrono:register()
