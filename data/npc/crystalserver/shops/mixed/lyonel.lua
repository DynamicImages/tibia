local internalNpcName = "Lyonel"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 151,
	lookHead = 57,
	lookBody = 58,
	lookLegs = 21,
	lookFeet = 114,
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

npcHandler:setMessage(MESSAGE_GREET, "Welcome, my friend. Make yourself comfortable and have some {food} and {rum}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and come again.")
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is a place where women reign and where alcohol is forbidden. Sounds like hell, doesn't it?" })
keywordHandler:addKeyword({ "charlotta" }, StdModule.say, { npcHandler = npcHandler, text = "Old {Charlotta} is not as hard and bitter as she appears sometimes. This old lady has a heart of pure gold and does many good things for the people here." })
keywordHandler:addKeyword({ "chondur" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, some old man that has fallen in disgrace by the local authorities. People should just leave him alone." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"There are quite a lot of rumours about some {cult}. Some say there are some hidden caves beneath the city ...",
		"Some speak about strange meetings at midnight in the {sugar} cane fields. Others locate that {cult} in the mountain in the East or even on another isle here.",
	},
})
keywordHandler:addKeyword({ "eleonore" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"What a lovely young lady. It's a sure bet that most of the young men here and even some of the older ones dream about her ...",
		"But word has it that she has already lost her heart to someone and this is probably not {Theodore} {Loveless} who tries to gain her attention with expensive presents.",
	},
})
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I met someone whose cousin befriended a mermaid who told him that friends of her once met an outcast {quara} who claimed that his people hide some powerful weapon in one of their undersea lairs. Maybe that weapon is {excalibug}." })
keywordHandler:addKeyword({ "explorer society" }, StdModule.say, { npcHandler = npcHandler, text = "It is not like those explorers would explore my tavern quite often. Most of the time, they stay in their own house." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "It is rumoured that he hid his magical treasures right here on one of the isles." })
keywordHandler:addKeyword({ "governor" }, StdModule.say, { npcHandler = npcHandler, text = "The {governor} is the long arm of {Thais}. I don't care much about who is running the city." })
keywordHandler:addKeyword({ "isolde" }, StdModule.say, { npcHandler = npcHandler, text = "People say she is in disgrace with the Thaian nobility for her affiliations with {Carlin}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the innkeeper of the Jolly Seahorse, a tavern famous to all sailors on all known seas." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "People here are not accustomed to have a {king}. Especially those people that they call the '{natives}'." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "We have seen good times and bad times here. Everybody can decide himself in what kind of times we are living today." })
keywordHandler:addKeyword({ "loveless" }, StdModule.say, { npcHandler = npcHandler, text = "{Theodore} {Loveless} is a man of wealth and knowledge, that's for sure. They say he is one of the wealthiest and most influential merchants of {Venore}. I have no idea why he left all this luxury behind to live here." })
keywordHandler:addKeyword({ "theodore" }, StdModule.say, { npcHandler = npcHandler, text = "{Theodore} {Loveless} is a man of wealth and knowledge, that's for sure. They say he is one of the wealthiest and most influential merchants of {Venore}. I have no idea why he left all this luxury behind to live here." })
keywordHandler:addKeyword({ "natives" }, StdModule.say, { npcHandler = npcHandler, text = "I consider myself a 'native' too. Our families have lived here for a long time. We are descended from the first settlers." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I hear {news} from all around the world, matey. Please be more specific and I see if I can help you." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "ware" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham, or meat. If you'd like to see my {offers}, ask me for a {trade}." })
keywordHandler:addKeyword({ "pirate" }, StdModule.say, { npcHandler = npcHandler, text = "<sighs> Well, the {pirates} are an evil of course. On the other hand, people tend to be called {pirates} far too easy nowadays. Some are just seeking for liberty without harming anyone at all. So not every {pirate} is a {pirate}, you understand?" })
keywordHandler:addKeyword({ "plantations" }, StdModule.say, { npcHandler = npcHandler, text = "After working the whole day on the {plantations}, people come here in the evening and spent almost all of their earnings here. Sad thing they can spent only that little." })
keywordHandler:addKeyword({ "quara" }, StdModule.say, { npcHandler = npcHandler, text = "There was always some trouble with these demons of the seas, but lately the number of their raids has increased. No one knows why. But who understands those fishheads anyway?" })
keywordHandler:addKeyword({ "raymond striker" }, StdModule.say, { npcHandler = npcHandler, text = "The Striker boy was always courageous and had a strong sense of honour and loyalty. In these days they call him a {pirate}. It is hard to believe that he turned into a criminal. Many people, that know him from the past, refuse to believe that." })
keywordHandler:addKeyword({ "rum" }, StdModule.say, { npcHandler = npcHandler, text = "There is nothing like {rum}." })
keywordHandler:addKeyword({ "special" }, StdModule.say, { npcHandler = npcHandler, text = "Hehe, you have not seen much of the city, haven't you? It's {rum} of course." })
keywordHandler:addKeyword({ "sugar" }, StdModule.say, { npcHandler = npcHandler, text = "{Sugar} is the base for {rum}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I was never there but I heard that it is big and crowded. To own a tavern there must be like owning a goldmine." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, just take a look what you'd like to order." })
keywordHandler:addKeyword({ "tristan" }, StdModule.say, { npcHandler = npcHandler, text = "I think that young warrior lost his heart to that pretty, but somewhat cold, {Isolde}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "For all I have heard you are of little importance in {Venore} when you run out of money." })
keywordHandler:addKeyword({ "voodoo" }, StdModule.say, { npcHandler = npcHandler, text = "Pssst. No such talk in my tavern. You scare my customers off." })
keywordHandler:addKeyword({ "wyrmslicer" }, StdModule.say, { npcHandler = npcHandler, text = "This man is not drinking much for a soldier. That's something I can tell first hand. He keeps his men in shape and order and has their deepest respect. They say on his way here his ship had to fight a giant sea serpent and they actually killed it." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Someone must have been in a hurry.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "flask of rum", clientId = 5552, buy = 150, count = 13 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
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
	{ text = "Relax in my tavern after an exhausting hunt!" },
}
npcType:register(npcConfig)
