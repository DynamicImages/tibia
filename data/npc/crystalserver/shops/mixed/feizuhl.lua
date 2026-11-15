local internalNpcName = "Feizuhl"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 133,
	lookHead = 60,
	lookBody = 116,
	lookLegs = 62,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "I {sell} {furniture} both to the mourned and the enlightened." },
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
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, text = "It was a pleasure, pilgrim." })
keywordHandler:addKeyword({ "thanks" }, StdModule.say, { npcHandler = npcHandler, text = "It was a pleasure, pilgrim." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is an important step towards {ascension}." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is an important step towards {ascension}." })
npcHandler:setMessage(MESSAGE_GREET, "Be mourned pilgrim in flesh and welcome to the {furniture} store.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Have a look. Most {furniture} comes in handy kits. Just use them in your house to assemble the {furniture}. Do you want to see only a certain type of {furniture}?")
-- Classic dialogue ported from Feizuhl.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "statue" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} knight, goblin and minotaur {statues}." })
keywordHandler:addKeyword({ "table" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} big, small, small round and square {tables}." })
keywordHandler:addKeyword({ "chair" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} wooden, sofa, red cushioned and green cushioned {chairs}." })
keywordHandler:addKeyword({ "flower" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {flower} bowls, honey {flowers}, potted {flowers} and indoor plants." })
keywordHandler:addKeyword({ "pillow" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} small purple, green, red, blue, orange, turqoise and white {pillows}. and round blue, red, purple and turqoise {pillows}. and square blue, red, green and yellow {pillows}. and also heart {pillows}." })
keywordHandler:addKeyword({ "pottery" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} vase, coal basin, amphora and large amphora." })
keywordHandler:addKeyword({ "instruments" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} harp and piano." })
keywordHandler:addKeyword({ "decoration" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} coal basin, water pipe, birdcage, globe, pendulum clock, {table} lamp, rocking horse, globe and cuckoo clock." })
keywordHandler:addKeyword({ "tapestry" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} green, yellow, orange, red, blue and white {tapestry}." })
keywordHandler:addKeyword({ "tapestries" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} green, yellow, orange, red, blue and white {tapestry}." })
keywordHandler:addKeyword({ "container" }, StdModule.say, { npcHandler = npcHandler, text = "I seel wooden drawer, dresser, locker, large trunk, box, chest, crate, barrel and trough." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {furniture} both to the mourned and the enlightened." })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {furniture} both to the mourned and the enlightened." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the mourned Feizuhl, pilgrim." })
keywordHandler:addKeyword({ "thank" }, StdModule.say, { npcHandler = npcHandler, text = "It was a pleasure, pilgrim." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "The false prophet lead his people into damnation. Mourned shall he be." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "This is the continent of my birth, my death and also of my {ascension}, if I learn enough in my mortal days." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "If they would only see the light and follow the way of {ascension}. Thrice mourned be they." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is old. Older even then our beloved {pharaoh}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is old. Older even then our beloved {pharaoh}." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} holds the key to our {ascension}. Praised be our {pharaoh}." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} holds the key to our {ascension}. Praised be our {pharaoh}." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, text = "Only if we leave {mortality} behind will we attain {ascension}." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "The {ascension} to salvation and perhaps even to divine status." })
keywordHandler:addKeyword({ "Akh'rah Uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh}'{rah} {Uthun} is the union of the three parts that were never meant to be bound together." })
keywordHandler:addKeyword({ "Akh" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh} is our vulnerable, ageing flesh." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is an important step towards {ascension}." })
keywordHandler:addKeyword({ "Rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} is our spiritual essence." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Uthun} is our memory. Call it personality if you like." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "We are mortals and thus to be mourned, for while we are trapped in this frail form we are excluded from enlightenment and {ascension}." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "Look for the {arena} in the heart of our {city}." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "The {palace} is located in the centre of our {city}, south of the {arena}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "Look for the {temple} in the south-eastern section of {Ankrahmun}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "furniture" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {statues}, {tables}, {chairs}, {flowers}, {pillows}, {pottery}, {instruments}, {decoration}, {tapestries} and {containers}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is |{TIME}| right now." })

npcHandler:setMessage(MESSAGE_FAREWELL, "{Good} bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Good} bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "amphora", clientId = 2893, buy = 4 },
	{ itemName = "armor rack kit", clientId = 6111, buy = 90 },
	{ itemName = "barrel kit", clientId = 2523, buy = 12 },
	{ itemName = "big table kit", clientId = 2314, buy = 30 },
	{ itemName = "birdcage kit", clientId = 2976, buy = 50 },
	{ itemName = "blue footboard", clientId = 32482, buy = 40 },
	{ itemName = "blue headboard", clientId = 32473, buy = 40 },
	{ itemName = "blue pillow", clientId = 2394, buy = 25 },
	{ itemName = "blue tapestry", clientId = 2659, buy = 25 },
	{ itemName = "bookcase kit", clientId = 6370, buy = 70 },
	{ itemName = "box", clientId = 2469, buy = 10 },
	{ itemName = "canopy footboard", clientId = 32490, buy = 40 },
	{ itemName = "canopy headboard", clientId = 32481, buy = 40 },
	{ itemName = "chest", clientId = 2472, buy = 10 },
	{ itemName = "chimney kit", clientId = 7860, buy = 200 },
	{ itemName = "coal basin kit", clientId = 2806, buy = 25 },
	{ itemName = "cot footboard", clientId = 32486, buy = 40 },
	{ itemName = "cot headboard", clientId = 32477, buy = 40 },
	{ itemName = "crate", clientId = 2471, buy = 10 },
	{ itemName = "cuckoo clock", clientId = 2664, buy = 40 },
	{ itemName = "drawer kit", clientId = 2433, buy = 18 },
	{ itemName = "dresser kit", clientId = 2441, buy = 25 },
	{ itemName = "empty goldfish bowl", clientId = 5928, buy = 50 },
	{ itemName = "flower bowl", clientId = 2983, buy = 6 },
	{ itemName = "globe kit", clientId = 2998, buy = 50 },
	{ itemName = "goblin statue kit", clientId = 2030, buy = 50 },
	{ itemName = "god flowers", clientId = 2981, buy = 5 },
	{ itemName = "green cushioned chair kit", clientId = 2378, buy = 40 },
	{ itemName = "green footboard", clientId = 32483, buy = 40 },
	{ itemName = "green headboard", clientId = 32474, buy = 40 },
	{ itemName = "green pillow", clientId = 2396, buy = 25 },
	{ itemName = "green tapestry", clientId = 2647, buy = 25 },
	{ itemName = "hammock foot section", clientId = 32487, buy = 40 },
	{ itemName = "hammock head section", clientId = 32478, buy = 40 },
	{ itemName = "harp kit", clientId = 2963, buy = 50 },
	{ itemName = "heart pillow", clientId = 2393, buy = 30 },
	{ itemName = "honey flower", clientId = 2984, buy = 5 },
	{ itemName = "indoor plant kit", clientId = 2982, buy = 8 },
	{ itemName = "knight statue kit", clientId = 2025, buy = 50 },
	{ itemName = "large amphora kit", clientId = 2904, buy = 50 },
	{ itemName = "locker kit", clientId = 2449, buy = 30 },
	{ itemName = "minotaur statue kit", clientId = 2029, buy = 50 },
	{ itemName = "orange tapestry", clientId = 2653, buy = 25 },
	{ itemName = "oven kit", clientId = 6355, buy = 80 },
	{ itemName = "pendulum clock kit", clientId = 2445, buy = 75 },
	{ itemName = "piano kit", clientId = 2959, buy = 200 },
	{ itemName = "picture", clientId = 2639, buy = 50 },
	{ itemName = "picture", clientId = 2640, buy = 50 },
	{ itemName = "picture", clientId = 2641, buy = 50 },
	{ itemName = "potted flower", clientId = 2985, buy = 5 },
	{ itemName = "purple tapestry", clientId = 2644, buy = 25 },
	{ itemName = "red cushioned chair kit", clientId = 2374, buy = 40 },
	{ itemName = "red footboard", clientId = 32484, buy = 40 },
	{ itemName = "red headboard", clientId = 32475, buy = 40 },
	{ itemName = "red pillow", clientId = 2395, buy = 25 },
	{ itemName = "red tapestry", clientId = 2656, buy = 25 },
	{ itemName = "rocking chair kit", clientId = 2382, buy = 25 },
	{ itemName = "rocking horse kit", clientId = 2998, buy = 30 },
	{ itemName = "round blue pillow", clientId = 2398, buy = 25 },
	{ itemName = "round purple pillow", clientId = 2400, buy = 25 },
	{ itemName = "round red pillow", clientId = 2399, buy = 25 },
	{ itemName = "round table kit", clientId = 2316, buy = 25 },
	{ itemName = "round turquoise pillow", clientId = 2401, buy = 25 },
	{ itemName = "simple footboard", clientId = 32488, buy = 40 },
	{ itemName = "simple headboard", clientId = 32479, buy = 40 },
	{ itemName = "small blue pillow", clientId = 2389, buy = 20 },
	{ itemName = "small green pillow", clientId = 2387, buy = 20 },
	{ itemName = "small orange pillow", clientId = 2390, buy = 20 },
	{ itemName = "small purple pillow", clientId = 2386, buy = 20 },
	{ itemName = "small red pillow", clientId = 2388, buy = 20 },
	{ itemName = "small table kit", clientId = 2319, buy = 20 },
	{ itemName = "small turquoise pillow", clientId = 2391, buy = 20 },
	{ itemName = "small white pillow", clientId = 2392, buy = 20 },
	{ itemName = "sofa chair kit", clientId = 2366, buy = 55 },
	{ itemName = "square table kit", clientId = 2315, buy = 25 },
	{ itemName = "straw mat foot section", clientId = 32489, buy = 40 },
	{ itemName = "straw mat head section", clientId = 32480, buy = 40 },
	{ itemName = "table lamp kit", clientId = 2934, buy = 35 },
	{ itemName = "telescope kit", clientId = 3485, buy = 70 },
	{ itemName = "treasure chest", clientId = 2478, buy = 1000 },
	{ itemName = "trophy stand", clientId = 872, buy = 50 },
	{ itemName = "trough kit", clientId = 2524, buy = 7 },
	{ itemName = "trunk kit", clientId = 2483, buy = 10 },
	{ itemName = "vase", clientId = 2876, buy = 3 },
	{ itemName = "venorean cabinet kit", clientId = 18015, buy = 90 },
	{ itemName = "venorean drawer kit", clientId = 18019, buy = 40 },
	{ itemName = "venorean wardrobe kit", clientId = 18017, buy = 50 },
	{ itemName = "wall mirror", clientId = 2638, buy = 40 },
	{ itemName = "water pipe", clientId = 2980, buy = 40 },
	{ itemName = "weapon rack kit", clientId = 6109, buy = 90 },
	{ itemName = "white tapestry", clientId = 2667, buy = 25 },
	{ itemName = "wooden chair kit", clientId = 2360, buy = 15 },
	{ itemName = "yellow footboard", clientId = 32485, buy = 40 },
	{ itemName = "yellow headboard", clientId = 32476, buy = 40 },
	{ itemName = "yellow pillow", clientId = 900, buy = 25 },
	{ itemName = "yellow tapestry", clientId = 2650, buy = 25 },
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
