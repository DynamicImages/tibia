local internalNpcName = "Larek"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 472,
	lookHead = 19,
	lookBody = 50,
	lookLegs = 10,
	lookFeet = 3,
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Larek. Some call me Larek the Wayfarer, because of my voyages to many faraway lands." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I like to think of myself as a discoverer and explorer of unknown regions and cultures. At the moment I'm acting as a kind of merchant. It is a convenient way to get {Vuzrog}'s permission to live here for a {time} without getting eaten." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Unfortunately I lost my watch some weeks ago when exploring the steppe and cataloguing the plant {life}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "As I heard the {shaman}, {Ghorza}, is worried these days. She thinks the {Great Hunger} is upset." })
keywordHandler:addKeyword({ "rumours" }, StdModule.say, { npcHandler = npcHandler, text = "As I heard the {shaman}, {Ghorza}, is worried these days. She thinks the {Great Hunger} is upset." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "As I heard the {shaman}, {Ghorza}, is worried these days. She thinks the {Great Hunger} is upset." })
keywordHandler:addKeyword({ "great hunger" }, StdModule.say, { npcHandler = npcHandler, text = "{Ogres} worhip the {Great Hunger}, a kind of spirit being they believe will eat up the entire world if not fed regularly. Therefore they often perform rites of sacrifice - with {food} but also with living creatures, to feed this entity." })
keywordHandler:addKeyword({ "explorer society" }, StdModule.say, { npcHandler = npcHandler, text = "The {Explorer Society} is an elite society of adventurers that explore and research all aspects of our world. We are interested in the many different creatures of Tibia, as well as the {history} of curious structures and items." })
keywordHandler:addKeyword({ "ogre" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {ogres} are simple, warlike people, more interested in a fight and good {food} than in politics. {Ogres} like conflict; they are impulsive and quick to anger. They prefer to solve conflicts through combat rather than words. ...",
		"They are distrustful towards strangers like us and tend to welcome them with avoidance in the best case. Lately yet, the {Bloody Skulls} tribe here has shown a sort of interest in {trade} with {other} peoples.",
	},
})
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "An honorable death is not the highest purpose in an {ogre}'s {life}, but rather a fulfilled {life}, which primarily means enough {food} and a comfortable hut. {Food} carries great weight in {ogre} {life} and society." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "The {ogres} are a tribal people, divided into several different clans. Leader of a tribe is usually the strongest male {ogre}. The {chieftain} is supported by an {ogre}-{shaman}. If the {shaman} is female, the two are often, but not necessarily, a couple." })
keywordHandler:addKeyword({ "chieftain" }, StdModule.say, { npcHandler = npcHandler, text = "The strongest male {ogre} is a tribe's {chieftain}. For the {Bloody Skulls} this is {Vuzrog}, at least at the moment. But {Ghorza} seems to expect that a younger {ogre} will challenge him soon." })
keywordHandler:addKeyword({ "vuzrog" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"He's the {chieftain} of the {Bloody Skulls} tribe and, to be honest, he is the exemplary {ogre}: big, strong, always hungry, blunt and not very clever. ...",
		"But as he is the strongest individual of this tribe, he also is the big boss, as the {ogres} often call the {chieftain}.",
	},
})
keywordHandler:addKeyword({ "ghorza" }, StdModule.say, { npcHandler = npcHandler, text = "{Ghorza} is the tribe's {shaman}. I have the impression that she is a rather unusual ogress, because she's interested in humans not only in the sense of a tasty snack. She seems to think that we could be useful to her and the tribe." })
keywordHandler:addKeyword({ "shaman" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {shaman} is very important for an {ogre} tribe. Often, but not always, the {shaman} is an elder ogress. She cares for the spiritual welfare of the tribe, appeases the spirits, blesses newborn {ogre}-children and the like. ...",
		"This tribe's {shaman} is {Ghorza}.",
	},
})
keywordHandler:addKeyword({ "mugruu" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"He's one of the {ogres} living here. He studied me for a while and now seems to imitate my behavior. He dabbles in trading now, buying different things. ...",
		"You could talk to him but I suppose, he'll not make a {trade} with you without the {chieftain}'s permission.",
	},
})
keywordHandler:addKeyword({ "grubokk" }, StdModule.say, { npcHandler = npcHandler, text = "He's strong but narrow-minded even by {ogre} standards. He's not often here in the village so I have seen him just a few {times}. And it's better that way for I assume he's cruel and sadistic." })
keywordHandler:addKeyword({ "nibble" }, StdModule.say, { npcHandler = npcHandler, text = "He's a goblin who is being kept as a slave by the {chieftain} {Vuzrog}. Poor little fellow." })
keywordHandler:addKeyword({ "goblins" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"There are quite a few {goblins} living here in {Krailos}. I suppose they originally arrived as stowaways on the ships that now and then burst at {Krailos}' rocky shores. Most of these {goblins} are kept as slaves by the {ogres}. ...",
		"As are {other} smaller races like dworcs or coryms.",
	},
})
keywordHandler:addKeyword({ "bloody skulls" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"That's the tribe living in this village. They are one of the settled clans, whilst {others} are still nomadic. In addition, they seem to be the only tribe so far that tolerates humans. ...",
		"Mainly because the {shaman} sees a {benefit} in our presence.",
	},
})
keywordHandler:addKeyword({ "benefit" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Ogres} value {food} above all things. They like {meat} or {beer}, but as I found out they also adore sweets! They're downright scoffing them. But they don't know how to make {cookies} or candy. And at this point the humans come in. ...",
		"As far as I'm concerned, I survive amongst the {ogres} because I play the role of a merchant here. I provide them with sweets, they let me live here and pursue my studies about {Krailos}.",
	},
})
keywordHandler:addKeyword({ "krailos" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Krailos} is this vast grassland and steppe you are standing in, and is mainly populated by {ogres}. The region is located north of {Oramond}, bordered by high mountains to the south and a wild sea to the east, west and north. ...",
		"It's a {secluded} area, but it seems to has a very interesting {history}.",
	},
})
keywordHandler:addKeyword({ "oramond" }, StdModule.say, { npcHandler = npcHandler, text = "{Oramond} lies south of here, separated from {Krailos} by a high mountain chain. It's very different from the {ogre} lands, but also dangerous. Many minotaurs live there." })
keywordHandler:addKeyword({ "secluded" }, StdModule.say, { npcHandler = npcHandler, text = "{Krailos} is surrounded by many underwater shelves. They make it difficult for ships to reach the coast unscathed. At the rugged shores you may find the one or {other} shipwreck." })
keywordHandler:addKeyword({ "history" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Once a sophisticated, but peaceful grassland empire existed on this peninsula. It was noted for its advanced architecture and philosophy. ...",
		"But it was destroyed hundreds of years ago through social breakdown, caused by their interest in {forbidden} things. ...",
		"In this empire the {ogres} were not quite slaves, but rather a kind of deprived lower class. Yet it seems they were the only ones to survive the downfall of this ancient realm, perhaps simply because of their physical strength.",
	},
})
keywordHandler:addKeyword({ "forbidden" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The humans who lived here so long ago worshipped the suns of our world. Not only the calm and considerate {Suon} but also his reckless and wild sister {Fafnar}. As far as I found out, the veneration of these two aspects was in balance for a long {time}. ...",
		"But the adherents to the wild goddess {Fafnar} prevailed and the destructive nature of their goddess eventually caused the downfall of this ancient empire.",
	},
})
keywordHandler:addKeyword({ "suon" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Suon} is one of the two suns of our world, considered as one of the gods, the son of {Fardos}, by many. Some call him the {Life}-Bringing Sun and believe that he observes creation with love and blesses us with warmth and growth. ...",
		"{Others} guess he is just the misguided sibling of {Fafnar} and that his light turns pale compared to her brightness.",
	},
})
keywordHandler:addKeyword({ "fafnar" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Fafnar} is one of the two suns of our world, considered as one of the gods, the daughter of {Fardos}, by many. Some call her the Scorching Sun and believe that she observes creation with hate and jealousy. ...",
		"But {others} think she's the stronger of the two suns, that {Suon}'s light turns pale compared to her brightness.",
	},
})
keywordHandler:addKeyword({ "fardos" }, StdModule.say, { npcHandler = npcHandler, text = "{Fardos} is considered the creator, often called the Great Observer. Many people believe that it was his doing that we possess divine souls." })
keywordHandler:addKeyword({ "water" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, the drying of seas and rivers is a big problem in {Krailos}. Gradually, all sources of fresh {water} are fading away. If you want to know more, you should ask {Ghorza}." })
keywordHandler:addKeyword({ "cookies" }, StdModule.say, { npcHandler = npcHandler, text = "The {ogres} love them. If you need {cookies} I could {sell} you some. Of course, you also might try to bake them yourself. In that case I could {sell} you flour and milk." })
keywordHandler:addKeyword({ "cake" }, StdModule.say, { npcHandler = npcHandler, text = "Unfortunately, I don't have one at the moment. But you could try to bake one yourself. I could {sell} you flour and milk. If you find some fruit to decorate it, you could bake a tasty {cake}." })
keywordHandler:addKeyword({ "beer" }, StdModule.say, { npcHandler = npcHandler, text = "No, I don't {sell} {beer}. The {ogres} brew {beer} themselves, they have no need of a merchant selling it." })
keywordHandler:addKeyword({ "prickly pear" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {ogres} regularly eat prickly pears which grow on the big cactus trees everywhere in the steppe. Often {ogres} carry some with them as a kind of provisions. ...",
		"That a tasty {juice} can be made of these fruit was a new experience for the {ogres}. If you'd like to press out some {juice}, I can {sell} you a squeezer.",
	},
})
keywordHandler:addKeyword({ "juice" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {ogres} regularly eat prickly pears which grow on the big cactus trees everywhere in the steppe. Often {ogres} carry some with them as a kind of provisions. ...",
		"That a tasty {juice} can be made of these fruit was a new experience for the {ogres}. If you'd like to press out some {juice}, I can {sell} you a squeezer.",
	},
})
keywordHandler:addKeyword({ "meat" }, StdModule.say, { npcHandler = npcHandler, text = "{Ogres} mainly eat the {meat} of the {clomp}, a large pachyderm which resembles a crossing between a mammoth and a rhino. The {ogres} also eat the raw {meat}, but they prefer it roasted. Of course, they're also eating ... uhm, men now and then." })
keywordHandler:addKeyword({ "clomp" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {clomp}, as the {ogres} call this animal, is a large pachyderm which resembles a crossing between a mammoth and a rhino. {Clomps} are the largest animals in {Krailos}. ...",
		"But although they are very strong and have a reputation for being tough, they are quite easily hunted by the {ogres}, as the {clomps} visit {water} holes daily and can be killed while they drink.",
	},
})
keywordHandler:addKeyword({ "hyaena" }, StdModule.say, { npcHandler = npcHandler, text = "The {shaman} {Ghorza} has a {hyaena}, her totem animal. I heard that it ran away some days ago. Unfortunately I have no idea where the beast could be. Hm ... But I guess the goblin {Nibble} might know something. He mentioned a {hyaena} in a small cave." })
keywordHandler:addKeyword({ "quartz" }, StdModule.say, { npcHandler = npcHandler, text = "You can find these quartzes all over the steppe. They have an orange tone with a golden shade and are often half-buried in the steppe sand." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "I have, indeed, a small {depot} here. I found the buried ruins of some small rooms right under my tent and used them to establish a {depot} and a {bank}. But before I open the grille for you I'd ask you a small {favour}." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = "Science can be a hard way to earn your living, you know. So I thought it would be wise to find another subsistence, just in case. The {bank} is in a subterranean room under my tent. But before I open the grille for you I'd ask you a small {favour}." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Indeed there is something. As I may have mentioned I am a discoverer and explorer. I want to learn as much as possible about {Krailos} to write it down in a book. ...",
		"I already wrote an essay about the {ogres}, but I want to publish something more comprehensive. The problem is that I also have to play the role of a merchant here. ...",
		"If I don't provide the {ogres} with enough sweets like {cookies} and candy, the {chieftain}, {Vuzrog}, no longer will see my {benefit} for this village and eat me up. So I can't leave the village for too long. ...",
		"But you could. Would you go out and search something for me?",
	},
})
keywordHandler:addKeyword({ "quest" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Indeed there is something. As I may have mentioned I am a discoverer and explorer. I want to learn as much as possible about {Krailos} to write it down in a book. ...",
		"I already wrote an essay about the {ogres}, but I want to publish something more comprehensive. The problem is that I also have to play the role of a merchant here. ...",
		"If I don't provide the {ogres} with enough sweets like {cookies} and candy, the {chieftain}, {Vuzrog}, no longer will see my {benefit} for this village and eat me up. So I can't leave the village for too long. ...",
		"But you could. Would you go out and search something for me?",
	},
})
keywordHandler:addKeyword({ "task" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Indeed there is something. As I may have mentioned I am a discoverer and explorer. I want to learn as much as possible about {Krailos} to write it down in a book. ...",
		"I already wrote an essay about the {ogres}, but I want to publish something more comprehensive. The problem is that I also have to play the role of a merchant here. ...",
		"If I don't provide the {ogres} with enough sweets like {cookies} and candy, the {chieftain}, {Vuzrog}, no longer will see my {benefit} for this village and eat me up. So I can't leave the village for too long. ...",
		"But you could. Would you go out and search something for me?",
	},
})
keywordHandler:addKeyword({ "favour" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Indeed there is something. As I may have mentioned I am a discoverer and explorer. I want to learn as much as possible about {Krailos} to write it down in a book. ...",
		"I already wrote an essay about the {ogres}, but I want to publish something more comprehensive. The problem is that I also have to play the role of a merchant here. ...",
		"If I don't provide the {ogres} with enough sweets like {cookies} and candy, the {chieftain}, {Vuzrog}, no longer will see my {benefit} for this village and eat me up. So I can't leave the village for too long. ...",
		"But you could. Would you go out and search something for me?",
	},
})
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just browse through my wares. I'm also interested in {gems}, if you have some." })
keywordHandler:addKeyword({ "other" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just browse through my wares. I'm also interested in {gems}, if you have some." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just browse through my wares. I'm also interested in {gems}, if you have some." })
keywordHandler:addKeyword({ "gems" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy and {sell} small diamonds, sapphires, rubies, emeralds and amethysts or {sell} topazes." })
keywordHandler:addKeyword({ "pearls" }, StdModule.say, { npcHandler = npcHandler, text = "There are white and black {pearls} you can buy or {sell}, as well as giant green and brown {pearls} which you can {sell}." })
keywordHandler:addKeyword({ "talons" }, StdModule.say, { npcHandler = npcHandler, text = "We don't {trade} with them." })
keywordHandler:addKeyword({ "jewel" }, StdModule.say, { npcHandler = npcHandler, text = "Currently you can purchase wedding rings, golden amulets, and ruby necklaces. We also buy gold ingots." })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "black pearl", clientId = 3027, sell = 280 },
	{ itemName = "cookie", clientId = 3598, buy = 7 },
	{ itemName = "flour", clientId = 3603, buy = 30 },
	{ itemName = "hoe", clientId = 3455, buy = 15 },
	{ itemName = "juice squeezer", clientId = 5865, buy = 100 },
	{ itemName = "kitchen knife", clientId = 3469, buy = 20 },
	{ itemName = "onyx chip", clientId = 22193, sell = 500 },
	{ itemName = "opal", clientId = 22194, sell = 500 },
	{ itemName = "rope", clientId = 3003, buy = 50 },
	{ itemName = "shovel", clientId = 3457, buy = 50 },
	{ itemName = "small ruby", clientId = 3030, sell = 250 },
	{ itemName = "small topaz", clientId = 9057, sell = 200 },
	{ itemName = "vial", clientId = 2874, buy = 20 },
	{ itemName = "vial of milk", clientId = 2874, buy = 50, count = 9 },
	{ itemName = "white pearl", clientId = 3026, sell = 160 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "What an interesting speck of land. I have to write down all this in my essay." },
	{ text = "I should provide more {cookies} for the {ogres}. They're looking at me so hungrily." },
	{ text = "Hm, guess I haven't found all new plants in this {secluded} part of the world yet." },
}
npcType:register(npcConfig)
