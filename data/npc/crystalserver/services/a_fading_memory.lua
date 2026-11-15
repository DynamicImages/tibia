local internalNpcName = "A Fading Memory"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 138,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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

npcHandler:setMessage(MESSAGE_GREET, "Oh...")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "... it was {Kala}... a long time ago..." })
keywordHandler:addKeyword({ "kala" }, StdModule.say, { npcHandler = npcHandler, text = "... my {name}..." })
keywordHandler:addKeyword({ "arthei" }, StdModule.say, { npcHandler = npcHandler, text = "... shhh..." })
keywordHandler:addKeyword({ "boreth" }, StdModule.say, { npcHandler = npcHandler, text = "... he had a heart for all living things..." })
keywordHandler:addKeyword({ "lersatio" }, StdModule.say, { npcHandler = npcHandler, text = "... his vanity killed him..." })
keywordHandler:addKeyword({ "marziel" }, StdModule.say, { npcHandler = npcHandler, text = "... he was a good person..." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
