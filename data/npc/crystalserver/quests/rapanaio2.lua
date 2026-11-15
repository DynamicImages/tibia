local internalNpcName = "Rapanaio2"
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

-- Isle of Evil mission 6 (The Secret), boat half -- ported 2026-11-13
-- (hourly driver, RECEIPT 84) from the TibiaWiki The Isle of Evil Quest
-- transcript (missions 6-7 + full Rapanaio/Scutty transcripts). All
-- dialogue lines below are verbatim transcript sentences; "..." separators
-- in the wiki rendering are multi-say boundaries, not spoken text.
-- This is the DOWNSTAIRS Rapanaio: the Kazordoon mission giver
-- (quests/rapanaio.lua, RM == 8) sends the player here ("Meet me
-- downstairs where you will learn more about our secret weapon"); this
-- file serves RM == 9 only. The departure is the transcript's eight-yes
-- chain (feel ready -> aware -> seriously -> absolutely sure -> honestly
-- -> last chance -> time to depart -> really hope -> "So be it!"); the
-- eighth yes teleports the player to the isle dock and sets RM == 10.
-- Questline (42504) = 14 on the same departure (Questlog Rapanaio1.lua
-- sets storage 100000 = 14 on its "So be it!" teleport); 15 is set by
-- the Mastermind corpse use in p1p2_isle_of_evil.lua.
-- Spawn: (32668, 31450, 6), next to the Kazordoon mission giver, from
-- world-spawn.xml (real 8.6 server data) -- this NPC was served by the
-- legacy OTG Rapanaioboat.lua travel script; the crystal file takes
-- precedence under npcSystem = "crystal" (same as quests/rapanaio.lua
-- over the legacy Rapanaio.lua).
-- DEPARTURE DESTINATION (judgment call, documented not hidden): the
-- OTG/Canary travel files send the boat to (32668, 31457, 6) -- seven
-- tiles south on the SAME Kazordoon deck, a no-op -- and the isle NPC
-- to (32699, 31993, 14). Both tiles are iron-floor deck tiles (verified
-- by OTBM dump 2026-11-13), and each file's destination sits in the
-- OTHER ship's structure, so the two destinations are read as SWAPPED:
-- the boat departs to the isle dock (32699, 31993, 14), five tiles from
-- the isle Rapanaio1's spawn, and the isle return lands on the Kazordoon
-- boat deck (32668, 31457, 6), seven tiles from this NPC. The probe
-- verifies the player actually changes location on each leg.
-- NOT in this port: a "mission" reply for RM != 9 -- no transcript line
-- documents one, so the NPC stays silent on it rather than inventing
-- dialogue; the OTG "{evil isle}" travel keyword is NOT carried over
-- (the submarine only departs on mission 6, per the transcript).
local I = Storage.Quest.U8_5.TheIsleOfEvil

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local mission = player:getStorageValue(I.RapanaioMission)

	if MsgContains(message, "mission") then
		if mission == 9 then
			npcHandler:say({
				"Hello, my friend, what took you so long? Some sightseeing in my cavern, perhaps? You did not even notice me when I passed you in the cavern earlier. Tsk, you really should be more alert if you value your life. ...",
				"This here is my secret. An underwater boat! Evil will not even see us coming! I hope you are prepared for a big battle on that isle! If not, you had better go and get some additional resources and then return. So, do you feel ready for our trip?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		return true
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:say("You are aware that this could mean your death? I mean the evil is probably overpowering and .. and I will not be able to help you. I will have to stay with the boat to ensure the fight goes on even if you die. So, do you still think it is a good idea?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif topic == 2 then
			npcHandler:say({
				"Now seriously, we .. I mean, you don't have to do this! I would not blame you at all. You probably have plans for your future which don't contain being chained up in some madman's dungeon for the rest of your life, being cruelly tortured. ...",
				"Do you really want to take the risk upon yourself?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif topic == 3 then
			npcHandler:say("Are you absolutely sure?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		elseif topic == 4 then
			npcHandler:say("Honestly?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		elseif topic == 5 then
			npcHandler:say("This is your last chance - do you really want to do this?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		elseif topic == 6 then
			npcHandler:say("Well .. I guess then it is time for us to depart, right?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif topic == 7 then
			npcHandler:say({
				"I really hope I won't regret what you are doing here. Uhm, I mean I hope that we will not regret what we are doing, of course. We had better talk about your future mission when we arrive. So .. shall we really depart?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 8)
		elseif topic == 8 then
			npcHandler:say("So be it!", npc, creature)
			player:setStorageValue(I.RapanaioMission, 10)
			player:setStorageValue(I.Questline, 14) -- Questlog 100000 = 14 (departure; Questlog Rapanaio1.lua sets it on the same "So be it!" teleport)
			npcHandler:setTopic(playerId, 0)
			player:teleportTo(Position(32699, 31993, 14))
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
