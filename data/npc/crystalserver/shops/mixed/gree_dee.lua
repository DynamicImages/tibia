local internalNpcName = "Gree Dee"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 129,
	lookHead = 97,
	lookBody = 77,
	lookLegs = 87,
	lookFeet = 115,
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

npcHandler:setMessage(MESSAGE_GREET, "Be greeted esteemed {customer} with a full purse!")
npcHandler:setMessage(MESSAGE_FAREWELL, "You really should have bought some extra {stuff}, just in case.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I sell general equipment. Just ask me for a {trade}." })
keywordHandler:addKeyword({ "customer" }, StdModule.say, { npcHandler = npcHandler, text = "I sell general equipment. Just ask me for a {trade}." })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "You will not believe how cheap my items are." })
keywordHandler:addKeyword({ "al dee" }, StdModule.say, { npcHandler = npcHandler, text = "My foolish brother thinks he'll get rich by selling equipment to some inexperienced paupers, but I know better!" })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Just ask me for a {trade}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Just ask me for a {trade}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "It's almost as if I were handing them out for free. Just ask me for a {trade}." })
keywordHandler:addKeyword({ "wares" }, StdModule.say, { npcHandler = npcHandler, text = "It's almost as if I were handing them out for free. Just ask me for a {trade}." })
keywordHandler:addKeyword({ "yalahar" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The city is a virtual gold mine. People from all over the world come here to explore and to get rich ...",
		"So they have much money to spend on supplies!",
	},
})
keywordHandler:addKeyword({ "vampire" }, StdModule.say, { npcHandler = npcHandler, text = "Uhm, unfortunately I just ran out of garlic necklaces. But I heard they help." })
keywordHandler:addKeyword({ "cookie" }, StdModule.say, { npcHandler = npcHandler, text = "I'm not interested in trading my {wares} for {cookies}." })
keywordHandler:addKeyword({ "alchemist quarter" }, StdModule.say, { npcHandler = npcHandler, text = "If they ever rebuild that city, I really hope to participate in this venture in some way." })
keywordHandler:addKeyword({ "sunken quarter" }, StdModule.say, { npcHandler = npcHandler, text = "If you find some treasures down there, I might be interested in doing business with you." })
keywordHandler:addKeyword({ "foreign quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I tried to convince them of the quality of human {wares}, but without success." })
keywordHandler:addKeyword({ "factory quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I think the Yalahari should leave the factories inactive. They'd only ruin honest people's profit." })
keywordHandler:addKeyword({ "magician quarter" }, StdModule.say, { npcHandler = npcHandler, text = "The surviving magicians there seem to rely on resources they get by themselves. What a shame!" })
keywordHandler:addKeyword({ "arena quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I wonder where these gladiators get their supplies from? I wouldn't mind to sell them some decent equipment." })
keywordHandler:addKeyword({ "blood crystal" }, StdModule.say, { npcHandler = npcHandler, text = "If I had one, I could charge a fortune for it... <gets a dreamy look>" })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "My {shop} will be famous soon enough. With all the dangers that are around this city, adventurers have to resupply constantly!" })
npcHandler:setMessage(MESSAGE_WALKAWAY, "You really should have bought some extra {stuff}, just in case.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "brocade backpack", clientId = 8860, buy = 20 },
	{ itemName = "brocade bag", clientId = 8861, buy = 5 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelabrum", clientId = 2912, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "cup", clientId = 2881, buy = 2 },
	{ itemName = "deed of ownership", clientId = 7866, buy = 1000 },
	{ itemName = "document", clientId = 2818, buy = 12 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150, sell = 40  },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "machete", clientId = 3308, buy = 35, sell = 6  },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "parchment", clientId = 2817, buy = 8 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "plate", clientId = 2905, buy = 6 },
	{ itemName = "present", clientId = 2856, buy = 10 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scroll", clientId = 2815, buy = 5 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 50, sell = 8  },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "vial", clientId = 2874, sell = 5 },
	{ itemName = "vial of oil", clientId = 2874, buy = 20, count = 7 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "waterskin of water", clientId = 2901, buy = 40, count = 1 },
	{ itemName = "wooden hammer", clientId = 3459, sell = 15 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
	{ itemName = "vial of water", clientId = 2874, buy = 10, count = 1 },
	{ itemName = "valentine's card", clientId = 6538, buy = 30 },
	{ itemName = "empty potion flask", clientId = 283, sell = 5 },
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
	{ text = "Come and {buy} at a cheap rate!" },
	{ text = "Feel FREE to {buy} my ITEMS!" },
}
npcType:register(npcConfig)
