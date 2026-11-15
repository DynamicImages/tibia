local internalNpcName = "Jossel"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 104,
	lookBody = 104,
	lookLegs = 104,
	lookFeet = 104,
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, I advise you to stay inside the plant unless you feel prepared to face the {danger} outside!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")
keywordHandler:addKeyword({ "danger" }, StdModule.say, { npcHandler = npcHandler, text = "The minotaurs try to breach our defences. They employ several dirty {tricks} to do so, but the greatest threat comes from their {wallbreaker}." })
keywordHandler:addKeyword({ "wallbreaker" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {wallbreakers} are beasts that they have bred as living siege weapons. How they manage to do that is an enigma to us but it seems at least they have only a very limited number of them at disposal and they don't get along too well with each other. ...",
		"So in each of their attacks they will also employ one {wallbreaker}. {Wallbreakers} are slow and single minded bound to reach our plant. If they reach it, they'll breach it and this will result in an explosion. ...",
		"The {wallbreakers} have to be stopped at any cost before they reach the plant!",
	},
})
keywordHandler:addKeyword({ "tricks" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"They use mystic totems to heal their warriors. Unless the totems are destroyed, it is hard to finish their soldiers, so focus on the totems first. ...",
		"Then there are the minotaurs that they pumped full with some {potions} that they create with stolen glooth.",
	},
})
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"In their glooth empowered state, they are next to unstoppable. Luckily we learned from previous attacks and our scientists installed several glooth extractors on the field. ...",
		"When you manage to lure one of the powered minotaurs over an extractor, it will nullify the glooth effect and the beast should become easy to handle.",
	},
})

-- npcType registering the npcConfig table
npcType:register(npcConfig)
