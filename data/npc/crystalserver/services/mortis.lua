local internalNpcName = "Mortis"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 289,
	lookHead = 38,
	lookBody = 19,
	lookLegs = 21,
	lookFeet = 20,
	lookAddons = 2,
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
npcHandler:setMessage(MESSAGE_GREET, "Yes yes, hello there. Praise and all.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye.")
keywordHandler:addKeyword({ "inquisition" }, StdModule.say, { npcHandler = npcHandler, text = "We all have our reasons to fight. The {gods}, justice, revenge or just to do the right thing. Regardless what the reasons are, the enemies are all the same: heretics, cultists and servants of the lords of evil." })
keywordHandler:addKeyword({ "henricus" }, StdModule.say, { npcHandler = npcHandler, text = "He is competent, pious and to the point. Just the man we need in dire times like this." })
keywordHandler:addKeyword({ "isle" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Look around you, it's a fiendish wasteland. There's nothing to it. And I am repairing the very pathway that will lead even deeper into its tainted heart. ...",
		"Yet, if it is of use to the inqusition, I will not complain. There IS a {demonic} presence here that needs to be purged after all.",
	},
})
keywordHandler:addKeyword({ "demonic" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"There are vile creatures roaming these lands. We are currently under attack from all sorts of critters while working on this {bridge}. ...",
		"I believe Sandomo has named them 'Frazzlemaw'. They seem to feast not only on us but on everything we add to the {bridge}! ...",
		"Mortar? A sweet treat to them. Stone and bricks? One giant bite. Wooden planks? Gone in an instant. ...",
		"I, however, need mortar to maintain this {bridge}. If we want to sustain this giant traverse, the only way is by using stone, chalk and {gravel}.",
	},
})
keywordHandler:addKeyword({ "bridge" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"There are vile creatures roaming these lands. We are currently under attack from all sorts of critters while working on this {bridge}. ...",
		"I believe Sandomo has named them 'Frazzlemaw'. They seem to feast not only on us but on everything we add to the {bridge}! ...",
	},
})
keywordHandler:addKeyword({ "mortar, chalk" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Mortar consists of chalk and {gravel}. Mix those ingredients with water and you will get a fine building material. ...",
		"There are enough stones for me around here, but I also need mortar to repair the {bridge}. If Sandomo says I shall repair this {bridge}, I shall. But I cannot fight these fiends and do repair work at the same time. ...",
		"Well, now you know my dilemma, feel free to help me out. Mix some mortar and fill it into these {troughs}. Oh and... Sandomo will {pay} you, I guess.",
	},
})
keywordHandler:addKeyword({ "gravel" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Mortar consists of chalk and {gravel}. Mix those ingredients with water and you will get a fine building material. ...",
		"There are enough stones for me around here, but I also need mortar to repair the {bridge}. If Sandomo says I shall repair this {bridge}, I shall. But I cannot fight these fiends and do repair work at the same time. ...",
		"Well, now you know my dilemma, feel free to help me out. Mix some mortar and fill it into these {troughs}. Oh and... Sandomo will {pay} you, I guess.",
	},
})
keywordHandler:addKeyword({ "troughs" }, StdModule.say, { npcHandler = npcHandler, text = "Once you have mixed mortar by adding water to a {bucket} of {gravel} and chalk, fill the mix into one of the {troughs} over there." })
keywordHandler:addKeyword({ "bucket" }, StdModule.say, { npcHandler = npcHandler, text = "You will need a {bucket} to fill the water, {gravel} or chalk into. You can get one down at the outpost from brother Maun." })
keywordHandler:addKeyword({ "pay" }, StdModule.say, { npcHandler = npcHandler, text = "I know we brothers all do this for the {inquisition}, the {gods} and all that but... I know this is dangerous work. Talk to Sandomo and I am sure he can offer some kind of reward." })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, text = "The {gods} of good are our light in the darkness. We owe them to fight this battle." })
keywordHandler:addKeyword({ "dream" }, StdModule.say, { npcHandler = npcHandler, text = "This is a bizarre place and {dreams} are almost like living things here." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
