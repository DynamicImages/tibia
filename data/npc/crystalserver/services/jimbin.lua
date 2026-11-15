local internalNpcName = "Jimbin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 97,
	lookBody = 127,
	lookLegs = 97,
	lookFeet = 76,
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

-- Tavern keeper restored from data/npc/scripts/Jimbin.lua + Jimbin.xml
-- (the shadowed classic): the crystal file was an empty shell -- no
-- greeting, no shop, no keywords. Shop in the crystal fluid form used
-- by the other taverns (mug 2880; count = fluid subtype); the classic
-- also buys back empty mugs for 1 (classic XML shop_sellable).

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "cookbook" }, StdModule.say, { npcHandler = npcHandler, text = "The {cookbook}? It belongs to {maryza}. I think she has a few copies for sale." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer ... or water if you are sick." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer ... or water if you are sick." })
keywordHandler:addKeyword({ "hello maryza" }, StdModule.say, { npcHandler = npcHandler, text = "Come back if you enjoyed my {tavern}, if not ... well, get eaten by a dragon, jawoll." })
keywordHandler:addKeyword({ "hi maryza" }, StdModule.say, { npcHandler = npcHandler, text = "Come back if you enjoyed my {tavern}, if not ... well, get eaten by a dragon, jawoll." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well, many hidden places of ancient {times} appear seemingly out of nowhere in these {times}." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well, many hidden places of ancient {times} appear seemingly out of nowhere in these {times}." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well, many hidden places of ancient {times} appear seemingly out of nowhere in these {times}." })
npcHandler:setMessage(MESSAGE_GREET, "Welcome to the Jolly Axeman, have a good {time}, |PLAYERNAME|!")
keywordHandler:addGreetKeyword({ "hi jimbin" }, { npcHandler = npcHandler, text = "Welcome to the Jolly Axeman, have a good {time}, |PLAYERNAME|!" })
keywordHandler:addGreetKeyword({ "hello jimbin" }, { npcHandler = npcHandler, text = "Welcome to the Jolly Axeman, have a good {time}, |PLAYERNAME|!" })
npcHandler:setMessage(MESSAGE_FAREWELL, "Come back if you enjoyed my {tavern}, if not ... well, get eaten by a dragon, jawoll.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Come back if you enjoyed my {tavern}, if not ... well, get eaten by a dragon, jawoll.")

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm runing the Jolly Axeman together with my wife {Maryza}." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "I'm runing the Jolly Axeman together with my wife {Maryza}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Jimbin Luckythroat, son of Earth, from the Molten Rock." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "The {king} orders huge amounts of mushroombeer for festivities." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "I supply the {army} with dwarfish beer to keep morals high." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Hah! He never dares to trespass our realm." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, text = "The {general} is a fine man. Can drink as much as he wants and still is sober." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Actually I belive it's more than a taverntale." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Bah! Humans, can't stand a drink, jawoll." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "The {Tibia} our race was born into was even more fierce than the world you young ones know." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "Silly town. Alcohol is forbidden there and elves visit this town quite often, what certainly suggests nothing good about a town, jawoll." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well, many hidden places of ancient {times} appear seemingly out of nowhere in these {times}." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, text = "Oh well, many hidden places of ancient {times} appear seemingly out of nowhere in these {times}." })
keywordHandler:addKeyword({ "book" }, StdModule.say, { npcHandler = npcHandler, text = "The {cookbook}? It belongs to {maryza}. I think she has a few copies for sale." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer ... or water if you are sick." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer ... or water if you are sick." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you beer ... or water if you are sick." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Ask my wife {Maryza} for {food}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is about |{TIME}|." })
keywordHandler:addKeyword({ "maryza" }, StdModule.say, { npcHandler = npcHandler, text = "She's a fine cook; likes it bloddy, though. Humans call her Bloody Mary, but don't mention that to her if you're smart." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of water", clientId = 2880, buy = 1, count = 1 },
	{ itemName = "mug", clientId = 2880, sell = 1 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end

npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end

npcType.onCheckItem = function(npc, player, clientId, subType) end

-- npcType registering the npcConfig table
npcType:register(npcConfig)
