local internalNpcName = "Xed"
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
	lookBody = 36,
	lookLegs = 57,
	lookFeet = 97,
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

-- Classic dialogue ported from Xed.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the humble supplier for distance fighting weapons of the Ironhouse, owned by {Abran Ironeye}." })
keywordHandler:addKeyword({ "fletcher" }, StdModule.say, { npcHandler = npcHandler, text = "I am the humble supplier for distance fighting weapons of the Ironhouse, owned by {Abran Ironeye}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "People call me {Xed}, but my full {name} is Xedem." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "I don't know, maybe what you really need is a watch." })
keywordHandler:addKeyword({ "hurt" }, StdModule.say, { npcHandler = npcHandler, text = "Go to a priest. I am sure they will fix you up." })
keywordHandler:addKeyword({ "abran ironeye" }, StdModule.say, { npcHandler = npcHandler, text = "He is the owner of this market, although - just between you and me - I'm not so sure he's {honest}." })
keywordHandler:addKeyword({ "honest" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I overheard the boss discussing some {shady deals} with a man in a black cloak." })
keywordHandler:addKeyword({ "shady deals" }, StdModule.say, { npcHandler = npcHandler, text = "Something about a sword only great warlords can use and a {rare distance} fighting item." })
keywordHandler:addKeyword({ "rare distance" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, but I believe this is nothing but lies seeing that there are only a few distance fighting weapons." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = "They are a band or tribe of strange women that have nothing in common with civilized men like me." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, text = "You must be talking of the great {general} Benjamin. He saved the kingdom from {ferumbras} you know." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "We supply the archers of the {army} with distance fighting weapons." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "I heard rumours somewhere that his father was called Hugo." })
keywordHandler:addKeyword({ "xed" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah, nice {name}, eh?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I think that was the sword they were talking about. Said something about a man in Edron that could get it for him." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Some people say {Ferumbras} isn't really dead. Crazy kids!" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} items of the distance type." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "Yeah, these awful beasts. They live in the swamps near the city and in dark {dungeons}." })
keywordHandler:addKeyword({ "dungeon" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, they are all over. You never see more of them than in {Kaz}, though." })
keywordHandler:addKeyword({ "kaz" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, that's short for Kazordoon." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, text = "Do you need arrows for a bow, or bolts for a crossbow?" })
keywordHandler:addKeyword({ "ammo" }, StdModule.say, { npcHandler = npcHandler, text = "Do you need arrows for a bow, or bolts for a crossbow?" })
keywordHandler:addKeyword({ "sell crossbow" }, StdModule.say, { npcHandler = npcHandler, text = "I don't {buy} used crossbows." })
keywordHandler:addKeyword({ "sell bow" }, StdModule.say, { npcHandler = npcHandler, text = "I don't {buy} used bows." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })

npcHandler:setMessage(MESSAGE_WALKAWAY, "Goodbye, and may the gods be with you.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Greetings, Simula. Welcome to the distance fighting booth of the Ironhouse where you can {buy} bows, crossbows and ammunit")
npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye Simula, and may the gods be with you.")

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
	{ text = "Selling bows, crossbows and {ammunition}!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "amazons" }, StdModule.say, { npcHandler = npcHandler, text = "They are a band or tribe of strange women that have nothing in common with civilized men like me." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling bows, crossbows, and {ammunition}. Do you need anything?" })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Some people say {Ferumbras} isn't really dead. Crazy kids!" })
npcType:register(npcConfig)
