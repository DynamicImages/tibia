-- In Service of Yalahar Quest (8.4) - Azerus death
-- Ported from angelion-86 (data/creaturescripts/scripts/quests/yalahar/azerus_kill.lua),
-- adapted to this fork's CreatureEvent revscript style. Bound via monster.events on
-- both Azerus types (data/monsters/quests/in_service_of_yalahar/azerus.lua and
-- azerus2.lua); neither monster file previously declared events.
--
-- Both Azerus forms share the display name "Azerus" (azerus2.lua sets the same
-- monster.name), so the exit fires only on the FINAL death: when no other
-- Azerus-named monster remains in the arena. This keeps the two-phase fight
-- (Azerus2 summoned at +18s, refreshed Azerus at +3min, per
-- data/scripts/actions/quests/large/yalahar/last_fight.lua) from ending early,
-- and a timed-out fight (monsters removed, not killed) spawns no exit.
-- Overlap with last_fight.lua's timed 5-minute arena clear is benign: both
-- remove arena monsters, and the clear only runs while the fight flag is set.

local arenaCenter = Position(32783, 31166, 10)
local exitDestination = Position(32780, 31168, 14)

local function removeTeleport(position)
	local teleportItem = Tile(position):getItemById(1949)
	if teleportItem then
		teleportItem:remove()
		position:sendMagicEffect(CONST_ME_POFF)
	end
end

local azerusDeath = CreatureEvent("AzerusKill")

function azerusDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	-- Final-death gate: another Azerus form still fighting means this is not the end.
	local spectators = Game.getSpectators(arenaCenter, false, false, 10, 10, 10, 10)
	for i = 1, #spectators do
		local spectator = spectators[i]
		if spectator:isMonster() and spectator:getName():lower() == "azerus" and spectator:getId() ~= creature:getId() then
			return true
		end
	end

	local position = creature:getPosition()
	position:sendMagicEffect(CONST_ME_TELEPORT)
	local item = Game.createItem(1949, 1, position)
	if item:isTeleport() then
		item:setDestination(exitDestination)
	end
	creature:say("Azerus ran into teleporter! It will disappear in 2 minutes. Enter it!", TALKTYPE_MONSTER_SAY)
	addEvent(removeTeleport, 2 * 60 * 1000, position)

	-- Clean arena of monsters
	for i = 1, #spectators do
		local spectator = spectators[i]
		if spectator:isMonster() then
			spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
			spectator:remove()
		end
	end
	return true
end

azerusDeath:register()
