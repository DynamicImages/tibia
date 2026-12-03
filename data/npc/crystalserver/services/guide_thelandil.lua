local internalNpcName = "Guide Thelandil"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 78,
	lookBody = 80,
	lookLegs = 101,
	lookFeet = 96,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hello, is this your first visit to Ab'Dendriel? I can show you around a little." },
	{ text = "Talk to me if you need directions." },
	{ text = "Free escort to the {depot} for newcomers!" },
	{ text = "If you want to know something about the status of this world, talk to me." },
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

local configMarks = {
	{ mark = "depot", position = Position(32681, 31686, 7), markId = MAPMARK_LOCK, description = "Depot and Shops" },
	{ mark = "temple", position = Position(32732, 31634, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- The greeting asks if the player wants information and a map guide.
	-- Arm that question here (topic 2) so a plain "yes" can answer it.
	if npcHandler:getTopic(playerId) == 0 and (MsgContains(message, "hi") or MsgContains(message, "hello")) then
		npcHandler:setTopic(playerId, 2)
	end

	-- Pilgrimage of Ashes (8.50): mission start / progress / completion.
	-- Transcript: TibiaWiki Pilgrimage of Ashes Quest/Spoiler (read 2026-11-12).
	-- Topics 10/11 run the two-yes start; completion is a single mission
	-- reply (reward 2000 gp only while on pilgrimage and under level 25).
	if MsgContains(message, "mission") then
		if player:hasBlessing(2) and player:hasBlessing(3) and player:hasBlessing(4) and player:hasBlessing(5) and player:hasBlessing(6) then
			if player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 and player:getLevel() < 25 then
				player:addMoney(2000)
				npcHandler:say({
					"I'm glad to see you've safely returned from your pilgrimage and have all five blessings intact. That means you are fully protected from item loss now and will suffer from a much lighter death penalty, should you die. ...",
					"As reward for your effort, I hand you part of your spent gold back, which can be desperately needed if you've just started your career as an adventurer. ...",
					"If you should repeat the pilgrimage on your own, you will have to pay the full blessing price. I hope this journey was valuable and informative for you. Take care on your adventure!",
				}, npc, creature)
			else
				npcHandler:say({
					"I'm glad to see you've safely returned from your pilgrimage and have all five blessings intact. That means you are fully protected from item loss now and will suffer from a much lighter death penalty, should you die. ...",
					"As I already granted a discount on the blessings, I won't give you a further reward. This is reserved for our young adventurers only. ...",
					"If you should repeat the pilgrimage on your own, you will have to pay the full blessing price. I hope this journey was valuable and informative for you. Take care on your adventure!",
				}, npc, creature)
			end
			player:setStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline, 0)
			npcHandler:setTopic(playerId, 0)
		elseif player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 then
			local nextPlace
			if not player:hasBlessing(5) then
				nextPlace = "the Whiteflower Temple located to the far south of Thais. Talk to the monk Norf about your mission"
			elseif not player:hasBlessing(6) then
				nextPlace = "the stone circle north of Carlin. Talk to the druid Humphrey about your mission"
			elseif not player:hasBlessing(4) then
				nextPlace = "the suntower southeast of the Ab'Dendriel gates. Talk to the mystic Edala about your mission"
			elseif player:getStorageValue(Storage.KawillBlessing) ~= 1 then
				nextPlace = "the earth temple in Kazordoon. Talk to the geomancer Kawill about your mission"
			elseif not player:hasBlessing(3) then
				nextPlace = "the fire temple in Kazordoon. Talk to the pyromancer Pydar about your mission"
			else
				nextPlace = "the isle of Cormaya. Talk to the hermit Eremo about your mission"
			end
			npcHandler:say("You are already on the pilgrimage of ashes. Your next sacred place is " .. nextPlace .. ".", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("Looking at you, young wanderer, makes me want to help you protect yourself in case you encounter a tragic fate. Death strikes quickly sometimes. I can send you on the guided Pilgrimage of Ashes. What do you say?", npc, creature)
			npcHandler:setTopic(playerId, 10)
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 10 then
		npcHandler:say("That's a wise choice. Doing this mission will lead you to five sacred places, where you can buy all blessings for 1000 gold coins less each. So much cheaper than what you will have to pay later on. ... However note that you need a Premium account to reach the last sacred place - as a free account you can only get four of the five blessings, still cheaper than usual though. So, just to make sure, are you still interested?", npc, creature)
		npcHandler:setTopic(playerId, 11)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 11 then
		player:setStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline, 1)
		player:addMapMark(Position(32345, 32363, 6), MAPMARK_STAR, "Whiteflower Temple")
		npcHandler:say("The first sacred place you have to travel to is the Whiteflower {Temple} located to the far south of Thais. Talk to the monk Norf about your mission. ... I placed a mark on your map, however depending on where you are standing right now you might only see it once you get closer to the {temple}. Wander to the south of Thais for now, following the white flowers.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and (npcHandler:getTopic(playerId) == 10 or npcHandler:getTopic(playerId) == 11) then
		npcHandler:say("Very well. The pilgrimage will wait for you, should you change your mind.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif table.contains({ "map", "marks" }, message) then
		npcHandler:say("Would you like me to mark locations like - for example - the {depot}, {bank} and {shops} on your map?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		-- The greeting asked for information AND a map guide in one
		-- question, so this "yes" accepts both: give the information
		-- and add the marks now. (Exhibit 2: previously this branch
		-- only re-asked the marks question and armed topic 1, so the
		-- natural hi -> yes -> walk away delivered zero marks.)
		npcHandler:say({
			"Currently, I can tell you all about the {town}, its {temple}, the {bank}, {shops}, spell trainers and the {depot}, as well as about the world status.",
			"Here you go.",
		}, npc, creature)
		local mark
		for i = 1, #configMarks do
			mark = configMarks[i]
			player:addMapMark(mark.position, mark.markId, mark.description)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Here you go.", npc, creature)
		local mark
		for i = 1, #configMarks do
			mark = configMarks[i]
			player:addMapMark(mark.position, mark.markId, mark.description)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the {town} on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, text = "Currently, I can tell you all about the {town}, its {temple}, the {bank}, {shops}, spell trainers and the {depot}, as well as about the world status." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} is built around the elves' holy tree. You can find it north of this harbour." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = "Finarfin is in charge of the {bank}. You can find him on the lowest floor of the {depot}." })
keywordHandler:addKeyword({ "shops" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy weapons, armor, tools, gems, magical equipment, instruments, furniture, spells and food here." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "The {depot} is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." })
keywordHandler:addKeyword({ "town" }, StdModule.say, { npcHandler = npcHandler, text = "The elves have constructed Ab'Dendriel mainly in and on trees. There is also a large underground cave system with {shops}, a prison and troll caves." })

npcHandler:setMessage(MESSAGE_GREET, "Hello there, |PLAYERNAME| and welcome to Ab'Dendriel! Would you like some {information} and a map guide?")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and enjoy your stay in Ab'Dendriel, |PLAYERNAME|")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
