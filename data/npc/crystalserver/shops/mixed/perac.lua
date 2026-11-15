local internalNpcName = "Perac"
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
	lookHead = 78,
	lookBody = 90,
	lookLegs = 68,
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

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the fletcher of Carlin. I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Perac, fletcher and {marksman} extraordinaire." })
keywordHandler:addKeyword({ "marksman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a paladin and the best {marksman} in the land." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't bother me. Go and {buy} a watch." })
keywordHandler:addKeyword({ "ghostlands" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I was there ... once. I got out before the illusions drove me mad. Better stay out of that area!" })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "ammo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Do you need arrows for a bow or bolts for a crossbow?" })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Do you need arrows for a bow or bolts for a crossbow?" })

npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Good} bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Oh, please come in. What do you need?")

npcConfig.shop = {
	{ itemName = "arrow", clientId = 3447, buy = 3 },
	{ itemName = "blue quiver", clientId = 35848, buy = 400 },
	{ itemName = "bolt", clientId = 3446, buy = 4 },
	{ itemName = "bow", clientId = 3350, buy = 400 },
	{ itemName = "crossbow", clientId = 3349, buy = 500 },
	{ itemName = "quiver", clientId = 35562, buy = 400 },
	{ itemName = "red quiver", clientId = 35849, buy = 400 },
	{ itemName = "spear", clientId = 3277, buy = 10 },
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
	{ text = "Everything a paladin needs! Come visit my shop!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
npcType:register(npcConfig)
