local internalNpcName = "Gnomfurry"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 1372,
	lookHead = 58,
	lookBody = 100,
	lookLegs = 96,
	lookFeet = 115,
	lookAddons = 3,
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
npcHandler:setMessage(MESSAGE_GREET, "Hi there.")
npcHandler:setMessage(MESSAGE_FAREWELL, "See you soon.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm known as {gnomfurry}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the local liaison of the {adventurers guild}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's about 8:46 pm." })
keywordHandler:addKeyword({ "candy" }, StdModule.say, { npcHandler = npcHandler, text = "Sure, just ask me for a {trade}" })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Of course, I sell {candy} and ... well more {candy}. Lots of it." })
keywordHandler:addKeyword({ "gnomprona" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"It's a wonder to behold. A land in the depths of the earth, constanly illuminated by those strange foggy clouds that hang over the area. ...",
		"And the life forms here seem to have been preserved from a distant past. ...",
		"I assume we can learn much about the worlds history when we figure out some of this places secrets.",
	},
})
keywordHandler:addKeyword({ "steamboat" }, StdModule.say, { npcHandler = npcHandler, text = "It's too loud for my taste. I fear for good {Urks} to become deaf too." })
keywordHandler:addKeyword({ "urks" }, StdModule.say, { npcHandler = npcHandler, text = "I play cards with him in our spare {time} now and then." })
keywordHandler:addKeyword({ "adventurers guild" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The guild was a tremendous help to me in locating my people, the {rascoohans}. And adventures are just my thing anyway. ...",
		"I guess this is part of my rascoohan heritage but it serves my adoptive people, the {gnomes} quite well.",
	},
})
keywordHandler:addKeyword({ "rascoohans" }, StdModule.say, { npcHandler = npcHandler, text = "I lived with them for a while after I found out about my origin. But in the end I didn't really fit in. But I enjoy my visits to my distant cousins once in a while." })
keywordHandler:addKeyword({ "gnomadness" }, StdModule.say, { npcHandler = npcHandler, text = "I'm more into practical things but if you are in need of some scientific wisdom, {Gnomadness} is the gnome to go to. Provided you understand a fraction of what he's telling you." })
keywordHandler:addKeyword({ "gnominer" }, StdModule.say, { npcHandler = npcHandler, text = "He's an efficient leader. And as he would put it: With small power comes little responsibility." })
keywordHandler:addKeyword({ "gnomfurry" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"A gnomish expedition found me in a collapsed tunnel when I was a mere baby. ...",
		"They couldn't find my parents, so they raised me as one of their own. ...",
		"While I was happy amongst {gnomes}, I constantly wondered about my people. ...",
		"I joined the {adventurers guild} to travel the world and find more people like me. ...",
		"Eventually we discovered the {rascoohans}. You can't imagine what a delight that was to me. ...",
		"Since then I served as a laiison for the {gnomes} and the {adventurers guild}. ...",
		"The guild funded most of operation challenger. When the {gnomes} discovered the exaltation forge it was decided to uncover its secret in a joined effort and the forge was moved to the guild ...",
		"We expect to make even more exciting discoveries in {gnomprona}. {Gnomadness}, who is a bit of an slightly unhinged genius, is on the trail of some other huge discovery already. ...",
		"But you better speak to {Gnomadness} himself about that.",
	},
})
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarfs} are industrious people. {Gnomes} and {dwarfs} work together since quite a while and share many common goals. Rather to compete they complement each other." })
keywordHandler:addKeyword({ "gnomes" }, StdModule.say, { npcHandler = npcHandler, text = "Admittedly I feel more like a gnome then a rascoohan." })
keywordHandler:addKeyword({ "bigfoot" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I was part of the {bigfoot} initiative for quite a while. ...",
		"Well, as a matter of fact they tested a lot of their procedures on me first but beeing almost a gnome I mastered them with ease of course.",
	},
})
keywordHandler:addKeyword({ "those below" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"{Those below} are an ever-present foe in the depths. They ceaselessly come up with new machinations and all seem to aim to reshape the world in their liking. ...",
		"That is: to burn it down.",
	},
})

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 3 },
	{ itemName = "cheese", clientId = 3607, buy = 5 },
	{ itemName = "cookie", clientId = 3598, buy = 2 },
	{ itemName = "egg", clientId = 3606, buy = 2 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 2, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
	{ itemName = "tomato", clientId = 3596, buy = 3 },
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

npcType:register(npcConfig)
