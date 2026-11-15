local internalNpcName = "Elbert"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 153,
	lookHead = 58,
	lookBody = 119,
	lookLegs = 120,
	lookFeet = 121,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Greetings. Excuse me but I don't have the {time} for useless conversation. I have a lot of work and unfortunately also som")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I oversee the {glooth} pumping stations down here. Formerly I was the laboratory assistant to {Georgia Rainbird}, but her research work ... how might I phrase it? It is in abeyance at the moment." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's exactly 3:38 pm." })
keywordHandler:addKeyword({ "trouble" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"There is a band of thieves who bully the tunnels near the factory far too long. Even worse, they have stolen some important objects. ...",
		"On the one hand there were some special gauges I calibrated for {Georgia Rainbird}. She surely needed them for some important purpose. Further they have stolen a vast amount of ammunition for new {glooth}-based weapons, so called {glooth} ejectors. ...",
		"This ammunition consists of {glooth}-filled supply capsules. Would you help me and try to bring them back?",
	},
})
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "I'm very happy that you agreed to help me." })
keywordHandler:addKeyword({ "georgia rainbird" }, StdModule.say, { npcHandler = npcHandler, text = "She is a very gifted scientist, researching the potential but also the {risks} of the {glooth}. Unfortunately she recently had an accident and received a severe injury that interferes with her work." })
keywordHandler:addKeyword({ "risks" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, in these caves it seems to change in a strange way. This mutation has negative side effects. Ask {Georgia Rainbird}, she can tell you more." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "This is a slimy substance which is produced by the {glooth} worms. It was a driving force for the progress in Rathleton. A substance that has great potential but also carries some {risks}." })
keywordHandler:addKeyword({ "statues" }, StdModule.say, { npcHandler = npcHandler, text = "I'm sorry, I know nothing about any {statues}." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
