local internalNpcName = "A Beautiful Girl"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 77,
	lookBody = 81,
	lookLegs = 79,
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

npcHandler:setMessage(MESSAGE_GREET, "So you have come, |PLAYERNAME|. I hoped you would not...")

npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I don't have a profane '{job}' - it is my destiny to devour evil and bring a new dawn." })
keywordHandler:addKeyword({ "help, misson" }, StdModule.say, { npcHandler = npcHandler, text = "You sound like you wish to help me. Yet I must walk this path alone - but thank you." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "You sound like you wish to help me. Yet I must walk this path alone - but thank you." })
keywordHandler:addKeyword({ "world/tibia" }, StdModule.say, { npcHandler = npcHandler, text = "I see how {corrupt} this world has become and it makes me want to cry." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} would be unspeakable for your tongue. You may call me {Devovorga} - which comes rather close." })
keywordHandler:addKeyword({ "corrupt" }, StdModule.say, { npcHandler = npcHandler, text = "What you call 'corruption' could be salvation - and what you consider 'good' is rotten to its pitch black close." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "You're welcome to join me in the pain you also helped causing." })
keywordHandler:addKeyword({ "creators" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I was created. And I'm not a mere being like {humans}, devils, demons or even gods. I'm a weapon. I'm devouring. I'm hungry. I want revenge." })
keywordHandler:addKeyword({ "devovorga" }, StdModule.say, { npcHandler = npcHandler, text = "How cute and shallow that sounds from your limited vocal chords and lips. You should have heard my enslavers pronounce it - accompanied by thunder in their voices that shook earth and sky." })
keywordHandler:addKeyword({ "trapped" }, StdModule.say, { npcHandler = npcHandler, text = "I'm {trapped} in this useless body. But I can feel it begin to change... finally..." })
keywordHandler:addKeyword({ "vengoth" }, StdModule.say, { npcHandler = npcHandler, text = "I've been waiting here for a long time. Even before this continent started turning dark." })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
