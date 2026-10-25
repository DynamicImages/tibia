-- In Service of Yalahar Quest - Last fight teleports (uids 7809 / 7810)
-- 7809: enter the final arena (questline 51, no fight running).
-- 7810: leave the arena again while no fight is running.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/yalahar_last_fight_teleport.lua, registered
-- there on uniqueids 7809/7810), converted to this fork's MoveEvent
-- revscript style. Behaviour unchanged.
-- BINDING: angelion keys the portals by uniqueid, but on our World.otbm
-- both forcefields are stamped with ACTION ids 7809/7810 (uid 0) -
-- verified against the live map. Both bindings are registered here and
-- the handler keys off whichever id the tile carries.
-- Interlocks with our last_fight.lua arena action, which owns the
-- GlobalStorageKeys.InServiceOfYalahar.LastFight flag.

local teleports = {
	[7809] = {
		destination = Position(32783, 31174, 10),
	},
	[7810] = {
		destination = Position(32784, 31178, 9),
	},
}

local function onPortalStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local key = item:getUniqueId() ~= 0 and item:getUniqueId() or item:getActionId()
	local teleport = teleports[key]
	if not teleport then
		return true
	end

	local fightRunning = Game.getStorageValue(GlobalStorageKeys.InServiceOfYalahar.LastFight) == 1

	-- Entrance: only when the quest is at the last fight and none is running
	if key == 7809 then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) == 51 and not fightRunning then
			player:teleportTo(teleport.destination)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			player:say(
				"The apparatus in the center of the room looks like it is connected with all the machinery and the portals in this room. Maybe you can use it.",
				TALKTYPE_MONSTER_SAY
			)
		else
			player:teleportTo(fromPosition)
		end
	-- Exit: only while no fight is running
	else
		if not fightRunning then
			player:teleportTo(teleport.destination)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		else
			player:teleportTo(fromPosition)
		end
	end
	return true
end

local portalByUid = MoveEvent()
portalByUid.onStepIn = onPortalStepIn
portalByUid:type("stepin")
portalByUid:uid(7809, 7810)
portalByUid:register()

local portalByAid = MoveEvent()
portalByAid.onStepIn = onPortalStepIn
portalByAid:type("stepin")
portalByAid:aid(7809, 7810)
portalByAid:register()
