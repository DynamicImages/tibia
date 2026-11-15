local internalNpcName = "Jezzara"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 138,
	lookHead = 3,
	lookBody = 44,
	lookLegs = 91,
	lookFeet = 97,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "{Food} of various kinds, have a look." },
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
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "dwarfes" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarves} are not really fond of the endless sands of the desert. I must say I can't blame them for it." })
keywordHandler:addKeyword({ "elfes" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} don't like this land too much so we have little contact with them." })
keywordHandler:addKeyword({ "false gods" }, StdModule.say, { npcHandler = npcHandler, text = "As far as I understand the gods worshipped by other nations are nothing but imposters." })
keywordHandler:addKeyword({ "fruit" }, StdModule.say, { npcHandler = npcHandler, text = "I have oranges, bananas, grapes, pumpkins and melons. What do you want?" })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "Those who follow the {pharaoh} might become {undead} one day." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "Those who follow the {pharaoh} might become {undead} one day." })
npcHandler:setMessage(MESSAGE_GREET, "Be mourned pilgrim in flesh. Talking of flesh, maybe you'd enjoy some {food}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "May enlightenment be your path.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May enlightenment be your path.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Sure, take a look at my {offers}.")
-- Classic dialogue ported from Jezzara.lua (dialect-residual c1a):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, text = "Well its just the {Akh}, the {Rah} and the Unthun." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} don't like this land too much so we have little contact with them." })
keywordHandler:addKeyword({ "oldpharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "He was entombed in {undead} state. It is said that this will finally teach him to to strive for {ascension}." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarves} are not really fond of the endless sands of the desert. I must say I can't blame them for it." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "This city is a safe haven that gives shelter from the dangers of the desert." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, text = "The priests teach that {mortality} is a curse. I find it hard to understand but the priests will know best." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "{Ascension} is difficult to achive. Too difficult to achieve as long as you are still alive." })
keywordHandler:addKeyword({ "vegetable" }, StdModule.say, { npcHandler = npcHandler, text = "I have carrots and tomatoes. What do you want?" })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "We are usually not allowed to travel that far without explicit permission, so we know this city mostly from the tales of travellers." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "The {pharaoh} is our godking and the founder of our religion." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarves} are not really fond of the endless sands of the desert. I must say I can't blame them for it." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "I know little of his teachings. The priests say his conclusions were inconsequent." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} can be found in the northeast of the city." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, text = "I am not afraid of something that attacks only my physical form. But they stay away from the city anyway." })
keywordHandler:addKeyword({ "chosen" }, StdModule.say, { npcHandler = npcHandler, text = "The {chosen} are those who are granted {undeath} after a life of service to the {pharaoh}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The cities of the Tibian continent have little contact with us." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "The cities of the Tibian continent have little contact with us." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "This continent is very diverse. There are deserts and mountains as well as a large jungle region." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "The {palace} is where the mighty {pharaoh} resides." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "The world can be a dangerous place for the whole of the {Akh}'{rah} {Uthun}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The cities of the Tibian continent have little contact with us." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "The cities of the Tibian continent have little contact with us." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "{Dwarves} are not really fond of the endless sands of the desert. I must say I can't blame them for it." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} don't like this land too much so we have little contact with them." })
keywordHandler:addKeyword({ "false" }, StdModule.say, { npcHandler = npcHandler, text = "As far as I understand the gods worshipped by other nations are nothing but imposters." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "Those who follow the {pharaoh} might become {undead} one day." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Uthun} is the sentient part of all living things." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "The priests say we are to be mourned while we are still alive." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "Sometimes spectacular battles are fought in the local {arena}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "fruid" }, StdModule.say, { npcHandler = npcHandler, text = "I have oranges, bananas, grapes, pumpkins and melons. What do you want?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am the mourned Jezzara." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "You can {buy} watches here in the markethall." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {food} of various kinds." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} don't like this land too much so we have little contact with them." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, text = "That is the body." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} is the spiritual part of a being." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you meat, ham, salmon, fish, {fruits} and {vegetables}." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "banana", clientId = 3587, buy = 5 },
	{ itemName = "bulb of garlic", clientId = 8197, buy = 3 },
	{ itemName = "carrot", clientId = 3595, buy = 8 },
	{ itemName = "dragon ham", clientId = 3583, buy = 25 },
	{ itemName = "fish", clientId = 3578, buy = 6 },
	{ itemName = "grapes", clientId = 3592, buy = 8 },
	{ itemName = "ham", clientId = 3582, buy = 15 },
	{ itemName = "jalapeno pepper", clientId = 8016, buy = 2 },
	{ itemName = "meat", clientId = 3577, buy = 10 },
	{ itemName = "melon", clientId = 3593, buy = 13 },
	{ itemName = "onion", clientId = 8015, buy = 2 },
	{ itemName = "orange", clientId = 3586, buy = 9 },
	{ itemName = "pumpkin", clientId = 3594, buy = 10 },
	{ itemName = "salmon", clientId = 3579, buy = 7 },
	{ itemName = "tomato", clientId = 3596, buy = 10 },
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
