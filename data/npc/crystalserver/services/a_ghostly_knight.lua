local internalNpcName = "A Ghostly Knight"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 134,
	lookHead = 0,
	lookBody = 66,
	lookLegs = 0,
	lookFeet = 66,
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
npcHandler:setMessage(MESSAGE_GREET, "{Failed}. I have ... {failed}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Loneliness ... again.")
keywordHandler:addKeyword({ "failed" }, StdModule.say, { npcHandler = npcHandler, text = "The {pits}. We have sealed the {pits}. We have {concealed} the way." })
keywordHandler:addKeyword({ "pits" }, StdModule.say, { npcHandler = npcHandler, text = "The {pits}. We have sealed the {pits}. We have {concealed} the way." })
keywordHandler:addKeyword({ "nightmare" }, StdModule.say, { npcHandler = npcHandler, text = "The {pits}. We have sealed the {pits}. We have {concealed} the way." })
keywordHandler:addKeyword({ "concealed" }, StdModule.say, { npcHandler = npcHandler, text = "I cannot ... tell you. I died ... long ago ... But I still remember my {duties}." })
keywordHandler:addKeyword({ "duties" }, StdModule.say, { npcHandler = npcHandler, text = "My {duties} are the only thing death had left me. I have no remembrance of my mortal days ... perhaps with one {exception}." })
keywordHandler:addKeyword({ "dead" }, StdModule.say, { npcHandler = npcHandler, text = "My {duties} are the only thing death had left me. I have no remembrance of my mortal days ... perhaps with one {exception}." })
keywordHandler:addKeyword({ "exception" }, StdModule.say, { npcHandler = npcHandler, text = "I remember there used to be something I liked. {Grapes}! Delicious juicy {grapes}! What a joy it is to even remember." })
keywordHandler:addKeyword({ "grapes" }, StdModule.say, { npcHandler = npcHandler, text = "You would not have some {grapes} for me, would you?" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
