local internalNpcName = "Klesar"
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
	lookHead = 79,
	lookBody = 0,
	lookLegs = 38,
	lookFeet = 76,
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
npcHandler:setMessage(MESSAGE_GREET, "Hi!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm one of the scientists that the {magistrate} ordered here to keep the {plant} running smoothly." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, text = "There is so much to do and so much to be learned. Every day here is an {adventure} on its own." })
keywordHandler:addKeyword({ "adventure" }, StdModule.say, { npcHandler = npcHandler, text = "I mean the scientific part and the challenges. Those constant attacks on the {plants} are more something for heroes like you." })
keywordHandler:addKeyword({ "magistrate" }, StdModule.say, { npcHandler = npcHandler, text = "They should really value science and education far more. Knowledge it the most valuable resource a city can have." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, text = "I admit I'm afraid of them. They say our gates are sure and adventurers like you would protect us - but they are so many. And they never give up." })
keywordHandler:addKeyword({ "maxxen" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"He had a brilliant mind and in my youth I was anxious to one day visit one of his classes. But there was this accident before I was grown up. ...",
		"I guess it was an accident. Something drove his newest walker models mad and they went of a rampage, killing him in the process.",
	},
})
keywordHandler:addKeyword({ "captain caveworm" }, StdModule.say, { npcHandler = npcHandler, text = "I heard he recently stopped some death priest or something like that from sinking our whole isle to the ocean floor." })
keywordHandler:addKeyword({ "stories" }, StdModule.say, { npcHandler = npcHandler, text = "People come and go. There is nothing out of the unusual bit the superstitious talk of workers." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
