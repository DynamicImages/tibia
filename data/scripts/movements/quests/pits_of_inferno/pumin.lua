-- RevScript conversion (mechanical) of data/movements/scripts/Quests/pits_of_inferno/pumin.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local poiPumin = MoveEvent()

-- The Pits of Inferno Quest: the gate to Pumin's domain.
-- Registered on actionid 50087 (StepIn) -- the 7.4 Full Global "pumin"
-- movement.
--
-- Only players who finished the A Dead Bureaucrat chain
-- (pitsOfInfernoPuminBureaucrats >= 9, progressed through the four Dead
-- Bureaucrat NPCs) may enter Pumin's domain at (32767, 32428, 15); everyone
-- else is bounced back to fromPosition.
--
-- Deviation from the 7.4 reference: the source checked a hardcoded storage
-- 55874012; this datapack uses the named key pitsOfInfernoPuminBureaucrats
-- (10281), which the four Dead Bureaucrat NPC scripts now also use (they
-- previously referenced the non-existent Storage.PitsOfInferno.ThronePumin
-- global and could never work).
--
-- MAP NOTE (2026-10-09): our world.otbm is a small custom map
-- (x 722-1285, y 791-1344) -- the POI area does not exist in it. Registered
-- and dormant; no coordinates were invented.

local PUMIN_DOMAIN = Position(32767, 32428, 15)
local REQUIRED_PROGRESS = 9

function poiPumin.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

	if creature:getStorageValue(PlayerStorageKeys.pitsOfInfernoPuminBureaucrats) >= REQUIRED_PROGRESS then
		creature:teleportTo(PUMIN_DOMAIN)
	else
		creature:teleportTo(fromPosition)
		creature:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"To enter Pumin's domain you must gain permission from the bureaucrats.")
	end
	return true
end

poiPumin:type("stepin")
poiPumin:aid(50087)
poiPumin:register()
