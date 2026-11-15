local internalNpcName = "Evan"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 115,
	lookBody = 107,
	lookLegs = 63,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello there. What are you doing in the {distillery}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am known as Evan." })
keywordHandler:addKeyword({ "distillery" }, StdModule.say, { npcHandler = npcHandler, text = "This {distillery} is the heart of Tibia's {rum} production. As we speak, Liberty Bay's {rum} is starting to become famous all over Tibia." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the supervisor of this {distillery}." })
keywordHandler:addKeyword({ "rum" }, StdModule.say, { npcHandler = npcHandler, text = "I don't have time to explain to you how to make {rum}. Just read the blackboard." })
keywordHandler:addKeyword({ "harvest" }, StdModule.say, { npcHandler = npcHandler, text = "I don't bother with harvesting. If you want to know about it, ask the workers." })
keywordHandler:addKeyword({ "sugar cane" }, StdModule.say, { npcHandler = npcHandler, text = "{Sugar cane} is our most precious good." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "ware" }, StdModule.say, { npcHandler = npcHandler, text = "I am actually not a merchant, I am a supervisor. I don't know if I have something of interest to {offer}." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "A {fire bug}? Those are needed for {sugar cane} harvesting. Help yourself." })
keywordHandler:addKeyword({ "fire bug" }, StdModule.say, { npcHandler = npcHandler, text = "A {fire bug}? Those are needed for {sugar cane} harvesting. I guess I could {sell} one to you for 100 gold - are you interested?" })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "fire bug", clientId = 5467, buy = 100 },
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
