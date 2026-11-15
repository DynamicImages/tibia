local internalNpcName = "Lector"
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
	lookHead = 79,
	lookBody = 38,
	lookLegs = 0,
	lookFeet = 68,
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

keywordHandler:addKeyword({ "meat" }, StdModule.say, { npcHandler = npcHandler, text = "I can offer you ham or {meat}. If you'd like to check the quality of my wares, ask me for a {trade}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the {butcher}. I am selling delicious {meat}." })
keywordHandler:addKeyword({ "butcher" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the {butcher}. I am selling delicious {meat}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {father} named me Lector." })
keywordHandler:addKeyword({ "father" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {father}, Hannibal, was the royal cook. He died some years ago in an attack of the evil Ferumbras." })
keywordHandler:addKeyword({ "graveyard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heared, the {mausoleum} is haunted!" })
keywordHandler:addKeyword({ "mausoleum" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heared, the {mausoleum} is haunted!" })
keywordHandler:addKeyword({ "dragon steak" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Dragon steak} was the favourite meal of {Tark Trueblade}." })
keywordHandler:addKeyword({ "tark trueblade" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Tark Trueblade} was the greatest dragonslayer of all. I heared, he died in a battle with an ancient dragon lord." })
keywordHandler:addKeyword({ "ghostlands" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A bloody place with a bloody history. I wonder if it realy drove people mad or if it just attracted those already disbalanced in their minds." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you ham or {meat}. Dragon steaks are out. <giggle>" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you ham or {meat}. Dragon steaks are out. <giggle>" })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you ham or {meat}. Dragon steaks are out. <giggle>" })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you looking for {food}? I can offer you ham or {meat}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is exactly |{TIME}|." })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you ham or {meat}. Dragon steaks are out. <giggle>" })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you ham or {meat}. Dragon steaks are out. <giggle>" })
npcHandler:setMessage(MESSAGE_GREET, "Welcome to my humble {meat} shop, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Please come and {buy} again, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Of course, take a good look at my {meat}.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Please come and {buy} again.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "ham", clientId = 3582, buy = 6 },
	{ itemName = "meat", clientId = 3577, buy = 3 },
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
