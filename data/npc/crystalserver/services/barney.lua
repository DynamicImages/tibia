local internalNpcName = "Barney"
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
	lookHead = 20,
	lookBody = 39,
	lookLegs = 115,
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
npcHandler:setMessage(MESSAGE_GREET, "Hello, but would you be so kind not to {dig} here, |PLAYERNAME|? This is my {spot}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yes, yes, bye already.")
keywordHandler:addKeyword({ "cursed" }, StdModule.say, { npcHandler = npcHandler, text = "Listen, mate, the sun is shining, the sky is blue, and I really don't feel like talking about curses and ghosts." })
keywordHandler:addKeyword({ "dig" }, StdModule.say, { npcHandler = npcHandler, text = "Yep, no {treasure} without digging. That's how it has always been and always will be." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "Except for the tavern I haven't seen much of {Liberty Bay}. I leave early and return late, life as a {treasure} hunter is hard." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Barney." })
keywordHandler:addKeyword({ "pirate" }, StdModule.say, { npcHandler = npcHandler, text = "They say that a bunch of {cursed} undead {pirates} roam this island sometimes. Spooky, isn't it?" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Do I look like a merchant? If you need anything, check out the huts at the northern coast." })
keywordHandler:addKeyword({ "shovel" }, StdModule.say, { npcHandler = npcHandler, text = "I think they are selling {shovels} here. However, I rather bring my own lucky {shovel}." })
keywordHandler:addKeyword({ "spot" }, StdModule.say, { npcHandler = npcHandler, text = "This island is famous for its hidden {treasures}. I haven't found anything yet, but I'm sure something must be here." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, text = "This island is famous for its hidden {treasures}. I haven't found anything yet, but I'm sure something must be here." })
keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know anything about a {war}." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
