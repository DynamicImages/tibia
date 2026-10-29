local internalNpcName = "Humnog, the guard"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 70,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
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
npcHandler:setMessage(MESSAGE_GREET, "MIND YOUR MANNERS, FOREIGNER! To address the emperor greet with his title!")
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE EMPEROR!")
keywordHandler:addKeyword({ "hail emperor" }, StdModule.say, { npcHandler = npcHandler, text = "HAIL TO THE EMPEROR!" })
keywordHandler:addKeyword({ "hello emperor" }, StdModule.say, { npcHandler = npcHandler, text = "HAIL TO THE EMPEROR!" })
keywordHandler:addKeyword({ "salutations emperor" }, StdModule.say, { npcHandler = npcHandler, text = "HAIL TO THE EMPEROR!" })
keywordHandler:addKeyword({ "fuck" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "ass" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "idiot" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "stupid" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "homophobic word" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "tyrant" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "lunatic" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })
keywordHandler:addKeyword({ "shit" }, StdModule.say, { npcHandler = npcHandler, text = "How dare you!" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
