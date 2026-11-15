local internalNpcName = "Edmund"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 472,
	lookHead = 116,
	lookBody = 114,
	lookLegs = 95,
	lookFeet = 78,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Welcome, Sir. Please, take a look and see if something beautiful catches your fancy. Ask me for a {trade} when you have ma")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bid you good day, Sir.")
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Why, certainly. Take your {time}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "<smiles> Well, it's rather a vocation than a mere {job}. I am {Rathleton}'s most renowned jeweller and watchmaker." })
keywordHandler:addKeyword({ "jewel" }, StdModule.say, { npcHandler = npcHandler, text = "Currently you can purchase wedding rings, golden amulets, and ruby necklaces. We also {buy} gold ingots." })
keywordHandler:addKeyword({ "goblet" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, our newest import! We have golden {goblets}, silver {goblets} and bronze {goblets}. All of them have space for a hand-written dedication." })
keywordHandler:addKeyword({ "talon" }, StdModule.say, { npcHandler = npcHandler, text = "We don't {trade} with them." })
keywordHandler:addKeyword({ "pearl" }, StdModule.say, { npcHandler = npcHandler, text = "There are white and black {pearls} you can {buy} or {sell}, as well as giant green and brown {pearls} which you can {sell}." })
keywordHandler:addKeyword({ "mino" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, the rough creatures that try to overrun our {city}? I have not much knowledge about them. You should visit Dr {Alaistar} {Stanton}, he collects their products and is a known field researcher." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is one full of creative and pragmatic minds. Not unlike myself. <chuckles>" })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is one full of creative and pragmatic minds. Not unlike myself. <chuckles>" })
keywordHandler:addKeyword({ "magistrate" }, StdModule.say, { npcHandler = npcHandler, text = "I do not know much about their work, but things in the {city} seem to run smoothly enough, it seems." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I don't care much for the hustle and bustle of the outside world. However, if you bring me any {gem} you find, I might surely know a way how to turn it into a unique {jewel}!" })
keywordHandler:addKeyword({ "gem" }, StdModule.say, { npcHandler = npcHandler, text = "You can {buy} and {sell} small diamonds, sapphires, rubies, emeralds and amethysts or {sell} topazes." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Of course. Ask me for a {trade} to have a look at our exquisite pieces." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Of course. Ask me for a {trade} to have a look at our exquisite pieces." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Of course. Ask me for a {trade} to have a look at our exquisite pieces." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is 6:02 am, precisely. Would you care for a wrist watch? I have one there, or could make you a most fetching one." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Master Edmund Orlond." })
keywordHandler:addKeyword({ "flint" }, StdModule.say, { npcHandler = npcHandler, text = "A quiet man. Very given to his work as a blacksmith." })
keywordHandler:addKeyword({ "christine" }, StdModule.say, { npcHandler = npcHandler, text = "Young Lady D'Albay seems a good-natured girl. She always brings me fresh cookies when she comes to marvel at my jewellery." })
keywordHandler:addKeyword({ "fyodor" }, StdModule.say, { npcHandler = npcHandler, text = "Yound Fairfax? He runs the Post Office now, I heard. He is also the editor of the Oramond Observer, a very critical paper. But ah, today's youth. <smiles mildly>" })
keywordHandler:addKeyword({ "fayla" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, she was most beautiful in her youth! Well, {time} is not kind to any of us, and since the opera house burned down, I believe she has had to resort to giving singing and piano lessons, and to selling instruments in her little shop across the plaza." })
keywordHandler:addKeyword({ "merlay" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, what a shame about young Henry {Merlay}! <shakes head> Such interesting ideas! Such marvellous golem design! If that accident hadn't cost him his life, I believe this {city} would look different today." })
keywordHandler:addKeyword({ "alaistar" }, StdModule.say, { npcHandler = npcHandler, text = "Dr {Stanton} is a most famous researcher on Oramondian flora and fauna, and a potions specialist. When he's not out collecting information, he runs a shop just over the street." })
keywordHandler:addKeyword({ "maro" }, StdModule.say, { npcHandler = npcHandler, text = "Who? No!... - Oh, and I thought he had a lovely tan, though a little coarse features! Well, perhaps I should wear my glasses in public." })
keywordHandler:addKeyword({ "mordecai" }, StdModule.say, { npcHandler = npcHandler, text = "Professor {Stanton} is unsurpassed in the art of creating runes and wands. You should visit his Magic Emporium if you wish to purchase magical equipment." })
keywordHandler:addKeyword({ "stanton" }, StdModule.say, { npcHandler = npcHandler, text = "{Mordecai} and {Alaistar} {Stanton} are renowned men in {Rathleton}, and experts of their craft. Their specialty lies with the more practical arts of magic, rune-baking and potion creation." })
keywordHandler:addKeyword({ "silas" }, StdModule.say, { npcHandler = npcHandler, text = "I heard he won quite some prizes in archer contests, and is a most succesful minotaur hunter. Naturally, it runs in the family. And bowmaking is virtually their second nature." })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, { npcHandler = npcHandler, text = "Mr Carefew was so kind as to suggest I take up my working quarters in the bank, seeing as it is the safest building, and my works are quite precious." })

npcConfig.shop = {
	{ itemName = "bounty talisman", clientId = 51978, buy = 5000 },
	{ itemName = "amber with a bug", clientId = 32624, sell = 41000 },
	{ itemName = "amber with a dragonfly", clientId = 32625, sell = 56000 },
	{ itemName = "amber", clientId = 32626, sell = 20000 },
	{ itemName = "ancient coin", clientId = 24390, sell = 350 },
	{ itemName = "black pearl", clientId = 3027, buy = 560, sell = 280 },
	{ itemName = "blue crystal shard", clientId = 16119, sell = 1500 },
	{ itemName = "blue crystal splinter", clientId = 16124, sell = 400 },
	{ itemName = "bronze goblet", clientId = 5807, buy = 2000 },
	{ itemName = "brown crystal splinter", clientId = 16123, sell = 400 },
	{ itemName = "brown giant shimmering pearl", clientId = 282, sell = 3000 },
	{ itemName = "coral brooch", clientId = 24391, sell = 750 },
	{ itemName = "crunor idol", clientId = 30055, sell = 30000 },
	{ itemName = "cyan crystal fragment", clientId = 16125, sell = 800 },
	{ itemName = "dragon figurine", clientId = 30053, sell = 45000 },
	{ itemName = "gemmed figurine", clientId = 24392, sell = 3500 },
	{ itemName = "giant amethyst", clientId = 32622, sell = 60000 },
	{ itemName = "giant emerald", clientId = 30060, sell = 90000 },
	{ itemName = "giant ruby", clientId = 30059, sell = 70000 },
	{ itemName = "giant sapphire", clientId = 30061, sell = 50000 },
	{ itemName = "giant topaz", clientId = 32623, sell = 80000 },
	{ itemName = "gold ingot", clientId = 9058, sell = 5000 },
	{ itemName = "gold nugget", clientId = 3040, sell = 850 },
	{ itemName = "golden amulet", clientId = 3013, buy = 6600 },
	{ itemName = "golden goblet", clientId = 5805, buy = 5000 },
	{ itemName = "greater guardian gem", clientId = 44604, sell = 10000 },
	{ itemName = "greater marksman gem", clientId = 44607, sell = 10000 },
	{ itemName = "greater mystic gem", clientId = 44613, sell = 10000 },
	{ itemName = "greater sage gem", clientId = 44610, sell = 10000 },
	{ itemName = "green crystal fragment", clientId = 16127, sell = 800 },
	{ itemName = "green crystal shard", clientId = 16121, sell = 1500 },
	{ itemName = "green crystal splinter", clientId = 16122, sell = 400 },
	{ itemName = "green giant shimmering pearl", clientId = 281, sell = 3000 },
	{ itemName = "guardian gem", clientId = 44603, sell = 5000 },
	{ itemName = "lesser guardian gem", clientId = 44602, sell = 1000 },
	{ itemName = "lesser marksman gem", clientId = 44605, sell = 1000 },
	{ itemName = "lesser mystic gem", clientId = 44611, sell = 1000 },
	{ itemName = "lesser sage gem", clientId = 44608, sell = 1000 },
	{ itemName = "lion figurine", clientId = 33781, sell = 10000 },
	{ itemName = "marksman gem", clientId = 44606, sell = 5000 },
	{ itemName = "mystic gem", clientId = 44612, sell = 5000 },
	{ itemName = "onyx chip", clientId = 22193, sell = 400 },
	{ itemName = "opal", clientId = 22194, sell = 500 },
	{ itemName = "ornate locket", clientId = 30056, sell = 18000 },
	{ itemName = "prismatic quartz", clientId = 24962, sell = 450 },
	{ itemName = "rainbow quartz", clientId = 25737, sell = 500 },
	{ itemName = "red crystal fragment", clientId = 16126, sell = 800 },
	{ itemName = "ruby necklace", clientId = 3016, buy = 3560 },
	{ itemName = "sage gem", clientId = 44609, sell = 5000 },
	{ itemName = "silver goblet", clientId = 5806, buy = 3000 },
	{ itemName = "skull coin", clientId = 32583, sell = 12000 },
	{ itemName = "small amethyst", clientId = 3033, buy = 400, sell = 200 },
	{ itemName = "small diamond", clientId = 3028, buy = 600, sell = 300 },
	{ itemName = "small emerald", clientId = 3032, buy = 500, sell = 250 },
	{ itemName = "small enchanted amethyst", clientId = 678, sell = 200 },
	{ itemName = "small enchanted emerald", clientId = 677, sell = 250 },
	{ itemName = "small enchanted ruby", clientId = 676, sell = 250 },
	{ itemName = "small enchanted sapphire", clientId = 675, sell = 250 },
	{ itemName = "small ruby", clientId = 3030, buy = 500, sell = 250 },
	{ itemName = "small sapphire", clientId = 3029, buy = 500, sell = 250 },
	{ itemName = "small topaz", clientId = 9057, sell = 200 },
	{ itemName = "tiger eye", clientId = 24961, sell = 350 },
	{ itemName = "unicorn figurine", clientId = 30054, sell = 50000 },
	{ itemName = "violet crystal shard", clientId = 16120, sell = 1500 },
	{ itemName = "wedding ring", clientId = 3004, buy = 990 },
	{ itemName = "white pearl", clientId = 3026, buy = 320, sell = 160 },
	{ itemName = "white silk flower", clientId = 34008, sell = 9000 },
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
