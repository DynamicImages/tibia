local internalNpcName = "Ferryman Kamil"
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
	lookHead = 0,
	lookBody = 71,
	lookLegs = 76,
	lookFeet = 115,
	lookAddons = 3,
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

-- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
local travelNode = keywordHandler:addKeyword({ "meluna" }, StdModule.say, { npcHandler = npcHandler, text = "You want me to transport you and your spouse to Honeymoon Island {Meluna}?" })
travelNode:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = Position(32088, 32470, 7) })
travelNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, reset = true, text = "You shouldn't miss the experience." })

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|. If you're a newly wed I'll transport you and your spouse to Honeymoon Island {Meluna} free of charge.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the Goddess of Love watch over you.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the Goddess of Love watch over you.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Leaving for {Meluna} Island soon!" },
	{ text = "Passage for newly weds only." },
}
npcType:register(npcConfig)
