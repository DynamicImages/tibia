local internalNpcName = "Rapanaio1"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 0,
	lookBody = 21,
	lookLegs = 20,
	lookFeet = 39,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

-- Isle of Evil mission 7 (The Master of Evil) -- ported 2026-11-13
-- (hourly driver, RECEIPT 84) from the TibiaWiki The Isle of Evil Quest
-- transcript (missions 6-7 + full Rapanaio/Scutty transcripts). All
-- dialogue lines below are verbatim transcript sentences; "..." separators
-- in the wiki rendering are multi-say boundaries, not spoken text.
-- This is the ISLE Rapanaio: the boat (quests/rapanaio2.lua) drops the
-- player on the isle dock at RM == 10; this file briefs the fight
-- (RM 10 -> 11), then points the slayer at King Tibianus once all six
-- bosses' corpses are used (QuestCounter 42510 == 22, set by the Evil
-- Mastermind corpse use in p1p2_isle_of_evil.lua), and sails the player
-- back to Kazordoon on "back" + "yes" (RM -> 12).
-- Spawn: (32700, 31988, 15), on the isle dock, from world-spawn.xml
-- (real 8.6 server data) -- this NPC was served by the legacy OTG
-- Rapanaioisleofevil.lua travel script; the crystal file takes
-- precedence under npcSystem = "crystal" (same as quests/rapanaio.lua
-- over the legacy Rapanaio.lua).
-- RETURN DESTINATION (judgment call, documented not hidden): the
-- OTG/Canary travel files send the isle NPC to (32699, 31993, 14) --
-- five tiles south on the SAME isle deck, a no-op -- and the boat to
-- (32668, 31457, 6). Both tiles are iron-floor deck tiles (verified by
-- OTBM dump 2026-11-13), and each file's destination sits in the OTHER
-- ship's structure, so the two destinations are read as SWAPPED: the
-- return lands on the Kazordoon boat deck (32668, 31457, 6), seven
-- tiles from the boat Rapanaio2, and the boat departs to the isle dock
-- (32699, 31993, 14). The probe verifies the player actually changes
-- location on each leg.
-- NOT in this port: a "mission" reply for RM < 10 -- the isle is only
-- reachable by the boat, so a player here is on the quest; no transcript
-- line documents another state, so the NPC stays silent on it rather
-- than inventing dialogue; the OTG "{kazordoon}" travel keyword is NOT
-- carried over (the return is the transcript's "back" exchange).
local I = Storage.Quest.U8_5.TheIsleOfEvil

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local mission = player:getStorageValue(I.RapanaioMission)
	local questCounter = player:getStorageValue(I.QuestCounter)

	if MsgContains(message, "mission") then
		if mission == 10 then
			npcHandler:say("Now that we have arrived you should waste no time and fight your way to the lair of evil and destroy its master before it's too late!", npc, creature)
			player:setStorageValue(I.RapanaioMission, 11)
			npcHandler:setTopic(playerId, 0)
		elseif mission == 11 and questCounter == 22 then
			npcHandler:say({
				"You made it?! Uhm, I mean of course you did! We did it! We have slain the master of all evil! The world will be a happier place from now on, thanks to our efforts. ...",
				"Concerning this membership card you have found, I think you should take it to King Tibianus, perhaps you will get a reward! Well, nothing stopping us going back, now, eh?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif mission == 11 then
			npcHandler:say("Now that we have arrived you should waste no time and fight your way to the lair of evil and destroy its master before it's too late!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	elseif MsgContains(message, "back") then
		if mission >= 10 then
			npcHandler:say("Time to leave this unfriendly place, eh? So are you ready to depart?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		return true
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:say("I thought you were going to stay here forever. Let's go.", npc, creature)
			player:setStorageValue(I.RapanaioMission, 12)
			npcHandler:setTopic(playerId, 0)
			player:teleportTo(Position(32668, 31457, 6))
			player:getPosition():sendMagicEffect(10)
		end
		return true
	elseif MsgContains(message, "no") then
		npcHandler:setTopic(playerId, 0)
		return true
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Me humble {name} is Rapanaio. Good old goblin {name} meaning honest, generous and nice person, I swear!" })

npcHandler:setMessage(MESSAGE_GREET, "Psht! Not that loud! Evil lurks everywhere.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table

npcType:register(npcConfig)
