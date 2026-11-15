local internalNpcName = "Dronk"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 9,
	lookBody = 85,
	lookLegs = 9,
	lookFeet = 85,
	lookAddons = 1,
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
npcHandler:setMessage(MESSAGE_GREET, "Mh, oh? It looks like YOU WANT to {help}, well then...?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Ah by any chance, did you see... ah nothing, bye then.")
keywordHandler:addKeyword({ "black gold" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarfs} need {coal} for all kind of things, most prominently for blacksmithing. So {coal} is always rare but we need it to run that {machine} over there." })
keywordHandler:addKeyword({ "coal" }, StdModule.say, { npcHandler = npcHandler, text = "I hope you are willing to donate some {black gold} so we can get that {pump} pumping." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "If it weren't for us {dwarfs}, the world would have already been overrun by monsters of all kinds." })
keywordHandler:addKeyword({ "groam" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Well, {Groam} is a friend. {Groam} and I already had that pestering {pool} all drained, but that didn't last long. SUDDENLY, we heard {voices} from down there, {VOICES} my friend. ...",
		"We didn't know what to do, so we started searching the mud. AND THEN, I had that sudden urge to just leave that place. ...",
		"{PROBLEM} IS, when I turned around to ask {Groam} about it, he just said something about an entrance and then he disappeared. ...",
		"So my buddy already went down there, but he did not return. Eventually the water came back and the {voices} stopped.",
	},
})
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "I think {humans} are a bit whimsical but mostly they are alright." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The city is a marvel to behold and unconquered in centuries!" })
keywordHandler:addKeyword({ "machine" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I don't understand the {technomancers} magic completely, but using {coal} on one of the three {pumps} down here will drain the water in the {pool} at the end of the {tunnel}. ...",
		"{PROBLEM} IS, when the water is drained, something seems to 'awake'. ...",
		"Hey stop looking like that, I know it's true, I don't make this up. I HEARD THEM. Alright, I heard them.",
	},
})
keywordHandler:addKeyword({ "pump" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I don't understand the {technomancers} magic completely, but using {coal} on one of the three {pumps} down here will drain the water in the {pool} at the end of the {tunnel}. ...",
		"{PROBLEM} IS, when the water is drained, something seems to 'awake'. ...",
		"Hey stop looking like that, I know it's true, I don't make this up. I HEARD THEM. Alright, I heard them.",
	},
})
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Dronk Coaljuggler, Son of Fire, from the Savage Axes fellowship." })
keywordHandler:addKeyword({ "pool" }, StdModule.say, { npcHandler = npcHandler, text = "Somehow the water of the {pool} will return after some time, I don't know why. Maybe it has to do with 'something' down there. It makes the water rise... ah I don't know. I just want my buddy {Groam} to be ok." })
keywordHandler:addKeyword({ "problem" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"As you might have noticed, the {tunnel} here is filled with water. We got the {machines} from the {technomancers} to {pump} the water out but our resources on {coals} are quite thin. ...",
		"Most {coal} is used for blacksmithing and something as unimportant as an inaccessible {tunnel} is not deemed worthy of our {black gold} you know. ...",
		"We KNOW it is no ordinary {tunnel} system down there though but we found some kind of ruins down there. {PROBLEM} IS, we had no spare time for exploring before the water drove us out. ...",
		"Now I really would love to get the {machines} running but first we have to gather enough {coal} to make them work.",
	},
})
keywordHandler:addKeyword({ "technomancers" }, StdModule.say, { npcHandler = npcHandler, text = "Spooky guys but they have their use, as you can see when looking at that {machine} over there." })
keywordHandler:addKeyword({ "tunnel" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The rotworm driven {tunnels} have to be reworked by dwarven miners before we can use them safely. They seem a bit erratic to the untrained eye but the worms are trained to dig towards the richest deposits of ore. ...",
		"So our {tunnels} are exceptionally safe but sometimes even we run into {problems}.",
	},
})
keywordHandler:addKeyword({ "voice" }, StdModule.say, { npcHandler = npcHandler, text = "Well, they are clearly... hey, wait - stop looking like that. They are there, they are talking to me. Surely you must hear them, too... clearly now... just now... or not?!" })
keywordHandler:addKeyword({ "help" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I'm responsible to oversee the security and integrity of the mine {tunnels}. ...",
		"Ah right, and you can {help} me out here if you want. {PROBLEM} IS, you probably don't even know what you are doing here. ...",
		"See the {pumps} there? And the {pool} of water over there?",
	},
})
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I'm responsible to oversee the security and integrity of the mine {tunnels}. ...",
		"Ah right, and you can {help} me out here if you want. {PROBLEM} IS, you probably don't even know what you are doing here. ...",
		"See the {pumps} there? And the {pool} of water over there?",
	},
})

-- npcType registering the npcConfig table
npcType:register(npcConfig)
