local internalNpcName = "Liane"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 77,
	lookBody = 98,
	lookLegs = 79,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Welcome to the post {office}!" },
	{ text = "Hey, send a letter to your friend now and then. Keep in touch, you know." },
	{ text = "If you need help with letters or parcels, just ask me. I can explain everything." },
	{ text = "No, no, no, there IS no parcel bug, I'm telling you!" },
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsLiane) ~= 1 then
			npcHandler:say("I have more urgent problem to attend then that. Those hawks are hunting my carrier pigeons. Bring me 12 arrows and I'll see if I have the {time} for this nonsense. Do you have 12 arrows with you? ", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(3447, 12) then
				npcHandler:say("Great! Now I'll teach them a lesson ... For those measurements ... <tells you her measurements> ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsLiane, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Oh, you don't have it.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

-- Legacy dialogue (ported from Jiddo 7.7 Liane)
keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Kevin} {Postner} was already leader of the guild as I joined. I can't imagine anyone better for that position." })
keywordHandler:addKeyword({ "postner" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Kevin} {Postner} was already leader of the guild as I joined. I can't imagine anyone better for that position." })
keywordHandler:addKeyword({ "postmasters guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our guild relys heavily on the honor and trustworthyness of its members." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You might apply for a membership in our haedquarter." })
keywordHandler:addKeyword({ "headquarter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Its just south oh Kazordoon. Follow the road and you will run right into it." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am working here at the post {office}. If you have questions about the Royal {Carlin} Mail System or the {depots} ask me." })
keywordHandler:addKeyword({ "office" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I rarely leave my {office}. You are welcome at any {time}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Liane." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {depots} are very easily to use. Just step in front of them and you will find your items in them. They are free for all citizens. Hail our {Queen}!" })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {Queen}'s rule makes {Carlin} prosper." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our wonderful town is protected by the wise {Queen} Eloise." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A town ruled by men, a dangerous place. Anyway, we bring also letters and parcels there." })
keywordHandler:addKeyword({ "benjamin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the postman in {Thais} and somewhat stupid. But he never sents wrong letters or parcels." })
keywordHandler:addKeyword({ "ghostlands" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We don't deliver letters or parcels there, sorry." })
keywordHandler:addKeyword({ "wally" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Wally} and I became pen-pals in the course of years." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Now it's |{TIME}|." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the {mail} system.")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "It was a pleasure to help you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the {name} of the {receiver} in the first line.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
