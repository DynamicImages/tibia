local internalNpcName = "Hamilton"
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
	lookHead = 22,
	lookBody = 36,
	lookLegs = 116,
	lookFeet = 95,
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
npcHandler:setMessage(MESSAGE_GREET, "Uhh, rather don't {talk} to me, it'll get me into trouble.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Long live the {governor}... or so.")
keywordHandler:addKeyword({ "distillery" }, StdModule.say, { npcHandler = npcHandler, text = "There's a large {distillery} in the south of {Liberty Bay}. As we speak, {Liberty Bay}'s rum is starting to become famous all over Tibia." })
keywordHandler:addKeyword({ "fire bug" }, StdModule.say, { npcHandler = npcHandler, text = "You don't know what a {fire bug} is? It's a little magical insect setting everything on fire that it touches. Strange and somewhat dangerous creature, but very useful." })
keywordHandler:addKeyword({ "free town" }, StdModule.say, { npcHandler = npcHandler, text = "You mean {Summerhaven}? That was our town originally located where {Liberty Bay} is now." })
keywordHandler:addKeyword({ "governor" }, StdModule.say, { npcHandler = npcHandler, text = "Sometimes I wonder if that man has any idea what's going on behind his back. Even the {slum} people know." })
keywordHandler:addKeyword({ "harvest" }, StdModule.say, { npcHandler = npcHandler, text = "To {harvest} {sugar cane} first the useless {leaves} have to be burnt away. The remaining stalks are cut and brought into the {distillery}." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "Wow, been ages since someone asked me that. My back is usually aching and inhaling all this smoke is not actually healthy either, but I guess I could be worse." })
keywordHandler:addKeyword({ "leaves" }, StdModule.say, { npcHandler = npcHandler, text = "Oh no, you can't use a normal torch to {burn} these {leaves}. It's more efficient to use a {fire bug}." })
keywordHandler:addKeyword({ "burn" }, StdModule.say, { npcHandler = npcHandler, text = "Oh no, you can't use a normal torch to {burn} these {leaves}. It's more efficient to use a {fire bug}." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "Such irony to have a city called {Liberty Bay} built on the ruins of a {free town}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Hamilton. It's really sad that you sort of lose your identity as a harvester. Same work, same dress code." })
keywordHandler:addKeyword({ "random word" }, StdModule.say, { npcHandler = npcHandler, text = "Please, I really gotta work and don't have time for smalltalk." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry mate, not allowed to {sell} you anything. The {sugar cane} I {harvest} and the rum I distill are property of {Liberty Bay}." })
keywordHandler:addKeyword({ "slum" }, StdModule.say, { npcHandler = npcHandler, text = "Just because we're poor and forced to live in shanties that doesn't mean we have lost our pride. I prefer this life to being a rich pig living on the back of others." })
keywordHandler:addKeyword({ "sugar cane" }, StdModule.say, { npcHandler = npcHandler, text = "{Sugar cane} is what made {Vandura} rich... or at least the people claiming it for themselves." })
keywordHandler:addKeyword({ "summerhaven" }, StdModule.say, { npcHandler = npcHandler, text = "Ahh... I miss it." })
keywordHandler:addKeyword({ "talk" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well... as you can see I {harvest} {sugar cane}. Not as if I ever wanted to be one. It's all due to the {war}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well... as you can see I {harvest} {sugar cane}. Not as if I ever wanted to be one. It's all due to the {war}." })
keywordHandler:addKeyword({ "vandura" }, StdModule.say, { npcHandler = npcHandler, text = "The {name} of this island." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais}, {Venore}... all the same. Greedy for power and wealth." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais}, {Venore}... all the same. Greedy for power and wealth." })
keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, text = "That's a long story. There was a time when {Vandura} used to be free and {Liberty Bay} didn't even exist. I fought in the {war} for {Vandura}, but we had no chance against the united power of {Thais} and {Venore}." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
