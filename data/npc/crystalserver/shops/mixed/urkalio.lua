local internalNpcName = "Urkalio"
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
	lookHead = 97,
	lookBody = 59,
	lookLegs = 120,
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

-- Classic dialogue ported from Urkalio.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = 'I am responsible for the Hard Rock {Pits} {Tavern}.' })
keywordHandler:addKeyword({ "upper part" }, StdModule.say, { npcHandler = npcHandler, text = 'If you can\'t stand some blood and battlecrys, just go upstairs.' })
keywordHandler:addKeyword({ "pits" }, StdModule.say, { npcHandler = npcHandler, text = 'Choose your enemies with care.' })
keywordHandler:addKeyword({ "asrak" }, StdModule.say, { npcHandler = npcHandler, text = 'He\'s the best. To be the man, you\'ll have to beat the minotaur, so to say. Not that you could provoke him to a fight at all.' })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = 'I am Urkalio.' })
keywordHandler:addKeyword({ "maria" }, StdModule.say, { npcHandler = npcHandler, text = 'She\'s kind of my boss.' })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = 'No clue, it\'s equally dark down here at any {time}.' })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = 'Down here everyone is {king} as far as where his weapons reach.' })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = 'A shame they don\'t visit our {pits} for some training.' })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = 'THAT would be some attraction down here.' })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = 'I would love to see that weapon in a fight.' })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = 'Such a boring city. I wonder why anyone would live there.' })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = 'Sooner or later everyone comes here, so why bother to travel.' })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = 'I don\'t care about their \'independence war\'.' })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = 'Some came here to challenge the local champions. I can\'t say I was impressed by their skills. However, they took a few heads as trophies.' })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = 'I bet you want to hear about those {swampelves} from Shadowthorn.' })
keywordHandler:addKeyword({ "swampelves" }, StdModule.say, { npcHandler = npcHandler, text = 'If they want a fight that bad, why don\'t they just come here and fight in the {pits}?' })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = 'I sell {food} and {drinks} for the hungry and thirsty.' })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = 'I have cookies, bread, cheese, ham, and meat.' })
keywordHandler:addKeyword({ "drink" }, StdModule.say, { npcHandler = npcHandler, text = 'So do you want beer, wine, lemonade, or ... uhm ... water?' })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Welcome to the {pits} of the Hard Rock {Tavern}, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Have a good fight, |PLAYERNAME|.")

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "cookie", clientId = 3598, buy = 5 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 1, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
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
	{ text = "Enjoy a good {drink} in the Hard Rock {Tavern}!" },
	{ text = "Enjoy a good {drink} in the Hard Rock {Tavern}!." },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I sell {food} and {drinks} for the hungry and thirsty." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I sell {food} and {drinks} for the hungry and thirsty." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "I bet you want to hear about those {swampelves} from Shadowthorn." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "I am responsible for the Hard Rock {Pits} {Tavern}." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "Down here everyone is {king} as far as where his weapons reach." })
npcType:register(npcConfig)
