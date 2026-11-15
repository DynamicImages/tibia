local internalNpcName = "Bradford"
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
	lookHead = 38,
	lookBody = 93,
	lookLegs = 82,
	lookFeet = 116,
	lookAddons = 2,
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, {traveller} |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, |PLAYERNAME|.")
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "In {Carlin} the arts are held in high value. I'd love to visit that city one day. If I only wouldn't get seasick that easily." })
keywordHandler:addKeyword({ "charlotta" }, StdModule.say, { npcHandler = npcHandler, text = "{Charlotta} is a healer who is knowledgeable about herbs and such. She's done many good things for the society." })
keywordHandler:addKeyword({ "chondur" }, StdModule.say, { npcHandler = npcHandler, text = "{Chondur} is some reclusive sage that lives, hidden from disturbing people, on some remote but beautiful isle." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know anything specific about some {cult}. Of course I heard rumours that there actually is some {cult} but I don't know if it is true or what that {cult} is all about." })
keywordHandler:addKeyword({ "eleonore" }, StdModule.say, { npcHandler = npcHandler, text = "*Sighs* What a beauty. But out of reach for a common man like me. She inspired me to a few love {songs} and poems though <blushes>." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "The legends about this weapon are by far older than our settlement. So I doubt that anyone will find a clue about its whereabouts here." })
keywordHandler:addKeyword({ "explorer society" }, StdModule.say, { npcHandler = npcHandler, text = "I'd love to explore and travel on my own. Sadly I get seasick as soon as I set a foot on a plank. *sighs* It must be wonderful to see the wonders of the world. Just imagine, every day would be a new adventure." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Once {Ferumbras} was the most powerful sorcerer in the known lands. He was in liege with the powers of evil and darkness. Rumour has it that he is so evil that not even hell can keep him captive after his death ...",
		"So he escapes now and then to the world of the living to wreak havoc once again.",
	},
})
keywordHandler:addKeyword({ "governor" }, StdModule.say, { npcHandler = npcHandler, text = "I don't understand much about politics but it must be an enormous responsibility to rule such a growing community like ours. It must be marvellous to see things evolving and growing on account of plans you made and decisions you took." })
keywordHandler:addKeyword({ "isolde" }, StdModule.say, { npcHandler = npcHandler, text = "{Isolde}'s beauty is second only to that of the {governor}'s daughter {Eleonore}. Although I think she's a bit melancholic most of the time, the knight {Tristan} has lost his heart to her." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a bard and entertain the sailors and {travellers} here with my {songs}." })
keywordHandler:addKeyword({ "traveller" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a bard and entertain the sailors and {travellers} here with my {songs}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "I only wish the {king} would visit us here one day. It must be great to see his majesty and all of his wealth and power with your own eyes." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "It's such a lovely city. Of course, everybody likes his home best, but it is hard to believe any other city could have that much charm." })
keywordHandler:addKeyword({ "loveless" }, StdModule.say, { npcHandler = npcHandler, text = "He is a wealthy tradesman from {Venore}. If you have seen the precious furniture of his villa, you begin to wonder how rich and marvellous {Venore} must be." })
keywordHandler:addKeyword({ "theodore" }, StdModule.say, { npcHandler = npcHandler, text = "He is a wealthy tradesman from {Venore}. If you have seen the precious furniture of his villa, you begin to wonder how rich and marvellous {Venore} must be." })
keywordHandler:addKeyword({ "natives" }, StdModule.say, { npcHandler = npcHandler, text = "Some people call the families of the first settlers {natives}. I hope these artificial boundaries will vanish one day." })
keywordHandler:addKeyword({ "pirate" }, StdModule.say, { npcHandler = npcHandler, text = "{Pirates} live a life of freedom. Roaming the seas at it pleases them. Having a live of thrill, adventure and exploration." })
keywordHandler:addKeyword({ "plantations" }, StdModule.say, { npcHandler = npcHandler, text = "The workers created their own kind of music. It's a bit strange but lovely nonetheless." })
keywordHandler:addKeyword({ "quara" }, StdModule.say, { npcHandler = npcHandler, text = "These murderous fishmen are the curse of {Liberty Bay}. They seem to raid us with the only purpose to murder and to scare us." })
keywordHandler:addKeyword({ "raymond striker" }, StdModule.say, { npcHandler = npcHandler, text = "{Raymond Striker} is the epitome of a {pirate}. Handsome and daring, leading his crew with cunning and bravery from adventure to adventure." })
keywordHandler:addKeyword({ "rum" }, StdModule.say, { npcHandler = npcHandler, text = "A little {rum} now and then greases the throat and gives your voice the right timbre." })
keywordHandler:addKeyword({ "sugar" }, StdModule.say, { npcHandler = npcHandler, text = "{Sugar} is as sweet as the kiss of a woman." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais} is the centre of a huge kingdom. As such it must be marvellous and filled with wonders and people from all over the world." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, text = "Hmmm, I'm just not in the mood to talk about {treasures} right now." })
keywordHandler:addKeyword({ "tristan" }, StdModule.say, { npcHandler = npcHandler, text = "He is a young and friendly knight. He's quite competent in the arts of war and trains aspiring knights." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "I heard {Venore} was built completely in a swamp. It must be a great sight indeed to see that strange city with your own eyes." })
keywordHandler:addKeyword({ "voodoo" }, StdModule.say, { npcHandler = npcHandler, text = "That's some sort of dark magic that evil witches and necromancers command." })
keywordHandler:addKeyword({ "wyrmslicer" }, StdModule.say, { npcHandler = npcHandler, text = "He is a hero of the Thaian army, a seasoned fighter and a great tactician. He is an idol for his men and inspires their courage." })
keywordHandler:addKeyword({ "song" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want me to sing a {song}?" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
