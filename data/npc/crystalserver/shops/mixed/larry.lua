local internalNpcName = "Larry"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 24432,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
}

npcConfig.shop = {}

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
npcHandler:setMessage(MESSAGE_FAREWELL, "{Ahoy}, matey!")
keywordHandler:addKeyword({ "hi" }, StdModule.say, { npcHandler = npcHandler, text = "Ship {ahoy}!" })
keywordHandler:addKeyword({ "ahoy" }, StdModule.say, { npcHandler = npcHandler, text = "Ship {ahoy}!" })
keywordHandler:addKeyword({ "hello" }, StdModule.say, { npcHandler = npcHandler, text = "Ship {ahoy}!" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "Kraaah!" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Kraaah!" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Kraaah!" })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, text = "Kraaah!" })
keywordHandler:addKeyword({ "corym" }, StdModule.say, { npcHandler = npcHandler, text = "Pi-Rats!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Pir-rot!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Larry. Larry. Larry." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Three sheets to the wind!" })
keywordHandler:addKeyword({ "rita" }, StdModule.say, { npcHandler = npcHandler, text = "{Rita}! Cheddar is spicy! Cheddar is spicy! Larry misses {Rita}!" })
keywordHandler:addKeyword({ "line" }, StdModule.say, { npcHandler = npcHandler, text = "{Rita}! Cheddar is spicy! Cheddar is spicy! Larry misses {Rita}!" })
keywordHandler:addKeyword({ "rhyme" }, StdModule.say, { npcHandler = npcHandler, text = "{Rita}! Cheddar is spicy! Cheddar is spicy! Larry misses {Rita}!" })
keywordHandler:addKeyword({ "sniff" }, StdModule.say, { npcHandler = npcHandler, text = "Venore! Smuggler! Venore!" })
keywordHandler:addKeyword({ "queso" }, StdModule.say, { npcHandler = npcHandler, text = "Krah! Poor {Queso}! Krah!" })
keywordHandler:addKeyword({ "ra'clette" }, StdModule.say, { npcHandler = npcHandler, text = "Witch! Powerful! Witch!" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Clock. Clock. Clock." })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, text = "Gold! Gems! Krah!" })

npcType:register(npcConfig)
