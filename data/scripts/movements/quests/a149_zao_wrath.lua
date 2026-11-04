-- A149 B3 — Wrath of the Emperor stepins (Zao)
-- Aids: 8016, 8017, 8018, 8019, 8020, 8023, 8028, 12382, 12383, 32362
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/wrath_of_the_emperor.lua
--   (mechanism paraphrased; orts2 Player(cid)/item.actionid idioms modernized to
--   creature:getPlayer() / getActionId()).
-- Fork storage keys (verified in mateuzkl-86 data/lib/core/storages.lua),
-- KEY-RECONCILIATION 2026-11-03: the serving Wrath NPCs (Zalamon,
-- Chartan, Zizzle, Zlak, Sleeping Dragon, Awareness, Izsh, Gate Guardian,
-- Ghost of a Priest) all read/write Storage.Quest.U8_6.WrathOfTheEmperor
-- (Questline 43000, Mission10 43010, GuardcaughtYou 43014). The flat
-- 600409/600405 family this file used matched NEITHER the serving NPCs
-- NOR the PSK action family (600507/600504). Repointed to U8_6, U8_6-only.
-- CrateStatus has no U8_6 counterpart and no reader anywhere in the
-- serving tree (only this file and legacy Lizard Tunnel Guard wrote it),
-- so its write is retired, not repointed.
--   GlobalStorageKeys.WrathOfTheEmperor.Light01/02/03 = 600588/600589/600590
--   (read via Game.getStorageValue, fork precedent exists in serving movements).
--   (Global lights are shared correctly with mission01_lights.lua and are
--   untouched by this repoint; no serving NPC reads the Light keys.)
-- Fork itemid notes:
--   * 8016 spy-row check uses item 12213 (orts2 "observation slit"). 12213 is
--     ABSENT from the fork items.xml, so the row check can never match as
--     written and 8016 never catches. The check is kept faithful rather than
--     inventing a substitute id (Batch 1 skull precedent). Mapper item:
--     place observation slits on the spy rows or mint a fork equivalent.
--   * 8023 is an explicit no-op in orts2 (commented-out code). Ported as an
--     explicit no-op registration; do NOT invent a catch rule for it.
--   * 8028 realm destination (33028, 31086, 13) reads as an empty tile node
--     on the 2026-10-26 live map; 12382/12383 destinations likewise. The
--     teleports are ported faithfully; landing is a mapper/prover item.
-- One MoveEvent per aid (single aid(A, B) registration proved to fire for
-- the first aid only on this fork).

local CATCH_POSITION = Position(33361, 31206, 8)
local CATCH_MESSAGE = "The guards have spotted you. You were forcibly dragged into a small cell. It looks like you need to build another disguise."

local function catchPlayer(player)
	player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.GuardcaughtYou, 1)
	player:teleportTo(CATCH_POSITION)
	player:say(CATCH_MESSAGE, TALKTYPE_MONSTER_SAY)
end

-- 8016: catch only when the spy row holds an observation slit (item 12213)
-- at x = 33080 when the player is north of y 31094, else x = 33385, same y, z 8.
local wrathCatch8016 = MoveEvent()
function wrathCatch8016.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local playerPosition = player:getPosition()
	local spyX = playerPosition.y < 31094 and 33080 or 33385
	local spyTile = Tile(Position(spyX, playerPosition.y, 8))
	if spyTile and spyTile:getItemById(12213) then
		catchPlayer(player)
	end
	return true
end
wrathCatch8016:aid(8016)
wrathCatch8016:register()

-- 8017: always catch.
local wrathCatch8017 = MoveEvent()
function wrathCatch8017.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	catchPlayer(player)
	return true
end
wrathCatch8017:aid(8017)
wrathCatch8017:register()

-- 8018: catch unless the first light is lit (global Light01 == 1).
local wrathCatch8018 = MoveEvent()
function wrathCatch8018.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if Game.getStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light01) ~= 1 then
		catchPlayer(player)
	end
	return true
end
wrathCatch8018:aid(8018)
wrathCatch8018:register()

-- 8019: catch unless the second light is lit (global Light02 == 1).
local wrathCatch8019 = MoveEvent()
function wrathCatch8019.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if Game.getStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light02) ~= 1 then
		catchPlayer(player)
	end
	return true
end
wrathCatch8019:aid(8019)
wrathCatch8019:register()

-- 8020: catch unless the third light is lit (global Light03 == 1).
local wrathCatch8020 = MoveEvent()
function wrathCatch8020.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if Game.getStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light03) ~= 1 then
		catchPlayer(player)
	end
	return true
end
wrathCatch8020:aid(8020)
wrathCatch8020:register()

-- 8023: explicit no-op (orts2 leaves this stepin empty). Registered so the
-- aid is accounted for and no generic handler claims it.
local wrathCatch8023 = MoveEvent()
function wrathCatch8023.onStepIn(creature, item, position, fromPosition)
	return true
end
wrathCatch8023:aid(8023)
wrathCatch8023:register()

-- 8028: realm gate. Without Mission10 >= 2 and blessing 1, bounce to
-- fromPosition; otherwise teleport into the realm.
local wrathRealm8028 = MoveEvent()
function wrathRealm8028.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Mission10) < 2 or not player:hasBlessing(1) then
		player:teleportTo(fromPosition)
		return true
	end
	player:teleportTo(Position(33028, 31086, 13))
	return true
end
wrathRealm8028:aid(8028)
wrathRealm8028:register()

-- 12382 / 12383: portals. Questline >= 23 takes the first destination,
-- otherwise the second plus "This portal is not activated" (no period, as
-- in orts2). Effects at origin and destination.
local function wrathPortal(player, fromPosition, firstDestination, secondDestination)
	local destination
	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) >= 23 then
		destination = firstDestination
	else
		destination = secondDestination
		player:say("This portal is not activated", TALKTYPE_MONSTER_SAY)
	end
	fromPosition:sendMagicEffect(CONST_ME_TELEPORT)
	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
end

local wrathPortal12382 = MoveEvent()
function wrathPortal12382.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	wrathPortal(player, fromPosition, Position(33078, 31219, 8), Position(33216, 31069, 9))
	return true
end
wrathPortal12382:aid(12382)
wrathPortal12382:register()

local wrathPortal12383 = MoveEvent()
function wrathPortal12383.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	wrathPortal(player, fromPosition, Position(33216, 31069, 9), Position(33078, 31219, 8))
	return true
end
wrathPortal12383:aid(12383)
wrathPortal12383:register()

-- 32362: always catch (same rule as 8017).
local wrathCatch32362 = MoveEvent()
function wrathCatch32362.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	catchPlayer(player)
	return true
end
wrathCatch32362:aid(32362)
wrathCatch32362:register()
