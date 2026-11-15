local internalNpcName = "Maro"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 25,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello, fellow hooman. You need {tools}? Equipment? Ask for a {trade} if you do.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yes. Good bye. Hrm.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Maro}." })
keywordHandler:addKeyword({ "maro" }, StdModule.say, { npcHandler = npcHandler, text = "Yes. That is my {name}. You wish?" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "As you see. I am a toolmaker. I make {tools}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "I make clocks, fellow hooman, not {time}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Ask me for a {trade} to see my {tools}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Ask me for a {trade} to see my {tools}." })
keywordHandler:addKeyword({ "tools" }, StdModule.say, { npcHandler = npcHandler, text = "Every tool is beautiful. Practical, simple, elegant. Ask for a {trade} to see for yourself." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Choose." })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, text = "I have no memories of the clans. I do not belong there. I make {tools}." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, text = "I have no memories of the clans. I do not belong there. I make {tools}." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "I was raised in the city by father Alaistar. I live as a hooman. I behave as one. I am one." })
keywordHandler:addKeyword({ "letter" }, StdModule.say, { npcHandler = npcHandler, text = "You already gave me my {letter}. Did you see the others?" })
keywordHandler:addKeyword({ "<random word>" }, StdModule.say, { npcHandler = npcHandler, text = "{Maro} did not understand that, fellow hooman. Please repeat." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Read the paper. Or ask fellow hooman {Fyodor}. I do not know. I know how to make {tools}." })
keywordHandler:addKeyword({ "captain caveworm" }, StdModule.say, { npcHandler = npcHandler, text = "{Captain Caveworm} was a great warrior of the city." })
keywordHandler:addKeyword({ "maxxen" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know that person." })
keywordHandler:addKeyword({ "christine" }, StdModule.say, { npcHandler = npcHandler, text = "The young female hooman? HER voice makes my teeth tingle. I have made ear plugs, they help." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "It is an interesting substance that my fellow hoomans use a lot in their {tools}." })
keywordHandler:addKeyword({ "edmund" }, StdModule.say, { npcHandler = npcHandler, text = "I admire his craftmanship. He makes most beautiful things out of the hard earths and stones." })
keywordHandler:addKeyword({ "emily" }, StdModule.say, { npcHandler = npcHandler, text = "Sad lady friend of a friend, very much alone. I feel for her." })
keywordHandler:addKeyword({ "flint" }, StdModule.say, { npcHandler = npcHandler, text = "He makes weapons. He says they are for defense of fellow hoomans. But where there is a weapon, there is an attack. I prefer to make {tools}." })
keywordHandler:addKeyword({ "fyodor" }, StdModule.say, { npcHandler = npcHandler, text = "He has quick hands and a quick tongue. He can write anything and talks very much. But he has become a friend." })
keywordHandler:addKeyword({ "graham" }, StdModule.say, { npcHandler = npcHandler, text = "He tries to protect the weak. He is a good hooman." })
keywordHandler:addKeyword({ "mordecai" }, StdModule.say, { npcHandler = npcHandler, text = "Uncle is always busy. He does not like to leave his study much. He leaves such things to father and me." })
keywordHandler:addKeyword({ "nicholas" }, StdModule.say, { npcHandler = npcHandler, text = "He has interesting ideas for hooman sitting {tools}. {Maro} sometimes lends a hand in their construction." })
keywordHandler:addKeyword({ "silas" }, StdModule.say, { npcHandler = npcHandler, text = "He fights the clans. There is no friendship between him and me." })
keywordHandler:addKeyword({ "terrence" }, StdModule.say, { npcHandler = npcHandler, text = "He fights the clans. There is no friendship between him and me." })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, { npcHandler = npcHandler, text = "He is a very important hooman in this city. Many listen to him when he speaks. Or maybe it is because he owns the big house of gold coins." })
keywordHandler:addKeyword({ "wife" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, the lady friend {Emily} is a {wife}, or a widow some say. She is sad and alone. If you have a message for her, she will be glad." })

npcConfig.shop = {
	{ itemName = "backpack", clientId = 2854, buy = 20 },
	{ itemName = "baking tray", clientId = 3464, buy = 20 },
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelabrum", clientId = 2911, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "cleaver", clientId = 3471, buy = 15 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "cup", clientId = 2881, buy = 2 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150, sell = 40 },
	{ itemName = "fork", clientId = 3467, buy = 10 },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "hoe", clientId = 3455, buy = 15 },
	{ itemName = "jug", clientId = 7244, buy = 10 },
	{ itemName = "kitchen knife", clientId = 3469, buy = 10 },
	{ itemName = "machete", clientId = 3308, buy = 35, sell = 6 },
	{ itemName = "mug", clientId = 2880, buy = 4 },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "pan", clientId = 3466, buy = 20 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "plate", clientId = 2905, buy = 6 },
	{ itemName = "present", clientId = 2856, buy = 10 },
	{ itemName = "rake", clientId = 3452, buy = 20 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 50, sell = 8 },
	{ itemName = "spoon", clientId = 3468, buy = 10 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "watering can", clientId = 650, buy = 50 },
	{ itemName = "wooden hammer", clientId = 3459, sell = 15 },
	{ itemName = "wooden spoon", clientId = 3470, buy = 5 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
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
