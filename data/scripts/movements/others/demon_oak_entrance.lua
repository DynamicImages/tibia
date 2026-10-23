-- Demon Oak Quest - Entrance tile (uid 9000)
-- Guards entry to the demon oak area: level 120+, quest started, one player
-- at a time. Finished players are kicked back out.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/Quests/demon_oak_entrance.lua, registered there on
-- uniqueid 9000), converted to this fork's MoveEvent revscript style.
-- Behaviour unchanged; it keys on the same PlayerStorageKeys.DemonOak
-- storages as our demon_oak.lua action (Progress/Done), so it interlocks
-- with the existing axe-fight and reward scripts.

local demonOakPosition = Position(32716, 32351, 7)
local kickPosition = Position(32716, 32340, 7)
local enterPosition = Position(32716, 32347, 7)

local entrance = MoveEvent()
function entrance.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	-- Already done: kick out
	if player:getStorageValue(PlayerStorageKeys.DemonOak.Done) >= 1 then
		player:teleportTo(kickPosition)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end

	-- Level requirement
	if player:getLevel() < 120 then
		player:say("LEAVE LITTLE FISH, YOU ARE NOT WORTH IT!", TALKTYPE_MONSTER_YELL, false, player, demonOakPosition)
		player:teleportTo(kickPosition)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end

	-- Only one player/team in the area at a time
	if #Game.getSpectators(demonOakPosition, false, true, 9, 9, 6, 6) == 0 then
		if player:getStorageValue(PlayerStorageKeys.DemonOak.Progress) < 1 then
			player:say("You need to talk to Oldrak about the demon oak first!", TALKTYPE_MONSTER_YELL, false, player, kickPosition)
			player:teleportTo(kickPosition)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end

		if player:getItemCount(8293) == 0 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Go talk with Oldrak and get the Hallowed Axe to kill the Demon Oak.")
		end

		player:teleportTo(enterPosition)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:setStorageValue(PlayerStorageKeys.DemonOak.Progress, 1)
		player:say("I AWAITED YOU! COME HERE AND GET YOUR REWARD!", TALKTYPE_MONSTER_YELL, false, player, demonOakPosition)
	else
		player:teleportTo(kickPosition)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

entrance:uid(9000)
entrance:register()
