local internalNpcName = "Janz"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 143,
	lookHead = 58,
	lookBody = 119,
	lookLegs = 118,
	lookFeet = 120,
	lookAddons = 1,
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

npcHandler:setMessage(MESSAGE_GREET, "HAIL to the Warlord of the arena! |PLAYERNAME|, Hero of {Svargrond}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, Warlord of the arena, |PLAYERNAME|, Hero of {Svargrond}!")
keywordHandler:addKeyword({ "barbarian" }, StdModule.say, { npcHandler = npcHandler, text = "I am proud to be a {barbarian}, even though a civilised one of course." })
keywordHandler:addKeyword({ "bonelord" }, StdModule.say, { npcHandler = npcHandler, text = "I can't imagine what they look like." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "It could be worse I guess." })
keywordHandler:addKeyword({ "camps" }, StdModule.say, { npcHandler = npcHandler, text = "There are some {raiders} that live in primitive {camps} with little comfort." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "I visited {Carlin} once and I was very impressed. They used less wood then I'd expected but it was a marvellous town." })
keywordHandler:addKeyword({ "chakoya" }, StdModule.say, { npcHandler = npcHandler, text = "The {chakoyas} are real. My grandfather got killed by them." })
keywordHandler:addKeyword({ "chyll" }, StdModule.say, { npcHandler = npcHandler, text = "Father north wind knows best." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, { npcHandler = npcHandler, text = "I don't even understand what that means." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "The {druids} are {shamans} from {Carlin}." })
keywordHandler:addKeyword({ "shaman" }, StdModule.say, { npcHandler = npcHandler, text = "The {shamans} are great seers and healers." })
keywordHandler:addKeyword({ "dragon" }, StdModule.say, { npcHandler = npcHandler, text = "The {dragons} usually stay in their areas, so we have little trouble with them." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "I heard they are fine woodcutters." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "I heard their city is made of living trees! Imagine!" })
keywordHandler:addKeyword({ "enemy" }, StdModule.say, { npcHandler = npcHandler, text = "In our city you are safe and do not have to care about any {enemies}." })
keywordHandler:addKeyword({ "enemies" }, StdModule.say, { npcHandler = npcHandler, text = "In our city you are safe and do not have to care about any {enemies}." })
keywordHandler:addKeyword({ "everspring" }, StdModule.say, { npcHandler = npcHandler, text = "I heard this is some spot in the South which is similar to the place that expects one in the afterlife." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "A weapon that would make woodcutting easy." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "That's some evil spirit the people of the south are fearing." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "We have little use of your southern {gods}." })
keywordHandler:addKeyword({ "jarl" }, StdModule.say, { npcHandler = npcHandler, text = "Our {jarl} is a fine man. I named a cupboard after him." })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, text = "You are probably referring to our {jarl}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "I know nothing about {kings}." })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, text = "There is a {queen} in {Carlin}." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, text = "The {mines} are somewhere in the mountains. In the early days of our city, many people from {Carlin} used to work there." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "If I think about {monsters}, only an elk comes to my mind. Strange, isn't it?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Janz." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Nothing exciting has happened lately." })
keywordHandler:addKeyword({ "rumours" }, StdModule.say, { npcHandler = npcHandler, text = "Nothing exciting has happened lately." })
keywordHandler:addKeyword({ "nibelor" }, StdModule.say, { npcHandler = npcHandler, text = "Most {shamans} live there." })
keywordHandler:addKeyword({ "port hope" }, StdModule.say, { npcHandler = npcHandler, text = "I heard they used much wood, too, to build that town." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "From the tales I heard, it expect it to be a bit like {Everspring}." })
keywordHandler:addKeyword({ "svargrond" }, StdModule.say, { npcHandler = npcHandler, text = "If it were not for the wood we've gotten from {Carlin}, the city would for sure look less impressive." })
keywordHandler:addKeyword({ "raiders" }, StdModule.say, { npcHandler = npcHandler, text = "They are just greedy for all we have accomplished." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} different kinds of {furniture}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I heard {Thais} is even bigger than {Carlin}." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, text = "We have little use of your southern {gods}." })
keywordHandler:addKeyword({ "uman" }, StdModule.say, { npcHandler = npcHandler, text = "We have little use of your southern {gods}." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, text = "We have little use of your southern {gods}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "The people of {Carlin} are somewhat bothered by {Venore}." })
keywordHandler:addKeyword({ "year serpent" }, StdModule.say, { npcHandler = npcHandler, text = "That have been hard years in which we were cut off from our main wood supply. Gladly wood does not suffer much in our climate." })
keywordHandler:addKeyword({ "yeti" }, StdModule.say, { npcHandler = npcHandler, text = "They are rather rare." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling {furniture}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "ware" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "stuff" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "furniture" }, StdModule.say, { npcHandler = npcHandler, text = "Well, as you can see, I {sell} {furniture}. Ask me for a {trade} if you're interested to see my {wares}." })
keywordHandler:addKeyword({ "ice statue" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Oh, you mean these in the back here? That's a private avocation of mine. The small ice fish and the bird are my speciality. ...",
		"I'm currently trying to make a mammoth from an ice cube, but the stupid tusks always break off, it's not that easy. Maybe the knife I use is not sharp enough ...",
		"Anyhow, are you interested in buying one of my ice {statues}? I don't expect anyone buying them, but if you want to, just ask me for a {trade}.",
	},
})
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Have a look. Most {furniture} comes in handy kits. Just use them in your house to assemble the {furniture}. Do you want to see only a certain {type} of {furniture}?" })
keywordHandler:addKeyword({ "type" }, StdModule.say, { npcHandler = npcHandler, text = "I have {beds}, {chairs}, containers, decoration, {flowers}, {instruments}, {pillows}, {pottery}, {statues}, {tapestries} and {tables}. Which of those would you like to see?" })
keywordHandler:addKeyword({ "beds" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "chairs" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "containers /decoration" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "flowers" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "instruments" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "pillows" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "pottery" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "statues" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "tapestries" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
keywordHandler:addKeyword({ "tables" }, StdModule.say, { npcHandler = npcHandler, text = "Here you go." })
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, Warlord of the arena, |PLAYERNAME|, Hero of {Svargrond}!")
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
	{ itemName = "blue bed kit", clientId = 834, buy = 80 },
	{ itemName = "green bed kit", clientId = 831, buy = 80 },
	{ itemName = "red bed kit", clientId = 833, buy = 80 },
	{ itemName = "yellow bed kit", clientId = 832, buy = 80 },
	{ itemName = "goldfish bowl", clientId = 5929, buy = 50 },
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
	{ text = "Moved into a new house? I got the perfect {furniture} for you." },
}
npcType:register(npcConfig)
