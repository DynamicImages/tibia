local internalNpcName = "Timur"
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
	lookHead = 0,
	lookBody = 116,
	lookLegs = 63,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "{Equipment} and general {goods}!" },
	{ text = "Selling {ammunition} and buying {bows} and {crossbows}!" },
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


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, sixpacks of {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, sixpacks of {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, sixpacks of {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "worm" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {worms} only in sixpacks for 5 gold each, how many sixpacks of {worms} do you want to buy?" })
keywordHandler:addKeyword({ "worms" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {worms} only in sixpacks for 5 gold each, how many sixpacks of {worms} do you want to buy?" })
npcHandler:setMessage(MESSAGE_GREET, "Welcome to my little shop, adventurer! First read my blackboards.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye, bye.")
-- Classic dialogue ported from data/npc/scripts/Timur.lua: the
-- crystal Timur had a shop and a greeting but no keywords at all.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling {equipment}. Do you want something?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Timur}. Sorry, I have not much {equipment} for sale. The business is running low." })
keywordHandler:addKeyword({ "timur" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Timur}. Sorry, I have not much {equipment} for sale. The business is running low." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "I am sorry, I have no watch." })
keywordHandler:addKeyword({ "fibula" }, StdModule.say, { npcHandler = npcHandler, text = "It's a very nice isle. But we don't have enough {weapons} to defeat the many {wolves}." })
keywordHandler:addKeyword({ "wolves" }, StdModule.say, { npcHandler = npcHandler, text = "They are everywhere around the village." })
keywordHandler:addKeyword({ "wolf" }, StdModule.say, { npcHandler = npcHandler, text = "They are everywhere around the village." })
keywordHandler:addKeyword({ "helmet" }, StdModule.say, { npcHandler = npcHandler, text = "I can {sell} you a viking {helmet} in a very {good} quality." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "If you are looking for {food}, buy a rod and go fishing." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "At the moment I have no {weapons} to {offer}. {Weapons} are very rare on this isle, so I have to buy a few." })
keywordHandler:addKeyword({ "crossbow" }, StdModule.say, { npcHandler = npcHandler, text = "We have too few {crossbows} on this isle for our hunters." })
keywordHandler:addKeyword({ "bow" }, StdModule.say, { npcHandler = npcHandler, text = "We have too few {bows} on this isle for our hunters." })
keywordHandler:addKeyword({ "fluid" }, StdModule.say, { npcHandler = npcHandler, text = "The {magic} shops have a monopole on {fluids} now... argl!" })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "The {magic} shops have a monopole on {fluids} now... argl!" })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, scrolls, documents, parchments, ropes, fishing rods, {worms}, arrows, bolts, and a nice {helmet}." })
keywordHandler:addKeyword({ "ammo" }, StdModule.say, { npcHandler = npcHandler, text = "I have arrows and bolts in this shop." })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, text = "I have arrows and bolts in this shop." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "arrow", clientId = 3447, buy = 3 },
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bolt", clientId = 3446, buy = 4 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "bow", clientId = 3350, sell = 130 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelaburm", clientId = 2911, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crossbow", clientId = 3349, sell = 160 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "document", clientId = 2818, buy = 12 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150, sell = 40 },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "hatchet", clientId = 3276, sell = 25 },
	{ itemName = "mace", clientId = 3286, sell = 30 },
	{ itemName = "machete", clientId = 3308, buy = 35, sell = 6 },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "parchment", clientId = 2817, buy = 8 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "present", clientId = 3218, buy = 10 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scroll", clientId = 2815, buy = 10 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 50, sell = 8 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "viking helmet", clientId = 3367, buy = 265, sell = 66 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "wooden hammer", clientId = 3459, sell = 15 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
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
