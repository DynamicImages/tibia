local internalNpcName = "Hexel"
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
	lookHead = 97,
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
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the overseer of the new glooth {plant} of course" })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "{Rathleton} hasn't yet reached its full potential but our new {plant} will change that." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, text = "Specifics are classified and only comprehensible by a glooth expert anyway but suffice to say that this {plant} will revolutionize the way {Rathleton} is supplied and lead us to all new heights in civilisation." })
keywordHandler:addKeyword({ "magistrate" }, StdModule.say, { npcHandler = npcHandler, text = "I'm certain after my work on the {plant} a position in the {magistrate} is the inevitable next stepping stone in my career." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, text = "It's a shame we can do that little to stop those brutes. In their envy they try to destroy our greatest accomplishment in history." })
keywordHandler:addKeyword({ "stories" }, StdModule.say, { npcHandler = npcHandler, text = "I don't think I have to discuss some stupid rumours with you. We both have more important things to do with our time." })
keywordHandler:addKeyword({ "maxxen" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Maxxen} was a mediocre scientist at best. Sure he had a lucky hand in creating the walkers but that's it. He went mad and was killed by his own creations. ...",
		"Still many of his malfunctioning walkers escaped and are still troubling us after all those years.",
	},
})
keywordHandler:addKeyword({ "captain caveworm" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, come on, I'm a man of science and don't believe in superstitious nonsense." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
