local internalNpcName = "Bashira"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 78,
	lookBody = 63,
	lookLegs = 97,
	lookFeet = 76,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Welcome to Ab'Dendriel's store for general {goods}." },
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

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "{Good} bye, |PLAYERNAME|." })

npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} Bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May God show you the path, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Of course, just browse through my {offers}.")

-- Classic dialogue ported from data/npc/scripts/Bashira.lua (dialect-residual
-- sweep): the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} various {equipment} and {buy} some {stuff}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, parchments, documents, watches, various sources of {light}, fishing rods and worms." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, parchments, documents, watches, various sources of {light}, fishing rods and worms." })
keywordHandler:addKeyword({ "light" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, candelabra, and oil." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Bashira Darkmark." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} has some capable fighters, allthough they lack the grace of an elf." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The people of {thais} boast about their mighty kingdom, but eventually their short lives will doom everything they buld." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Their merchants have no patience and all to fast they loose their masks of friedlyness." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, text = "His presence here is a waste of space and talking to or even about him a waste of {time}." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, text = "He is quite amusing for a {human}." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "That's our race." })
keywordHandler:addKeyword({ "dwar" }, StdModule.say, { npcHandler = npcHandler, text = "They have some talent in mining and smithing." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "They have nothing to give us." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, text = "They are lazy and clumsy. We should use {dwarfs} instead." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "Their magic is almost as impressive as their egos." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "Without us and our tools nothing would work in this town." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "Useless leafeaters." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "They left; perhaps we should do that, too." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "A stupid {Cenath}-myth." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "He may scare the treedwellers or the big-mouthes above, but not the {Kuridai}." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "One god of many. They are all alike and of no use." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Buy} a watch." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I am not dealing with {food}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "Water hoses, pitchforks, presents, buckets, bottles, and the like." })
-- Full-phrase forms from the leaked bashira.npc; the fragment keys above
-- ("dwar", "human", "good") stay untouched.
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, parchments, documents, watches, various sources of {light}, fishing rods and worms." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other {stuff}." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "They have some talent in mining and smithing." })
keywordHandler:addKeyword({ "humans" }, StdModule.say, { npcHandler = npcHandler, text = "They have nothing to give us." })

-- Vial deposit (leak bashira.npc Topic=4; classic Bashira.lua callback).
-- Item ids verified by name in items.xml: vial 2874, empty potion flask
-- 283/284/285, all at 5 gold. The leak's success line carries the total
-- ("Here you are ... %P gold."); StdModule.say has no amount placeholder,
-- so the static form is used.
local function addDepositKeyword(word)
	local node = keywordHandler:addKeyword({ word }, StdModule.say, { npcHandler = npcHandler, text = "I will pay you 5 gold for every empty {vial}. Ok?" })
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
	node:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Hmm, but please keep Tibia litter free.", reset = true })
end
addDepositKeyword("deposit")
addDepositKeyword("vial")
addDepositKeyword("flask")

npcHandler:setMessage(MESSAGE_ALREADYFOCUSED, "Wait one moment, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_IDLETIMEOUT, "Asha Thrazi.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcConfig.shop = {
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelabrum", clientId = 2911, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "cup", clientId = 2881, buy = 2 },
	{ itemName = "document", clientId = 2818, buy = 12 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150, sell = 40 },
	{ itemName = "green backpack", clientId = 2865, buy = 20 },
	{ itemName = "green bag", clientId = 2857, buy = 4 },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "machete", clientId = 3308, buy = 35, sell = 6 },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "parchment", clientId = 2817, buy = 8 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "plate", clientId = 2905, buy = 6 },
	{ itemName = "present", clientId = 2856, buy = 10 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scroll", clientId = 2815, buy = 5 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 50, sell = 8 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "vial", clientId = 2874, sell = 5 },
	{ itemName = "vial of oil", clientId = 2874, buy = 20, count = 7 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "waterskin of water", clientId = 2901, buy = 10, count = 1 },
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
