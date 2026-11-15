local internalNpcName = "Hemor, the guard"
local npcType = Game.createNpcType("Heavenly Messenger")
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, mortal heroes! I am a {messenger} of the heavenly forces.")
keywordHandler:addKeyword({ "messenger" }, StdModule.say, { npcHandler = npcHandler, text = "I am the bearer of {dire} news indeed." })
keywordHandler:addKeyword({ "dire" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The place that does not exist, the realm beyond which is not, has threatened creation since the dawn of time. ...",
		"The foolishly proud Yalahari brought upon us the first incursion but the madness fed on itself and could be contained. But now, the inevitable has happened, and the walls have fallen. ...",
		"That which is not, has become that which never should be. Destruction is leaking into our world and we will all feel its dreadful hand in the future. ...",
		"Though Ferumbras could be stopped, his madness allowed the not-existent to get hold of our world once and for all. ...",
		"The {rift} cannot be closed and will only widen with time. The forces from beyond will spread and grow. Each of us will encounter and fight them soon enough. ...",
		"They will work to further the incursion, to undo more of the world and spread their power. ...",
		"They will prepare for the full arrival of their master and one day he will come for all of us, for we are what he hates, we all are alive, existence and possibilities and he is the negation of all of that. ...",
		"We must prepare and gain as much time as we can. We need to gather all strength, forces and knowledge to be prepared for that what is to come. ...",
		"Go and spread the word, for the time has come to forge alliances and claim old debts. Gather your friends and prepare yourself. The worst is yet to come.",
	},
})
keywordHandler:addKeyword({ "rift" }, StdModule.say, { npcHandler = npcHandler, text = "It seems that in fighting so close to the {rift} to beyond, you acquired a new outfit! What a strange occurrence indeed." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
