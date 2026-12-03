local internalNpcName = "Guide Rahlkora"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 150,
	lookHead = 79,
	lookBody = 97,
	lookLegs = 78,
	lookFeet = 96,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Need some help finding your way through Ankrahmun? Let me assist you." },
	{ text = "Free escort to the {depot} for newcomers!" },
	{ text = "Need to know something about the status of this world? Let me answer your questions." },
	{ text = "Hello, is this your first visit to Ankrahmun? I can show you around a little." },
	{ text = "Talk to me if you need directions." },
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
	{ mark = "shops", position = Position(33130, 32815, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(33126, 32841, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(33195, 32852, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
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
			"Currently, I can tell you all about the {town}, its {temple}, the {bank}, {shops}, spell trainers and the {depot}.",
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

keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, text = "Currently, I can tell you all about the {town}, its {temple}, the {bank}, {shops}, spell trainers and the {depot}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} is in the south-eastern part of {town}. If you exit the {depot} to the south and walk east - slightly south-east - you can't miss it." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = "Tesha is in charge of both the {bank} and the gem store. You can find her on the market pyramid. Just exit the {depot} on the north side and walk up the next pyramid." })
keywordHandler:addKeyword({ "shops" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "The {depot} is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I will help you to find your way around Ankrahmun. I can mark important locations on your map and give you some {information} about the {town}." })
keywordHandler:addKeyword({ "town" }, StdModule.say, { npcHandler = npcHandler, text = "Ankrahmun consists almost completely of pyramids. You can walk up and down those pyramids just like you'd climb up stairs. Most {shops} are on the upper floors." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Rahlkora. I'm a guide." })

npcHandler:setMessage(MESSAGE_GREET, "Welcome to Ankrahmun, |PLAYERNAME| This city can be a bit confusing at first. Would you like some {information} and a map guide?")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and enjoy your stay in Ankrahmun, |PLAYERNAME|")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
