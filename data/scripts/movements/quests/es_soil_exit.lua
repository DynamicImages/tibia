-- Elemental Spheres Quest: sphere exits (flag-routed stepin, aid 24545).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/movements_soil_exit.lua
--   (verbatim copy under originals/movements_soil_exit.lua).
-- Adaptation for TFS 1.8: storage translation ONLY (same collision as
-- the entrance file -- Canary raw 10130-10133 are serving Postman keys
-- here). Flags are Storage.Quest.U8_2.ElementalSpheres.SoilKnight 41663,
-- SoilPaladin 41664, SoilDruid 41665, SoilSorcerer 41666 (see the
-- entrance file's window step; both files must use the same keys).
-- PROOF STATUS: prover-proven on the two aid-24545 tiles that exist on
-- our map -- sorcerer (33180, 32197, 13) and paladin (33262, 32202, 13):
-- flag >= 1 routes to the vocation Edron exit and clears the flag to 0;
-- no flag routes to the temple. TILE GAP (window owes stamps): the
-- knight forcefield (33095, 32193, 13) and druid forcefield
-- (33348, 32208, 13) exist but carry NO aid -- stamp aid 24545 on both
-- and the handler covers all four spheres with no script change.
-- Behaviour (Canary-verbatim): the FIRST matching flag in EK/RP/ED/SORC
-- order wins; the flag is cleared to 0 (not -1) on exit.
local setting = {
	{ storage = Storage.Quest.U8_2.ElementalSpheres.SoilKnight, toPosition = Position(33264, 31835, 10) }, --EK
	{ storage = Storage.Quest.U8_2.ElementalSpheres.SoilPaladin, toPosition = Position(33272, 31835, 10) }, --RP
	{ storage = Storage.Quest.U8_2.ElementalSpheres.SoilDruid, toPosition = Position(33268, 31840, 10) }, --ED
	{ storage = Storage.Quest.U8_2.ElementalSpheres.SoilSorcerer, toPosition = Position(33268, 31831, 10) }, -- SORC
}

local soilExit = MoveEvent()

function soilExit.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return
	end

	for i = 1, #setting do
		local config = setting[i]
		if player:getStorageValue(config.storage) >= 1 then
			player:teleportTo(config.toPosition)
			config.toPosition:sendMagicEffect(CONST_ME_TELEPORT)
			player:setStorageValue(config.storage, 0)
			return true
		end
	end

	player:teleportTo(player:getTown():getTemplePosition())
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

soilExit:type("stepin")
soilExit:aid(24545)
soilExit:register()
