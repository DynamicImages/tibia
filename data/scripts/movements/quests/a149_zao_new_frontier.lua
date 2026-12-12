-- DORMANT 2026-12-12 held-legs: duplicate-handler double-advance. Position
-- handlers (new_frontier_prison_trap/minotaur_boss) + zao_way_out_jail_exit
-- match serving crystal NPC numbering (canary family); this a149 aid set is
-- angelion/orts numbering offset by 1 and double-fires after position
-- handlers (trap 21->22 then aid8007 22->23; minotaur bounce + timer win).
-- Registrations disabled, file kept for reference.
do return end
-- A149 B3 — New Frontier stepins (Zao / Farmine)
-- Aids: 8000, 8007, 12135, 12138
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/the_new_frontier.lua
--   (mechanism paraphrased; orts2 Player(cid) idiom modernized).
-- Fork storage keys (verified in mateuzkl-86 data/lib/core/storages.lua,
-- the Quest.U8_54 family the serving Curos NPC uses):
--   Storage.Quest.U8_54.TheNewFrontier.Questline = 42701,
--   Mission01 = 42703, Mission03 = 42708, Mission05[1] = 42710,
--   Mission07[1] = 42718, Mission08 = 42720
-- POSITION GATING (8000): aid 8000 is shared by 32 map tiles (exhibition
-- exhibits, elvenbane chests, display items). ONLY the two way-out tiles
-- are bound here: dirt 353 at (33082, 31532, 7) and dark rock 7081 at
-- (33082, 31533, 7), each also holding item 1953. Every other aid-8000
-- tile must NOT fire this handler.
-- Destination notes (2026-10-26 live map): 8007 destination
-- (33170, 31253, 11) holds item 5484; 12135 arena (33154, 31415, 7) holds
-- item 9711; 12135 success (33145, 31419, 7) and 12138 destination
-- (33145, 31247, 6) read as empty tile nodes — teleports ported
-- faithfully, landing is a mapper/prover item.
-- One MoveEvent per aid.

local newFrontier = Storage.Quest.U8_54.TheNewFrontier

-- 8000: way out through the mountains. Position-gated (see header).
-- NOTE: coordinates are compared as scalars, never as Position table keys
-- (Lua table lookup on userdata is by identity, not by value equality).
local function isWayOutTile(position)
	return position.z == 7 and position.x == 33082 and (position.y == 31532 or position.y == 31533)
end
local wayOut8000 = MoveEvent()
function wayOut8000.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if not isWayOutTile(position) then
		return true
	end
	if player:getStorageValue(newFrontier.Questline) == 1 then
		player:setStorageValue(newFrontier.Mission01, 2)
		player:setStorageValue(newFrontier.Questline, 2)
		player:say("You have found the passage through the mountains and can report about your success.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
wayOut8000:aid(8000)
wayOut8000:register()

-- 8007: trap. At Questline 22 it advances Mission07 and Questline, then
-- ALWAYS teleports the player down with a POFF and the line.
local trap8007 = MoveEvent()
function trap8007.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(newFrontier.Questline) == 22 then
		player:setStorageValue(newFrontier.Mission07[1], 2)
		player:setStorageValue(newFrontier.Questline, 23)
	end
	player:teleportTo(Position(33170, 31253, 11))
	Position(33170, 31253, 11):sendMagicEffect(CONST_ME_POFF)
	player:say("So far for the negotiating peace. Now you have other problems to handle.", TALKTYPE_MONSTER_SAY)
	return true
end
trap8007:aid(8007)
trap8007:register()

-- 12135: minotaur boss test gate. Without Questline 18, bounce with
-- "You don't have access to this area." Otherwise start the 2-minute
-- completion timer, advance Questline to 19, and teleport into the arena.
local function completeMinotaurTest(playerId)
	local player = Player(playerId)
	if player and player:getStorageValue(newFrontier.Questline) == 19 then
		player:teleportTo(Position(33145, 31419, 7))
		player:say("You have passed the test. Report to Curos.", TALKTYPE_MONSTER_SAY)
	end
end

local minotaurBoss12135 = MoveEvent()
function minotaurBoss12135.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(newFrontier.Questline) ~= 18 then
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You don't have access to this area.")
		return true
	end
	addEvent(completeMinotaurTest, 2 * 60 * 1000, player:getId())
	player:setStorageValue(newFrontier.Questline, 19)
	player:teleportTo(Position(33154, 31415, 7))
	Position(33154, 31415, 7):sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
minotaurBoss12135:aid(12135)
minotaurBoss12135:register()

-- 12138: jail exit. Mission08 >= 1 teleports out with TELEPORT effects
-- at both ends; otherwise bounce with "You don't have access to this area."
local jailExit12138 = MoveEvent()
function jailExit12138.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(newFrontier.Mission08) >= 1 then
		fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
		player:teleportTo(Position(33145, 31247, 6))
		Position(33145, 31247, 6):sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You don't have access to this area.")
	end
	return true
end
jailExit12138:aid(12138)
jailExit12138:register()
