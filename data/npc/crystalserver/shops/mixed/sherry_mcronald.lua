local internalNpcName = "Sherry McRonald"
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
	lookHead = 78,
	lookBody = 94,
	lookLegs = 19,
	lookFeet = 97,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Isn't this a beautiful day? Perfect for farming." },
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

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! Welcome to our humble {farm}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Grace our home with another visit soon, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "What a strange person.")

-- Classic dialogue ported from Sherry McRonald.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I and my {husband} run this {farm}." })
keywordHandler:addKeyword({ "husband" }, StdModule.say, { npcHandler = npcHandler, text = "My {husband} {Donald} is busy on the {fields} almost all night and day." })
keywordHandler:addKeyword({ "donald" }, StdModule.say, { npcHandler = npcHandler, text = "My {husband} {Donald} is busy on the {fields} almost all night and day." })
keywordHandler:addKeyword({ "farm" }, StdModule.say, { npcHandler = npcHandler, text = "It is a hard work, but the {city} needs us." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Sherry McRonald." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I don't have a watch." })
keywordHandler:addKeyword({ "weather" }, StdModule.say, { npcHandler = npcHandler, text = "The {weather} is the best friend and the worst enemy of a farmer." })
keywordHandler:addKeyword({ "field" }, StdModule.say, { npcHandler = npcHandler, text = "The druids helped us by placing a blessing on our {fields}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "The {city} needs our {crops}." })
keywordHandler:addKeyword({ "crops" }, StdModule.say, { npcHandler = npcHandler, text = "It's hard to harvest it, carry it to the {mill} in the north and make flour. If you can bake some bread I will {buy} it for 2 gold." })
keywordHandler:addKeyword({ "mill" }, StdModule.say, { npcHandler = npcHandler, text = "The miller is a lazy fellow and afraid of his own {mill}, because he thinks it is {spooked}." })
keywordHandler:addKeyword({ "spooked" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know for sure. The miller claims that his {mill} is threatened by some {monsters} sometimes." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{King} {Tibianus} granted us this {farm} to earn a living." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "{King} {Tibianus} granted us this {farm} to earn a living." })
keywordHandler:addKeyword({ "frodo" }, StdModule.say, { npcHandler = npcHandler, text = "He is a friend of my {husband}." })
keywordHandler:addKeyword({ "oswald" }, StdModule.say, { npcHandler = npcHandler, text = "This lazy fellow has nothing better to do than to spread rumours." })
keywordHandler:addKeyword({ "bloodblade" }, StdModule.say, { npcHandler = npcHandler, text = "He is an impressive warrior as far as I can tell." })
keywordHandler:addKeyword({ "muriel" }, StdModule.say, { npcHandler = npcHandler, text = "We a mere peasants and don't know much about the guild leaders." })
keywordHandler:addKeyword({ "elane" }, StdModule.say, { npcHandler = npcHandler, text = "We a mere peasants and don't know much about the guild leaders." })
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, text = "We a mere peasants and don't know much about the guild leaders." })
keywordHandler:addKeyword({ "marvik" }, StdModule.say, { npcHandler = npcHandler, text = "We a mere peasants and don't know much about the guild leaders." })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, text = "He doesn't talk much to us." })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, text = "He is too busy to care much about farmers like us." })
keywordHandler:addKeyword({ "quentin" }, StdModule.say, { npcHandler = npcHandler, text = "What a nice person he is." })
keywordHandler:addKeyword({ "spider" }, StdModule.say, { npcHandler = npcHandler, text = "{Spiders} infested the sewers beneath our {farm}. We need some {help} to exterminate them. My {husband} pays a reward for killed {spiders}." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "{Spiders} infested the sewers beneath our {farm}. We need some {help} to exterminate them. My {husband} pays a reward for killed {spiders}." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "{Spiders} infested the sewers beneath our {farm}. We need some {help} to exterminate them. My {husband} pays a reward for killed {spiders}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you cheese, cherries, and melons." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you cheese, cherries, and melons." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Are you looking for {food}? I have cheese, cherries, pumpkins and melons." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, sell = 2 },
	{ itemName = "cheese", clientId = 3607, buy = 5 },
	{ itemName = "cherry", clientId = 3590, buy = 1 },
	{ itemName = "melon", clientId = 3593, buy = 8 },
	{ itemName = "pumpkin", clientId = 3594, buy = 10 },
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
