-- In Service of Yalahar Quest - Elemental demon teleport fires
-- Step on the purple fire with an elemental soil on the soil position:
-- the soil is consumed and the player is teleported onward.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/yalahar_demon_teleport.lua), converted to
-- this fork's MoveEvent revscript style. Behaviour unchanged.
-- BINDING: angelion registers the script on uniqueids 4244/4245, but on our
-- World.otbm the two fires are stamped with ACTION ids 4244/4245 (uid 0).
-- Both bindings are registered here and the handler keys off whichever id
-- the tile carries, so the script fires on our map stamps.

local config = {
	[4244] = { destination = Position(32861, 31061, 9), soilPosition = Position(32859, 31056, 9) },
	[4245] = { destination = Position(32888, 31045, 9), soilPosition = Position(32894, 31044, 9) },
}

-- Natural soil, glimmering soil, iced soil, energy soil
local soils = { 940, 941, 944, 945 }

local function onFireStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local key = item:getUniqueId() ~= 0 and item:getUniqueId() or item:getActionId()
	local teleport = config[key]
	if not teleport then
		return true
	end

	local tile = Tile(teleport.soilPosition)
	if not tile then
		return true
	end

	for i = 1, #soils do
		local soil = tile:getItemById(soils[i])
		if soil then
			soil:remove(1)
			teleport.soilPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
			player:teleportTo(teleport.destination)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			break
		end

		if i == #soils then
			player:teleportTo(fromPosition)
			player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
			player:say("You may not enter without a sacrifice of a elemental soil.", TALKTYPE_MONSTER_SAY)
		end
	end
	return true
end

local fireByUid = MoveEvent()
fireByUid.onStepIn = onFireStepIn
fireByUid:type("stepin")
fireByUid:uid(4244, 4245)
fireByUid:register()

local fireByAid = MoveEvent()
fireByAid.onStepIn = onFireStepIn
fireByAid:type("stepin")
fireByAid:aid(4244, 4245)
fireByAid:register()
