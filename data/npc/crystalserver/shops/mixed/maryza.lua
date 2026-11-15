local internalNpcName = "Maryza"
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
	lookHead = 41,
	lookBody = 51,
	lookLegs = 70,
	lookFeet = 95,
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

local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not MsgContains(message, "hi maryza") then
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Welcome to the Jolly Axeman, |PLAYERNAME|. Have a good {time} and eat some {food}!", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookbook") then
		if player:getStorageValue(Storage.MaryzaCookbook) ~= 1 then
			npcHandler:say("The {cookbook} of the famous dwarven kitchen. You're lucky. I have a few copies on sale. Do you like one for 150 gold?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("I'm sorry but I {sell} only one copy to each customer. Otherwise they would have been sold out a long {time} ago.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if not player:removeMoneyBank(150) then
				npcHandler:say("No gold, no sale, that's it.", npc, creature)
				return true
			end

			npcHandler:say("Here you are. Happy cooking!", npc, creature)
			player:setStorageValue(Storage.MaryzaCookbook, 1)
			player:addItem(3234, 1)
		elseif MsgContains(message, "no") then
			npcHandler:say("I have but a few copies, anyway.", npc, creature)
		end
	end
	return true
end

-- Greeting
keywordHandler:addCustomGreetKeyword({ "hi maryza" }, greetCallback, { npcHandler = npcHandler })
keywordHandler:addCustomGreetKeyword({ "hello maryza" }, greetCallback, { npcHandler = npcHandler })
keywordHandler:addCustomGreetKeyword({ "hiho maryza" }, greetCallback, { npcHandler = npcHandler })


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Sit down, have a drink and enjoy the day!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "cookbook" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} normal and brown bread, meat, ham, cookies, rolls, and cheese made of mushrooms." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "hello jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah, bye" })
keywordHandler:addKeyword({ "hi jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah, bye" })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "The boys of the Savage Axe at the bridge are running wild in these days." })
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

-- Classic dialogue ported from Maryza.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the cook of the Jolly Axeman." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the cook of the Jolly Axeman." })
keywordHandler:addKeyword({ "jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "I am so proud of him. In drinking, he's second only to our mighty {general}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Maryza Firehand, daughter of Earth, from the Molten Rock." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "To busy, ask my husband." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "Don't like these upper cave guys." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "We could better feed some dragons instead of these fools." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Heard that's what the humans call one of their boggiemen." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, text = "A fine drinker and strategist. Wastes his skill with these idiots of the {army}. What a shame." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Would slice a dragon or two for steaks if i'd get it." })
keywordHandler:addKeyword({ "tark" }, StdModule.say, { npcHandler = npcHandler, text = "He loved my dragonsteaks. Heard he died by a cave in while fighting drags in the Plains of Havoc." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Puny town for puny guys." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "We don't care much about outsiders anymore." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "Don't like it, has an elfish touch, ye know?" })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "The boys of the Savage Axe at the bridge are running wild in these days." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "The boys of the Savage Axe at the bridge are running wild in these days." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you some {food} if ye like." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} normal and brown bread, meat, ham, cookies, rolls, and cheese made of mushrooms." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "brown bread", clientId = 3602, buy = 3 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "cookie", clientId = 3598, buy = 2 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "roll", clientId = 3601, buy = 2 },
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
