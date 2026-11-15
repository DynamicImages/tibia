local internalNpcName = "Ashari"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 38,
	lookBody = 117,
	lookLegs = 117,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello, stranger! These caves must seem strange to you. I wonder what brings you here... maybe you are interested in some work? There are several {tasks} I could need a hand with.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye!")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Ashari. Mh... everything all right? You look as if it has some meaning to you? Oh sorry, I {hope} I did not offend you." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the {first voice} amongst this {community}." })
keywordHandler:addKeyword({ "first voice" }, StdModule.say, { npcHandler = npcHandler, text = "I am the leader of our people in worldly matters. I am the one who gives everyone its responsibilities and sees over our {resources}." })
keywordHandler:addKeyword({ "resources" }, StdModule.say, { npcHandler = npcHandler, text = "This world is unforgiving and barren. Little can be done about that, but those of the {second generation} left us with more than the sins of the ancestors. They also gave us a home, {hope}, and at least some meagre {resources}." })
keywordHandler:addKeyword({ "second generation" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"We do not know for how long sinners have lived and died here in the {afterworld} before some of the {second generation} saw the damnation that the deeds of the first brought upon them. ...",
		"{Second generation} might have only been true for some of them. Some might have been third of fourth generation already, who knows. ...",
		"They were free of some of the {taint} of their mothers and fathers, and saw through their lies. Saw them as the sinners that they were. ...",
		"It became clear to them and their leader Feridil that only by distancing themselves from the sinful outcasts, they could begin the long walk on the road to salvation. ...",
		"They drove off the sinners and claimed a small part of this {afterworld} for themselves. They chose a home near the entrance to the {afterworld} to make it easier for the wise of Abar Dendri to watch and ultimately judge them. ...",
		"They also made note of each new sinner, that arrived in the {afterworld}. And they marked them, so they could later tell if a petitioner who came to join them, was of {second generation} at least. ...",
		"They secured the {resources} that they needed and organised their harvest. That was how our {community} came to be.",
	},
})
keywordHandler:addKeyword({ "taint" }, StdModule.say, { npcHandler = npcHandler, text = "Larfion, our shaman, knows more about such matters. He is the guardian of our souls." })
keywordHandler:addKeyword({ "community" }, StdModule.say, { npcHandler = npcHandler, text = "We are bound together in our need to {purify} ourselves in this harsh {afterworld}. Our {resources} are limited and our enemies numerous. But it will help us to {atone}." })
keywordHandler:addKeyword({ "purify" }, StdModule.say, { npcHandler = npcHandler, text = "Meditation and hard work {purify} body and soul. But the {taint} runs deep." })
keywordHandler:addKeyword({ "afterworld" }, StdModule.say, { npcHandler = npcHandler, text = "This is but a mockery of the world of light. Here we do not live, but are not truly dead either. We are similar to the undead that roam these caves. But unlike them we have the {hope} to {atone}." })
keywordHandler:addKeyword({ "atone" }, StdModule.say, { npcHandler = npcHandler, text = "Meditation and hard work {purify} body and soul. But the {taint} runs deep." })
keywordHandler:addKeyword({ "hope" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {tears} of the earth give life and strength to our plants. Without them our lives would be even more miserable and hopeless. ...",
		"We could easily starve and become prey for the creatures of the caves. The {tears} of the earth water our gardens and allow us to maintain a {community} and stay together. ...",
		"Without them our {community} would shatter. And without our {community} we'd be lost with no chance of redemption or even survival.",
	},
})
keywordHandler:addKeyword({ "roots" }, StdModule.say, { npcHandler = npcHandler, text = "The {roots} belong to the world tree. Its {roots} are what holds our whole world together. It is there the {tears} of the earth can be found." })
keywordHandler:addKeyword({ "tasks" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Oh if you want to help me, you can lend me a hand {watering} our garden, cultivating wild {magic} for our shaman, collecting {fire} for our settlement. ...",
		"You can also start by helping us sterilise the dangerous {mushrooms} that have been preventing us from entering our crystal mines. They are literally spreading like a disease lately. ...",
		"If you manage to get all of this done in a single day, I will offer a {bonus}!",
	},
})
keywordHandler:addKeyword({ "quest" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Oh if you want to help me, you can lend me a hand {watering} our garden, cultivating wild {magic} for our shaman, collecting {fire} for our settlement. ...",
		"You can also start by helping us sterilise the dangerous {mushrooms} that have been preventing us from entering our crystal mines. They are literally spreading like a disease lately. ...",
		"If you manage to get all of this done in a single day, I will offer a {bonus}!",
	},
})
keywordHandler:addKeyword({ "mission" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Oh if you want to help me, you can lend me a hand {watering} our garden, cultivating wild {magic} for our shaman, collecting {fire} for our settlement. ...",
		"You can also start by helping us sterilise the dangerous {mushrooms} that have been preventing us from entering our crystal mines. They are literally spreading like a disease lately. ...",
		"If you manage to get all of this done in a single day, I will offer a {bonus}!",
	},
})
keywordHandler:addKeyword({ "watering" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Thank you. We use the unscathed {tears} of the gods we found in these hellish depths to water our gardens. It is thanks to these that we can survive down here. The garden feeds us as the {fire} gives us warmth. ...",
		"Take this {vial} and venture down the path of these depths to find the unspoilt cradle of {tears}. Oh - and please heed my words: there are old remains of the forest above down there. They seem connected to the cradle. Sometimes... they can come alive.",
	},
})
keywordHandler:addKeyword({ "tears" }, StdModule.say, { npcHandler = npcHandler, text = "The world weeps for the sins of our ancestors. They are bitter but they are a gift. Even the {tears} of the world are full of life and {hope}." })
keywordHandler:addKeyword({ "vial" }, StdModule.say, { npcHandler = npcHandler, text = "Filigree flasks we create with our own crystal tools. Worthy vessels for the purest of {tears}. I already gave you one, you didn't lose it - did you?" })
keywordHandler:addKeyword({ "magic" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Our shaman, Larfion, has asked me again to cultivate some of the wild {magic} for him that roams free in some nearby caverns. I do not know what this is for, but he seems to need quite much of this lately. ...",
		"It is a demand we simply cannot fulfil with all our other {tasks} at hand. ...",
		"Please take this receptacle to the magical cavern, you will recognise it when you are surrounded by {magic}. There are strangely coloured crystals down there but they are harmless. ...",
		"You will need to concentrate to cultivate the wild {magic} there. Listen carefully as I will try to explain to you how this is done: ...",
		"The most important thing is the order. First you gather 'fury {magic}' which usually appears red, second you should gather 'nature {magic}', appearing green. The third component to combine the two previous is '{fire} {magic}' which should be fiery yellow. ...",
		"To neutralise all three and complete the cultivation, you should add a tiny bit of 'water {magic}' which shimmers blue. The components in the receptacle will now melt to a physical form and form a dry, rough powder.",
	},
})
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "I already gave you that task, once you have gathered the flames, bring the {urn} back." })
keywordHandler:addKeyword({ "urn" }, StdModule.say, { npcHandler = npcHandler, text = "We use these unique {urns} to capture the harmless flames from the ashes of {fire} elementals. Didn't I already give one to you? Did you lose it?" })
keywordHandler:addKeyword({ "mushrooms" }, StdModule.say, { npcHandler = npcHandler, text = "I already gave you that task, once you have sterilised enough {mushrooms}, simply return to me." })
keywordHandler:addKeyword({ "bonus" }, StdModule.say, { npcHandler = npcHandler, text = "If you manage to finish all our {tasks} within a single day, you will receive a special {bonus}. Return to me once you are finished." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye!")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
