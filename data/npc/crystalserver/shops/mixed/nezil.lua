local internalNpcName = "Nezil"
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
	lookHead = 116,
	lookBody = 58,
	lookLegs = 97,
	lookFeet = 95,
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

-- Classic dialogue ported from Nezil.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "We {sell} {equipment} of all kinds. Is there anything you need?" })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "We {sell} shovels, picks, scythes, bags, ropes, backpacks, cups, scrolls, documents, parchments, and watches. We also {sell} lightsources." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "We {sell} shovels, picks, scythes, bags, ropes, backpacks, cups, scrolls, documents, parchments, and watches. We also {sell} lightsources." })
keywordHandler:addKeyword({ "light" }, StdModule.say, { npcHandler = npcHandler, text = "We {sell} torches, candlesticks, candelabra, and oil." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Nezil Whetstone, son of Fire, of the Savage Axes. I and my sis' {Bezil} are selling stuff, ye' know?" })
keywordHandler:addKeyword({ "bezil" }, StdModule.say, { npcHandler = npcHandler, text = "She's my sis'." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, visit the Jolly Axeman Tavern for that." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Let me see ... we have shovels, picks, scythes, bags, ropes, backpacks, scrolls, documents, parchments, watches, fishing rods, sixpacks of worms and some lightsources." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "Let me see ... we have shovels, picks, scythes, bags, ropes, backpacks, scrolls, documents, parchments, watches, fishing rods, sixpacks of worms and some lightsources." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Let me see ... we have shovels, picks, scythes, bags, ropes, backpacks, scrolls, documents, parchments, watches, fishing rods, sixpacks of worms and some lightsources." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "I think it's about |{TIME}|. If you'd bought a watch you'd know for sure." })

-- Ported from leak nezil.npc + classic Nezil.lua/.xml (FULL BEHAVIOUR Wave 2):
-- greet/farewell/trade messages, goods/do-you-sell lines and the vial deposit
-- (leak Topic=4). Item ids verified by name in data/items/items.xml: vial 2874,
-- empty potion flask 283/284/285.
npcHandler:setMessage(MESSAGE_GREET, "Hiho |PLAYERNAME|, Nezil at your service. We {sell} {equipment} of all kinds.")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Good} bye.")
npcHandler:setMessage(MESSAGE_IDLETIMEOUT, "{Good} bye.")
npcHandler:setMessage(MESSAGE_ALREADYFOCUSED, "Hey |PLAYERNAME|, I am busy. Stand in line.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Of course, just browse through my wares. By the way, there's a {deposit} of 5 gold on empty {vials}.")
npcHandler:setMessage(MESSAGE_NEEDMONEY, "Nice joke, pauper!")

local goodsText = "Let me see ... we have shovels, picks, scythes, bags, ropes, backpacks, scrolls, documents, parchments, watches, fishing rods, sixpacks of worms and some lightsources."
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = goodsText })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = goodsText })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = goodsText })

local function addDepositKeyword(word)
	local node = keywordHandler:addKeyword({ word }, StdModule.say, { npcHandler = npcHandler, text = "I will give you 5 gold for every empty {vial}. Ok?" })
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are.", reset = true }, function(player)
		return player:getItemCount(2874) + player:getItemCount(283) + player:getItemCount(284) + player:getItemCount(285) > 0
	end, function(player)
		local count = player:getItemCount(2874) + player:getItemCount(283) + player:getItemCount(284) + player:getItemCount(285)
		player:removeItem(2874, player:getItemCount(2874))
		player:removeItem(283, player:getItemCount(283))
		player:removeItem(284, player:getItemCount(284))
		player:removeItem(285, player:getItemCount(285))
		player:addMoney(count * 5)
	end)
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "You don't have any empty {vials}.", reset = true })
	node:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Hmm, but please keep our town litter free.", reset = true })
end
addDepositKeyword("deposit")
addDepositKeyword("vial")
addDepositKeyword("flask")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelabrum", clientId = 2912, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "document", clientId = 2818, buy = 12 },
	{ itemName = "fishing rod", clientId = 3483, buy = 40, sell = 40 },
	{ itemName = "grey backpack", clientId = 2870, buy = 10 },
	{ itemName = "grey bag", clientId = 2862, buy = 4 },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "machete", clientId = 3308, buy = 6, sell = 6 },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "parchment", clientId = 2817, buy = 8 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "present", clientId = 2856, buy = 10 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scroll", clientId = 2815, buy = 5 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 10, sell = 8 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "empty potion flask", clientId = 283, sell = 5 },
	{ itemName = "empty potion flask", clientId = 284, sell = 5 },
	{ itemName = "empty potion flask", clientId = 285, sell = 5 },
	{ itemName = "vial", clientId = 2874, sell = 5 },
	{ itemName = "vial of oil", clientId = 2874, buy = 20, count = 7 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "waterskin of water", clientId = 2901, buy = 40, count = 1 },
	{ itemName = "wooden hammer", clientId = 3459, sell = 15 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
	{ itemName = "vial of water", clientId = 2874, buy = 10, count = 1 },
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
