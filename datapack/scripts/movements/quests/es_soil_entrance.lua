-- Elemental Spheres Quest: sphere entrances (vocation-gated stepin).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/movements_soil_entrance.lua
--   (verbatim copy under originals/movements_soil_entrance.lua).
-- Adaptation for TFS 1.8, ONE storage translation (collision-forced):
-- Canary's raw flags 10130-10133 COLLIDE with serving Postman keys in
-- our data/lib/core/storages.lua (MeasurementsDove 10130,
-- MeasurementsLiane 10131, MeasurementsChrystal 10132,
-- MeasurementsOlrik 10133, used by the legacy Dove/Chrystal/Liane/Olrik
-- NPCs). Reusing them would corrupt Postman progress and vice versa.
-- The flags therefore move to free spares in the quest's own reserved
-- block (41651-41900, before TheBeginningQuest at 41670):
--   knight 41663, paladin 41664, druid 41665, sorcerer 41666.
-- WINDOW STEP (required): add these four keys to
-- Storage.Quest.U8_2.ElementalSpheres in data/lib/core/storages.lua
-- (the adapted files reference them through the Storage table, so the
-- window must add the table entries; the numbers above are the contract).
-- The soil-exit file uses the same four keys -- keep them in sync.
-- PROOF STATUS: CONDITIONAL (map-blocked). No tile with uid 1062-1065
-- exists on our branch map (full-map uid scan 2026-11-02: zero hits),
-- so the stepin can never fire in-game until the window stamps the
-- four entrance tiles (positions unknown from Canary's files -- Canary's
-- main map is not in canary-src; the destinations below are the sphere
-- lobbies, the entrance tiles themselves are academy-side). Delivered
-- bound to Canary's uids; logic reviewed, not in-game proven.
-- Behaviour (Canary-verbatim): matching vocation + level >= 10 teleports
-- to the vocation lobby and sets the flag; anything else bounces the
-- player to fromPosition with "Your vocation cant enter in this
-- teleport." (Canary's spelling, preserved).
local setting = {
	[1062] = { destination = Position(33085, 32096, 13), vocation = VOCATION.BASE_ID.KNIGHT, storage = Storage.Quest.U8_2.ElementalSpheres.SoilKnight },
	[1063] = { destination = Position(33264, 32201, 13), vocation = VOCATION.BASE_ID.PALADIN, storage = Storage.Quest.U8_2.ElementalSpheres.SoilPaladin },
	[1064] = { destination = Position(33330, 32077, 13), vocation = VOCATION.BASE_ID.DRUID, storage = Storage.Quest.U8_2.ElementalSpheres.SoilDruid },
	[1065] = { destination = Position(33183, 32198, 13), vocation = VOCATION.BASE_ID.SORCERER, storage = Storage.Quest.U8_2.ElementalSpheres.SoilSorcerer },
}

local soilEntrance = MoveEvent()

function soilEntrance.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local teleport = setting[item.uid]
	if not teleport or player:getVocation():getBaseId() ~= teleport.vocation or player:getLevel() < 10 then
		player:teleportTo(fromPosition, true)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:say("Your vocation cant enter in this teleport.", TALKTYPE_MONSTER_SAY)
		return true
	end

	player:teleportTo(teleport.destination)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:setStorageValue(teleport.storage, 1)
	return true
end

soilEntrance:type("stepin")

for index, value in pairs(setting) do
	soilEntrance:uid(index)
end

soilEntrance:register()
