-- A149 B5 — Svargrond Arena stepins (enter + pit)
-- Aids: 25100 (enter), 25300 (coward exit); 25200 teleports are created
-- DYNAMICALLY by the kill event (b5_svargrond_arena_kill.lua) and handled
-- by a second MoveEvent in this file — 25200 is absent from the map
-- precisely because it only exists while a pit is cleared.
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/barbarian_arena.lua
--   + data/lib/quests/svargrond_arena.lua (mechanism paraphrased).
-- Fork storage keys (verified in mateuzkl-86 data/lib/core/storages.lua):
--   Storage.SvargrondArena.Arena = 600294, Pit = 600295
--   (the FLAT family the serving legacy Halvar NPC reads/writes),
--   Storage.Quest.U8_0.BarbarianArena.QuestLogGreenhorn/Scrapper/Warlord
--   = 41153/41154/41155 (completion record).
-- Fork notes / deviations (all flagged for the coordinator):
--   * orts2 `resetPit` references undefined `moveableItem` (typo). Ported
--     as `movableItem`. resetPit body itself is RECONSTRUCTED from the
--     lib's itemsNotErasable list (remove movable items not in that list
--     + remove leftover monsters); verify against the orts2 lib body at
--     apply time.
--   * Timer item 10288 is ABSENT from fork items.xml; the kick works via
--     addEvent alone, so no timer item is created here. If the lib places
--     it somewhere, that placement is owed a re-read.
--   * Trophy ids 5805/5806/5807 are golden/silver/bronze goblets on the
--     fork, NOT arena trophies. The pit handler creates NO trophies;
--     trophy stepins (uids 23201-23203) are a separate lane.
--   * No standalone Greenhorn/Scrapper/Warlord completion flags exist on
--     the fork; completion is recorded via QuestLog = 2 + achievement +
--     Arena increment. The arena doors in-fork use the legacy 423xx
--     system, which is separate from these QuestLog keys.
--   * Which Halvar serves (legacy scripts/Halvar.lua vs
--     crystalserver/quests/halvar.lua) is UNVERIFIED. If the serving
--     Halvar does not grant Pit/Arena, entry can never pass the gate —
--     NPC-lane report item. NEVER edit an NPC file from this lane.
--   * Reward fireworks color order (blue/yellow/red by arena) and the
--     occupant message tail are reconstructed from the port notes;
--     verify exact wording against orts2 at apply time.
--   * Pit-1 center (32210, 31098, 7), summon (32210, 31100, 7), kick
--     (32251, 31098, 6) and reward (32222, 31080, 6) destinations: kick
--     holds item 6718; center/summon/reward read as empty tile nodes on
--     the 2026-10-26 live map (LANDING OPEN — the arena rooms are
--     unfloored there). Teleports ported faithfully.
--   * Monster display names use fork Title Case (verified for 7 of 30 in
--     data/monsters/quests/svargrond_arena/; the rest follow the same
--     pattern). Kill matching lowercases both sides (see kill file).
-- One MoveEvent per aid (25100, 25200, 25300 each get their own object,
-- even though 25200/25300 share the pit function).

local kickTime = 600 * 1000
local kickPosition = Position(32251, 31098, 6)
local rewardPosition = Position(32222, 31080, 6)
local itemPillar = 1354
local itemTeleport = 5023
local itemsNotErasable = { [10288] = true, [1354] = true, [1543] = true, [1544] = true, [1545] = true }

local firstPit = {
	fromPos = Position(32205, 31094, 7),
	toPos = Position(32214, 31103, 7),
	center = Position(32210, 31098, 7),
	pillarTp = Position(32204, 31098, 7),
	summon = Position(32210, 31100, 7),
}
-- Rect/summon offsets per pit; center/pillar offsets differ only for pit 10.
local rectOffsets = { { 0, 0 }, { -14, 0 }, { -28, 0 }, { -42, 0 }, { -35, -14 }, { -21, -14 }, { -7, -14 }, { -14, -28 }, { -28, -28 }, { -21, -42 } }
local centerOffsets = { { 0, 0 }, { -14, 0 }, { -28, 0 }, { -42, 0 }, { -35, -14 }, { -21, -14 }, { -7, -14 }, { -14, -28 }, { -28, -28 }, { -21, -41 } }
local function shifted(position, offset)
	return Position(position.x + offset[1], position.y + offset[2], position.z)
end
local PITS = {}
for pit = 1, 10 do
	PITS[pit] = {
		fromPos = shifted(firstPit.fromPos, rectOffsets[pit]),
		toPos = shifted(firstPit.toPos, rectOffsets[pit]),
		center = shifted(firstPit.center, centerOffsets[pit]),
		pillarTp = shifted(firstPit.pillarTp, centerOffsets[pit]),
		summon = shifted(firstPit.summon, rectOffsets[pit]),
	}
end

local ARENA = {
	[1] = { name = "Greenhorn", fee = 1000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogGreenhorn, achievement = "Greenhorn", rewardText = "Welcome back, little hero!", firework = CONST_ME_FIREWORK_BLUE, creatures = { "Frostfur", "Bloodpaw", "Bovinus", "Achad", "Colerian the Barbarian", "The Hairy One", "Axeitus Headbanger", "Rocky", "Cursed Gladiator", "Orcus the Cruel" } },
	[2] = { name = "Scrapper", fee = 5000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogScrapper, achievement = "Scrapper", rewardText = "Congratulations, brave warrior!", firework = CONST_ME_FIREWORK_YELLOW, creatures = { "Avalanche", "Kreebosh the Exile", "The Dark Dancer", "The Hag", "Slim", "Grimgor Guteater", "Drasilla", "Spirit of Earth", "Spirit of Water", "Spirit of Fire" } },
	[3] = { name = "Warlord", fee = 10000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogWarlord, achievement = "Warlord of Svargrond", rewardText = "Respect and honour to you, champion!", firework = CONST_ME_FIREWORK_RED, creatures = { "Webster", "Darakan the Executioner", "Norgle Glacierbeard", "The Pit Lord", "Svoren the Mad", "The Masked Marauder", "Gnorre Chyllson", "Fallen Mooh'tah Master Ghar", "Deathbringer", "The Obliverator" } },
}

local kickEvents = {}

local function cancelKick(playerId)
	local eventId = kickEvents[playerId]
	if eventId then
		stopEvent(eventId)
		kickEvents[playerId] = nil
	end
end

local function kickPlayer(playerId)
	local player = Player(playerId)
	if player then
		kickEvents[playerId] = nil
		player:teleportTo(kickPosition)
	end
end

local function scheduleKick(playerId)
	cancelKick(playerId)
	kickEvents[playerId] = addEvent(kickPlayer, kickTime, playerId)
end

local function getPitOccupant(pit, ignorePlayer)
	local spectators = Game.getSpectators(PITS[pit].center, false, false, 5, 5, 5, 5)
	for _, spectator in ipairs(spectators) do
		local occupant = spectator:getPlayer()
		if occupant and occupant:getId() ~= ignorePlayer:getId() then
			return occupant
		end
	end
	return nil
end

local function resetPit(pit)
	local pitData = PITS[pit]
	for x = pitData.fromPos.x, pitData.toPos.x do
		for y = pitData.fromPos.y, pitData.toPos.y do
			local tile = Tile(Position(x, y, pitData.fromPos.z))
			if tile then
				for i = tile:getThingCount() - 1, 0, -1 do
					local thing = tile:getThing(i)
					if thing then
						local item = thing:getItem()
						if item then
							local movableItem = item
							if ItemType(movableItem:getId()):isMovable() and not itemsNotErasable[movableItem:getId()] then
								movableItem:remove()
							end
						else
							local creature = thing:getCreature()
							if creature and creature:getMonster() then
								creature:remove()
							end
						end
					end
				end
			end
		end
	end
end

local function startPitFight(player, pit)
	local arena = player:getStorageValue(Storage.SvargrondArena.Arena)
	resetPit(pit)
	scheduleKick(player:getId())
	Game.createMonster(ARENA[arena].creatures[pit], PITS[pit].summon)
	player:teleportTo(PITS[pit].center)
end

-- 25100: arena entrance. Without a granted pit, bounce with the
-- permission message. Otherwise clear the pit, schedule the kick, spawn
-- the fight, and teleport in shouting "FIGHT!".
local arenaEnter25100 = MoveEvent()
function arenaEnter25100.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local pit = player:getStorageValue(Storage.SvargrondArena.Pit)
	local arena = player:getStorageValue(Storage.SvargrondArena.Arena)
	if pit < 1 or pit > 10 or not ARENA[arena] then
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You cannot enter without Halvar's permission.")
		return true
	end
	local occupant = getPitOccupant(pit, player)
	if occupant then
		player:teleportTo(fromPosition)
		return true
	end
	startPitFight(player, pit)
	player:say("FIGHT!", TALKTYPE_MONSTER_SAY)
	return true
end
arenaEnter25100:aid(25100)
arenaEnter25100:register()

-- 25200 (kill-created teleports) + 25300 (coward exit) share this
-- function but MUST be separate MoveEvent objects (one-per-aid rule).
local function arenaPit(player, item, position, fromPosition)
	local aid = item:getActionId()
	if aid == 25300 then
		-- Coward branch: 2-minute outfit, clear Pit, kick out, "Coward!".
		local condition = Condition(CONDITION_OUTFIT)
		condition:setTicks(120000)
		condition:setOutfit({ lookType = 111 })
		player:addCondition(condition)
		player:setStorageValue(Storage.SvargrondArena.Pit, 0)
		cancelKick(player:getId())
		player:teleportTo(kickPosition)
		player:say("Coward!", TALKTYPE_MONSTER_SAY)
		return true
	end
	-- 25200 branch: cleared pit -> next pit, or reward past pit 10.
	local pit = player:getStorageValue(Storage.SvargrondArena.Pit)
	local arena = player:getStorageValue(Storage.SvargrondArena.Arena)
	if pit < 1 or not ARENA[arena] then
		player:teleportTo(fromPosition)
		return true
	end
	if pit > 10 then
		player:teleportTo(rewardPosition)
		rewardPosition:sendMagicEffect(ARENA[arena].firework)
		player:say(ARENA[arena].rewardText, TALKTYPE_MONSTER_SAY)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, ARENA[arena].rewardText)
		player:setStorageValue(ARENA[arena].questLog, 2)
		player:addAchievement(ARENA[arena].achievement)
		player:setStorageValue(Storage.SvargrondArena.Arena, arena + 1)
		cancelKick(player:getId())
		return true
	end
	local occupant = getPitOccupant(pit, player)
	if occupant then
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, occupant:getName() .. " is currently in the next arena pit.")
		return true
	end
	cancelKick(player:getId())
	startPitFight(player, pit)
	PITS[pit].center:sendMagicEffect(CONST_ME_MAGIC_RED)
	player:say("Fight!", TALKTYPE_MONSTER_SAY)
	return true
end

local arenaPit25200 = MoveEvent()
function arenaPit25200.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	return arenaPit(player, item, position, fromPosition)
end
arenaPit25200:aid(25200)
arenaPit25200:register()

local arenaPit25300 = MoveEvent()
function arenaPit25300.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	return arenaPit(player, item, position, fromPosition)
end
arenaPit25300:aid(25300)
arenaPit25300:register()
