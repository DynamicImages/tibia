-- Man in the Cave - Roped up (uid 6708)
-- Stepping on the snow while the Man In The Cave is alive in his cave
-- ropes the player up into the cave.
--
-- Ported 2026-10-23 from angelion-86
-- (data/movements/scripts/man_in_the_cave.lua, registered there on
-- uniqueid 6708 - the same stamp our World.otbm carries on the snow at
-- (32130, 31146, 3)), translated from the 0.x API to this fork's
-- MoveEvent revscript style. Behaviour unchanged. The boss monster
-- itself already exists in this datapack
-- (data/monsters/raids/man_in_the_cave.lua); in angelion he is spawned
-- by their raidSystem globalevent, which this fork does not have.

local bossPosition = Position(32133, 31147, 2)
local ropeDestination = Position(32131, 31148, 2)

local ropeUp = MoveEvent()
function ropeUp.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local spectators = Game.getSpectators(bossPosition, false, false, 8, 8, 8, 8)
	for i = 1, #spectators do
		local spectator = spectators[i]
		if spectator:isMonster() and spectator:getName():lower() == "man in the cave" then
			player:teleportTo(ropeDestination)
			player:say("You have been roped up!", TALKTYPE_MONSTER_SAY)
			break
		end
	end
	return true
end

ropeUp:uid(6708)
ropeUp:register()
