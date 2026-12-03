-- A149 B5 — Svargrond Arena stepins (enter + pit)
-- Aids: 25100 (enter), 25300 (coward exit); 25200 teleports are created
-- DYNAMICALLY by the kill event (b5_svargrond_arena_kill.lua) and handled
-- by a second MoveEvent in this file — 25200 is absent from the map
-- precisely because it only exists while a pit is cleared.
-- Source mechanism: research-inputs/orts2 data/scripts/movements/quests/barbarian_arena.lua
--   + data/lib/quests/svargrond_arena.lua (mechanism paraphrased).
-- Fork storage keys (verified in mateuzkl-86 data/lib/core/storages.lua):
--   Storage.SvargrondArena.Arena = 600294, Pit = 600295
--   (the FLAT family the pit scripts + door table read);
--   Storage.Quest.U8_0.BarbarianArena.Arena/PitDoor/QuestLog* = 41151+
--   (the U8_0 family the SERVING Halvar reads/writes — the serving
--   Halvar is data/npc/crystalserver/quests/halvar.lua, NOT
--   data/npc/scripts/Halvar.lua, which is a shadowed mirror;
--   corrected run 155 delivery turn from the prover TFS error trace).
--   The two families are kept in sync by mirror sets on both sides
--   (Halvar pay -> flat Pit/Arena; reward/coward/kick -> U8_0
--   Arena/PitDoor); a one-family write is a #3309-class desync.
--   Storage.Quest.U8_0.BarbarianArena.QuestLogGreenhorn/Scrapper/Warlord
--   = 41153/41154/41155 (completion record).
-- Fork notes / deviations (all flagged for the coordinator):
--   * orts2 `resetPit` references undefined `moveableItem` (typo). Ported
--     as `movableItem`. VERIFIED run 155 against the Canary lib body:
--     remove movable items not in itemsNotErasable + remove leftover
--     monsters + drop any 25200 teleport at the pillar tile + re-create
--     the pillar if missing.
--   * Timer item: Canary's is 21464 (not 10288), ALSO absent from fork
--     items.xml; the kick works via addEvent alone, so no timer item is
--     created here. Cosmetic only.
--   * Trophy ids 5805/5806/5807 are golden/silver/bronze goblets on the
--     fork. The pit handler creates NO trophies; the trophy switches
--     (uids 23201-23203) are handled by a149_svargrond_arena_trophy.lua
--     (onUse — the switch tiles carry no ground, so they are used,
--     not stepped on).
--   * No standalone Greenhorn/Scrapper/Warlord completion flags exist on
--     the fork; completion is recorded via QuestLog = 2 + achievement +
--     Arena increment + the difficulty door storage (41171/41172/41173).
--     The legacy 423xx door/reward system was RETIRED run 155 (deleted;
--     dead 0.x API, zero map presence).
--   * Which Halvar serves: VERIFIED run 154/155 — serving Halvar is
--     data/npc/scripts/Halvar.lua (flat keys, grants Pit=1 + Arena);
--     its nil-`ARENA` global bug was fixed run 155 (file-scope table).
--   * Reward fireworks color order (blue/yellow/red by arena), the
--     reward texts, the occupant message, and the "Congratulations! You
--     completed …" line are VERIFIED verbatim against Canary run 155.
--   * Map truth run 155 (map 2f4b9911): pits ARE floored; pillars ARE
--     present as item 1841 (not 1354); enter aid 25100 ×3 + coward aid
--     25300 ×10 already stamped; no map stamps owed.
--   * Pit-1 center (32210, 31098, 7), summon (32210, 31100, 7), kick
--     (32251, 31098, 6) and reward (32222, 31080, 6) destinations:
--     kick holds item 6718; centers/summons floored (grounds 7348-7358).
--   * Monster display names use fork Title Case (verified for 7 of 30 in
--     data/monsters/quests/svargrond_arena/; the rest follow the same
--     pattern). Kill matching lowercases both sides (see kill file).
-- One MoveEvent per aid (25100, 25200, 25300 each get their own object,
-- even though 25200/25300 share the pit function).

local kickTime = 600 * 1000
local kickPosition = Position(32251, 31098, 6)
local rewardPosition = Position(32222, 31080, 6)
local itemPillar = 1841
local itemTeleport = 5023
local itemsNotErasable = { [1841] = true, [2181] = true, [2182] = true, [2183] = true }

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
	[1] = { name = "Greenhorn", fee = 1000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogGreenhorn, doorStorage = Storage.Quest.U8_0.BarbarianArena.GreenhornDoor, achievement = "Greenhorn", rewardText = "Welcome back, little hero!", firework = CONST_ME_FIREWORK_BLUE, creatures = { "Frostfur", "Bloodpaw", "Bovinus", "Achad", "Colerian the Barbarian", "The Hairy One", "Axeitus Headbanger", "Rocky", "Cursed Gladiator", "Orcus the Cruel" } },
	[2] = { name = "Scrapper", fee = 5000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogScrapper, doorStorage = Storage.Quest.U8_0.BarbarianArena.ScrapperDoor, achievement = "Scrapper", rewardText = "Congratulations, brave warrior!", firework = CONST_ME_FIREWORK_YELLOW, creatures = { "Avalanche", "Kreebosh the Exile", "The Dark Dancer", "The Hag", "Slim", "Grimgor Guteater", "Drasilla", "Spirit of Earth", "Spirit of Water", "Spirit of Fire" } },
	[3] = { name = "Warlord", fee = 10000, questLog = Storage.Quest.U8_0.BarbarianArena.QuestLogWarlord, doorStorage = Storage.Quest.U8_0.BarbarianArena.WarlordDoor, achievement = "Warlord of Svargrond", rewardText = "Respect and honour to you, champion!", firework = CONST_ME_FIREWORK_RED, creatures = { "Webster", "Darakan the Executioner", "Norgle Glacierbeard", "The Pit Lord", "Svoren the Mad", "The Masked Marauder", "Gnorre Chyllson", "Fallen Mooh'tah Master Ghar", "Deathbringer", "The Obliverator" } },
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
	kickEvents[playerId] = nil
	if not player then
		return
	end
	-- Canary guard: only kick a player still mid-run (Pit 1-10). A stale
	-- event must never yank someone who already left (coward / reward).
	if player:getStorageValue(Storage.SvargrondArena.Pit) < 1 then
		return
	end
	player:setStorageValue(Storage.SvargrondArena.Pit, 0)
	-- Clear the NPC's paid flag too (run 155, delivery turn): a
	-- kicked player must be able to re-pay afterwards.
	player:setStorageValue(Storage.Quest.U8_0.BarbarianArena.PitDoor, -1)
	player:teleportTo(kickPosition)
	kickPosition:sendMagicEffect(CONST_ME_TELEPORT)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your time ran out!")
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
	-- Canary lib tail: drop any leftover 25200 teleport at the pillar
	-- tile and re-create the pillar if missing, so a re-entered pit
	-- starts clean (the kill event removes the pillar when the pit
	-- is cleared).
	local pillarTile = Tile(PITS[pit].pillarTp)
	if pillarTile then
		local teleportItem = pillarTile:getItemById(itemTeleport)
		if teleportItem then
			teleportItem:remove()
		end
		if not pillarTile:getItemById(itemPillar) then
			Game.createItem(itemPillar, 1, PITS[pit].pillarTp)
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
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, occupant:getName() .. " is currently in the next arena pit. Please wait until " .. (occupant:getSex() == PLAYERSEX_FEMALE and "s" or "") .. "he is done fighting.")
		player:teleportTo(fromPosition)
		return true
	end
	startPitFight(player, pit)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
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
		-- Pit = -1 (Canary): the PitDoor doors stay sealed afterwards
		-- (quest doors open iff storage != -1).
		local condition = Condition(CONDITION_OUTFIT)
		condition:setTicks(120000)
		condition:setOutfit({ lookType = 111 })
		player:addCondition(condition)
		player:setStorageValue(Storage.SvargrondArena.Pit, -1)
		-- Clear the NPC's paid flag too (run 155, delivery turn):
		-- Halvar refuses a re-pay while U8_0 PitDoor (41152) is 1.
		player:setStorageValue(Storage.Quest.U8_0.BarbarianArena.PitDoor, -1)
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
		player:setStorageValue(ARENA[arena].doorStorage, 1)
		player:say(ARENA[arena].rewardText, TALKTYPE_MONSTER_SAY)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, ARENA[arena].rewardText)
		player:setStorageValue(Storage.SvargrondArena.Arena, arena + 1)
		-- Mirror the advance into the U8_0 family (run 155, delivery
		-- turn): Halvar reads U8_0 Arena (41151) for the next
		-- difficulty's price. Without this the next pay charges the
		-- just-finished difficulty. Also clear the paid flag so the
		-- next "fight" is offered instead of "You already paid".
		player:setStorageValue(Storage.Quest.U8_0.BarbarianArena.Arena, arena + 1)
		player:setStorageValue(Storage.Quest.U8_0.BarbarianArena.PitDoor, -1)
		player:say("Congratulations! You completed " .. ARENA[arena].name .. " arena, you should take your reward now.")
		player:setStorageValue(ARENA[arena].questLog, 2)
		player:addAchievement(ARENA[arena].achievement)
		player:setStorageValue(Storage.SvargrondArena.Pit, 0)
		cancelKick(player:getId())
		return true
	end
	local occupant = getPitOccupant(pit, player)
	if occupant then
		player:teleportTo(fromPosition)
		player:sendTextMessage(MESSAGE_STATUS_SMALL, occupant:getName() .. " is currently in the next arena pit. Please wait until " .. (occupant:getSex() == PLAYERSEX_FEMALE and "s" or "") .. "he is done fighting.")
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
