local internalNpcName = "John"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 58,
	lookBody = 68,
	lookLegs = 38,
	lookFeet = 114,
	lookAddons = 0,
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
npcHandler:setMessage(MESSAGE_GREET, "Welcome, welcome to {Treasure} Island, |PLAYERNAME|! Come, look and {buy} your souvenirs here!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good luck finding a {treasure}!")
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "ware" }, StdModule.say, { npcHandler = npcHandler, text = "I {offer} fishing rods, worms, shovels, picks, bags, ropes, backpacks, torches and even {treasure} maps! Ask me for a {trade}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} exquisite {equipment} for {treasure} hunters, as well as a few {treasures} I found here myself." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am John Copper, pleased to {trade} with you." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, now we're talking. If you want to find a {treasure}, you really need one of my highly accurate {treasure} maps." })
keywordHandler:addKeyword({ "watch" }, StdModule.say, { npcHandler = npcHandler, text = "Hey, hey, don't blame me if you don't know how to handle a noble {watch} carefully." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just browse through my {wares}." })

npcConfig.shop = {
	{ itemName = "camouflage backpack", clientId = 2872, buy = 30 },
	{ itemName = "camouflage bag", clientId = 2864, buy = 10 },
	{ itemName = "fishing rod", clientId = 3483, buy = 300 },
	{ itemName = "pick", clientId = 3456, buy = 100 },
	{ itemName = "rope", clientId = 3003, buy = 100 },
	{ itemName = "shovel", clientId = 3457, buy = 100 },
	{ itemName = "torch", clientId = 2920, buy = 5 },
	{ itemName = "treasure map", clientId = 5090, buy = 1000 },
	{ itemName = "very noble-looking watch", clientId = 6092, buy = 500 },
	{ itemName = "worm", clientId = 3492, buy = 2 },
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
