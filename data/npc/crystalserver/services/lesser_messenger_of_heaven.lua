local internalNpcName = "Messenger of Heaven"
local npcType = Game.createNpcType("Lesser Messenger of Heaven")
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 714,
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

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Be greeted mortal! Be on {guard}, dire times are at hand.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell!")
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "{Malignant} {forces} from beyond our {world} are rampaging through {reality} and threatening {existence} itself." })
keywordHandler:addKeyword({ "malignant" }, StdModule.say, { npcHandler = npcHandler, text = "{Forces} beyond our {comprehension} are tearing on our {world}. It is their intention to unmake {reality}. What we see here is only a symptom of an illness that has befallen {existence}." })
keywordHandler:addKeyword({ "reality" }, StdModule.say, { npcHandler = npcHandler, text = "Everything you see and experience is only a small part of {reality}. Most of it is beyond your grasp and {comprehension}. The invisible and more fragile parts of {reality} are the ones that suffer most right now." })
keywordHandler:addKeyword({ "existence" }, StdModule.say, { npcHandler = npcHandler, text = "The boundaries have been weakened and destructive {forces} are pouring into our realm. The {vortex} that you see is only one of many and it is slowly weakening our {world}." })
keywordHandler:addKeyword({ "comprehension" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"An unspeakable thing that was not meant to be and that lurked in a place that does not exist has been foolishly allowed into our {world}. ...",
		"What you see here is only the fallout of its worming its way into {existence} and yet, the thing is that unfathomable that the process is tearing the {world} apart.",
	},
})
keywordHandler:addKeyword({ "world" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Each incursion is hurting the {world}, eating away its strength. But creation is strong and can {heal} and recover over time. ...",
		"Yet you will have to weaken the incursions as much as you can to give the {world} the needed time to {heal}.",
	},
})
keywordHandler:addKeyword({ "vortex" }, StdModule.say, { npcHandler = npcHandler, text = "The {vortex} is actually a wound. The devouring nothing lies beyond. Only by destroying the {minions} from beyond and entering the {vortex}, the dreadful {force} behind it all might be stopped." })
keywordHandler:addKeyword({ "heal" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Healing takes time and strength. The lesser the damage caused by the incursions, the lesser time and strength is needed to {heal}. ...",
		"Eventually, though, the {world} will succumb to its wounds unless the potency of the incursions can be weakened {significantly}.",
	},
})
keywordHandler:addKeyword({ "significantly" }, StdModule.say, { npcHandler = npcHandler, text = "Only by entering the {Heart} of Destruction and by challenging the {devourer} of the {worlds}, the incursions can be weakened. But that is for another to reveal." })
keywordHandler:addKeyword({ "heart" }, StdModule.say, { npcHandler = npcHandler, text = "It's not for me to discuss this." })
keywordHandler:addKeyword({ "devourer" }, StdModule.say, { npcHandler = npcHandler, text = "It's not for me to discuss this." })
keywordHandler:addKeyword({ "force" }, StdModule.say, { npcHandler = npcHandler, text = "The dreadful knowledge will taint your soul soon enough. For now, it is sufficient to say it is an enemy of life and {existence}." })
keywordHandler:addKeyword({ "minions" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"This {vortex} is only a minor incursion. To truly challenge the powers from beyond, you'll have to enter a more threatening incursion. ...",
		"Still, your help is valuable. We can't allow such incursion to occur without resistance. ...",
		"By entering the {vortex} and slaying the creatures there, you'll reduce the toll it takes from {reality}.",
	},
})

-- npcType registering the npcConfig table
npcType:register(npcConfig)
