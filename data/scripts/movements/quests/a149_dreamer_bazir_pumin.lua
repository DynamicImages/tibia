-- Dreamer's Challenge / Pits of Inferno: bazir + pumin step-ins.
--
-- Written 2026-10-28 (P0 partials) for the two Dreamer's Challenge
-- rows the Batch 2/3 files deliberately skipped. Mechanism ported
-- from orts2 data/scripts/quests/missions/pits_of_Inferno.lua
-- (bazirTiles, puminTeleport); code never copied.
--
-- bazir (aids 50082, 50083): pure step-in teleports, no gate, to
-- (32745, 32394, 14). The earlier skip rationale (zimbadev-space
-- destinations) is superseded: orts2's destinations are real-map
-- coordinates, as the A149 triage Batch 4 note already records for
-- the sibling aids 16772-16774. Our tiles: 50082 = red carpet 2576
-- at (32745, 32383, 15); 50083 = red carpet 2576 at
-- (32745, 32392, 15) (branch-map scan 2026-10-28). Sibling aids
-- 16772-16774 are NOT bound here: they belong to the Batch 4 POI
-- lane, and binding them here would collide with that file.
--
-- pumin (aid 50087): gated step-in to (32786, 32308, 15).
-- orts2 gate: PlayerStorageKeys.PitsOfInferno.Pumin > 8, refusal
-- text "To enter Pumin's domain you must gain permission from the
-- bureaucrats." The fork gate key is resolved, not guessed:
--   * orts2's Pumin (50096) is advanced 1 -> 9 by the four Dead
--     Bureaucrat NPCs (orts2 data/npc/scripts/A Dead Bureaucrat*.lua).
--   * This fork's crystal bureaucrat files
--     (data/npc/crystalserver/quests/a_dead_bureaucrat{1..4}.lua)
--     advance Storage.Quest.U7_9.ThePitsOfInferno.ThronePumin
--     (41026) through the identical 1 -> 9 chain (incl. bribe -> 9).
--   * The fork's legacy bureaucrat scripts advance
--     PlayerStorageKeys.pitsOfInfernoPuminBureaucrats (600571)
--     through the same chain, but they are shadowed: npcSystem =
--     "crystal" (config.lua:256) and a crystal twin exists for every
--     bureaucrat, so the crystal files serve (W6-A shadowing rule).
--   * The fork's ThePitsOfInferno.Pumin (41019) has ZERO writers
--     anywhere in data/ and is a dead key; it must NOT gate this.
-- Gate used here: ThronePumin > 8 (== 9, the completed chain).
-- If the NPC lane later proves legacy serves, the swap is one line:
-- ThronePumin -> pitsOfInfernoPuminBureaucrats, same threshold.
--
-- Fork conventions honoured:
--   * One MoveEvent per aid (Batch 1 lesson).
--   * `function X.onStepIn` definitions.
--   * getUniqueId()/getActionId() only, never item.itemid/item.uid.
--   * Destination ground-check with bounce to fromPosition
--     (dreamers_movements.lua precedent: several orts2 destinations
--     parse with empty children under the map reader, so a failed
--     ground check bounces instead of stranding the player).
--   * No foreign storage keys (only the fork-native 41026).

local TELEPORT = 1949

local function groundOk(pos)
	local tile = Tile(pos)
	return tile ~= nil and tile:getGround() ~= nil
end

local function bounce(player, fromPosition)
	player:teleportTo(fromPosition)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
end

-- ---------------------------------------------------------------------------
-- bazir: aids 50082 / 50083 -> (32745, 32394, 14), no gate.
-- ---------------------------------------------------------------------------
local BAZIR_DEST = Position(32745, 32394, 14)

local function bazirStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not groundOk(BAZIR_DEST) then
		bounce(player, fromPosition)
		return true
	end
	player:teleportTo(BAZIR_DEST)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

local bazir50082 = MoveEvent()
function bazir50082.onStepIn(creature, item, position, fromPosition)
	return bazirStepIn(creature, item, position, fromPosition)
end
bazir50082:type("stepin")
bazir50082:aid(50082)
bazir50082:register()

local bazir50083 = MoveEvent()
function bazir50083.onStepIn(creature, item, position, fromPosition)
	return bazirStepIn(creature, item, position, fromPosition)
end
bazir50083:type("stepin")
bazir50083:aid(50083)
bazir50083:register()

-- ---------------------------------------------------------------------------
-- pumin: aid 50087 -> (32786, 32308, 15) if ThronePumin > 8,
-- else bounce + refusal text. Our tile: teleport 1949 at
-- (32732, 32264, 15) (branch-map scan 2026-10-28).
-- ---------------------------------------------------------------------------
local PUMIN_DEST = Position(32786, 32308, 15)
local PUMIN_KEY = Storage.Quest.U7_9.ThePitsOfInferno.ThronePumin

local puminTeleport = MoveEvent()
function puminTeleport.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(PUMIN_KEY) > 8 then
		if not groundOk(PUMIN_DEST) then
			bounce(player, fromPosition)
			return true
		end
		player:teleportTo(PUMIN_DEST)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "To enter Pumin's domain you must gain permission from the bureaucrats.")
	end
	return true
end
puminTeleport:type("stepin")
puminTeleport:aid(50087)
puminTeleport:register()
