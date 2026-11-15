local internalNpcName = "Grodrik"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 96,
	lookBody = 120,
	lookLegs = 60,
	lookFeet = 116,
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
npcHandler:setMessage(MESSAGE_GREET, "Leave me in peace. I don't want to chat with humans. Got my own {worries} and {problems}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yeah, bye.")
keywordHandler:addKeyword({ "beer" }, StdModule.say, { npcHandler = npcHandler, text = "One of the things you can't have enough of." })
keywordHandler:addKeyword({ "dating" }, StdModule.say, { npcHandler = npcHandler, text = "Do I look that desperate? Stop breathing my air." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Yes! To the honour and strength of the {dwarfs}! <lifts his mug of beer>" })
keywordHandler:addKeyword({ "eclesius" }, StdModule.say, { npcHandler = npcHandler, text = "I've never heard that {name}." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "Yuck." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a smith - surprise. But dwarven smiths are so common that it's hard to find a good position nowadays." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "There aren't enough women here, if you ask me. Particularly, not enough of the kind who are interested in me." })
keywordHandler:addKeyword({ "love" }, StdModule.say, { npcHandler = npcHandler, text = "<sigh>" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Huh? What do I look like, a babysitter? Find your own {missions}, I don't have one for you." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = ": I'm Grodrik Hammertoe, son of Grimbul Hammertoe." })
keywordHandler:addKeyword({ "woman" }, StdModule.say, { npcHandler = npcHandler, text = "<sigh>" })
keywordHandler:addKeyword({ "worries" }, StdModule.say, { npcHandler = npcHandler, text = "<sigh> My current {problem} is that my {beer} is empty. Got a mug of {beer} for me?" })
keywordHandler:addKeyword({ "problem" }, StdModule.say, { npcHandler = npcHandler, text = "<sigh> My current {problem} is that my {beer} is empty. Got a mug of {beer} for me?" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
