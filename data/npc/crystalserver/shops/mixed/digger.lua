local internalNpcName = "Digger"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 9,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They call me {Digger}, that fine with me." })
keywordHandler:addKeyword({ "frans" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think the {FRANS} is bugged." })
keywordHandler:addKeyword({ "digger" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So what?" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling some {potions}." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The way of the magicwielder is the only way to true power." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The way of the magicwielder is the only way to true power." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the {magic} {market}. Just have a look around." })
keywordHandler:addKeyword({ "market" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the {magic} {market}. Just have a look around." })
keywordHandler:addKeyword({ "vladruc" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Better don't cross the master!" })
keywordHandler:addKeyword({ "urghain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Better don't cross the master!" })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "An upstart of minor skills and great ambitions." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just a knights' legend." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "potion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "fluid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })

npcHandler:setMessage(MESSAGE_GREET, "Oh, |PLAYERNAME| is that you? You look inconveniently healthy.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "empty potion flask", clientId = 283, sell = 5 },
	{ itemName = "empty potion flask", clientId = 284, sell = 5 },
	{ itemName = "empty potion flask", clientId = 285, sell = 5 },
	{ itemName = "great health potion", clientId = 239, buy = 225 },
	{ itemid = 238, clientId = 238, buy = 158 },
	{ itemName = "great spirit potion", clientId = 7642, buy = 254 },
	{ itemName = "health potion", clientId = 266, buy = 50 },
	{ itemName = "mana potion", clientId = 268, buy = 56 },
	{ itemName = "strong health potion", clientId = 236, buy = 115 },
	{ itemName = "strong mana potion", clientId = 237, buy = 108 },
	{ itemName = "ultimate health potion", clientId = 7643, buy = 379 },
	{ itemName = "vial", clientId = 2874, sell = 5 },
	{ itemName = "vial of life fluid", clientId = 2874, buy = 60, count = 10 },
	{ itemName = "vial of mana fluid", clientId = 2874, buy = 55, count = 7 },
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
	{ text = "Selling {potions} for humans and poison for undead creatures." },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "flask" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
keywordHandler:addKeyword({ "vial" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You may be interested in my life and mana {fluids}." })
npcType:register(npcConfig)
