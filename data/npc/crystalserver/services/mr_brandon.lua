local internalNpcName = "Mr Brandon"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 311,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "<grumble> Maybe I should rearrange some warm {currents} to get rid of this horrible fog." },
	{ text = "All these treasures I cannot reach... what a pity." },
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I, er, am some kind of {ferryman} to the bottom of the sea. Warden of the sea {currents}. But I really don't like to go {back} down there. <swallows hard> You can go on your own, you know. I mean, if you got a {mission} or so." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Well, I have to hand it to you, friend, you certainly know how to steer clear of ill winds! <sigh> If only I'd been that clever. ...",
		"Well, all's well that ends well - for you, at least. I'll just serve my sentence for the next couple of hundred years I guess. See you around!",
	},
})
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Technically, I am Wilbur Fortescue Brandon, but that doesn't mean much {now}." })
keywordHandler:addKeyword({ "now" }, StdModule.say, { npcHandler = npcHandler, text = "After what I have seen, there is no going {back}. They'll haunt me and everyone here. I have to stand {guard}!" })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "I... I can't {tell} you." })
keywordHandler:addKeyword({ "tell" }, StdModule.say, { npcHandler = npcHandler, text = "No, really! You would not {believe} me anyway." })
keywordHandler:addKeyword({ "believe" }, StdModule.say, { npcHandler = npcHandler, text = "That's what you say {now}, but I know you won't {believe} me. It is simply too {monstrous}." })
keywordHandler:addKeyword({ "monstrous" }, StdModule.say, { npcHandler = npcHandler, text = "I have been deep, deep down below. I have seen {them}." })
keywordHandler:addKeyword({ "them" }, StdModule.say, { npcHandler = npcHandler, text = "I can't say their {name} or they'll {come} for me. And if they {come} for me, they will {come} for the city, too. I cannot let that happen." })
keywordHandler:addKeyword({ "come" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I entered their lair and took some ... {things}. I should not have done that, but I did. And they awoke. They came after me.... I fled. ...",
		"The mist closed around me like a choking fist. I remember the high sea, rolling and roaring and then - pain. Blackness. When I woke up, I was here. Home.",
	},
})
keywordHandler:addKeyword({ "things" }, StdModule.say, { npcHandler = npcHandler, text = "I couldn't help it! We are poor, you know! I thought they'd fetch a good price if I sold {them} to the jeweller. <sigh> But I think they are cursed. They should be brought {back} where they came from." })
keywordHandler:addKeyword({ "back" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"On the bottom of the ocean, there are sunken treasures and strange sites between the reefs. Wrecked ships lie there ... lost cities, drowned temples. ...",
		"When I was there, I saw these {things}, gleaming like lost jewels upon ancient altars. I thought, what use are they to the drowned? So I took {them}. But then, They awoke and hunted me. I fled in panic. ...",
		"But I couldn't let go of the strange {things} I found. The gold, the nacre... it was so beautiful! Those others... They howled behind me. ...",
		"I went wild with fear and swam for my life, dropping the cursed gold. They grabbed me... They roared with anger, and pulled at me with a hundred cold and slimy tentacles, snatching at me. They tore off my wedding ring. Then I escaped. ...",
		"{Now}, I am doomed. Stranded between life and death for a bleak eternity. <sigh>",
	},
})
keywordHandler:addKeyword({ "ghost" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Who, me? Don't be ridiculous. I have had some incredible luck coming {back} from the depth of the sea, but - I was only underwater - for... a... short... time... ...",
		"... I... I guess it must be true - the pain... I remember the pain... and ... this blackness... And waking up feeling... strange. But the pain in the chest had gone. ...",
		"Please, do me a favour... Don't {tell} {Roswitha} that I am... a... a {ghost}. There. I've said it. I want her to be happy again, and to forget me.",
	},
})
keywordHandler:addKeyword({ "dead" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Who, me? Don't be ridiculous. I have had some incredible luck coming {back} from the depth of the sea, but - I was only underwater - for... a... short... time... ...",
		"... I... I guess it must be true - the pain... I remember the pain... and ... this blackness... And waking up feeling... strange. But the pain in the chest had gone. ...",
		"Please, do me a favour... Don't {tell} {Roswitha} that I am... a... a {ghost}. There. I've said it. I want her to be happy again, and to forget me.",
	},
})
keywordHandler:addKeyword({ "roswitha" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, my beloved wife. Quick temper and a warm smile. How I miss her cooking." })
keywordHandler:addKeyword({ "ferryman" }, StdModule.say, { npcHandler = npcHandler, text = "It was an offer I could not refuse. Indeed, it was not really an offer, more like an order. So {now} I have to steer the sea {currents} according to the wishes of... {Them}." })
keywordHandler:addKeyword({ "currents" }, StdModule.say, { npcHandler = npcHandler, text = "Well, maelstroms, vortices, {currents}... I can steer {them}, a little at least. Enough to send ships or people to the bottom of the sea. Or dredge something up from the bottom of the sea. Unless it's not otherwise {protected}." })
keywordHandler:addKeyword({ "protected" }, StdModule.say, { npcHandler = npcHandler, text = "Er, well, there are some kind of forces, or powers, down there and they have their own kind of guardian, who's not always inclined to see my point of view, if you see what I mean." })
keywordHandler:addKeyword({ "serpent" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I pick some {things} up... The Guardian spoke of it to me too, once. Not sure I'd want to meet that Fire-Feathered {Serpent} once it's fully awake." })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
