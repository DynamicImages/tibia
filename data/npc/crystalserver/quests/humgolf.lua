local internalNpcName = "Humgolf"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 69,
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

local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "farmine") then
		if player:getStorageValue(TheNewFrontier.Questline) == 14 then
			if player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 1 then
				npcHandler:say("Bah, Farmine here, Farmine there. Is there nothing else than Farmine to talk about these days? Hrmpf, whatever. So {what do} you want?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			elseif player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 2 then
				npcHandler:say("You are here to apologise? Have you got anything that would make me reconsider my decision never to talk to you again about this subject?", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
		end
	elseif MsgContains(message, "flatter") and npcHandler:getTopic(playerId) == 1 then
		if player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 1 and player:getStorageValue(TheNewFrontier.Mission05.HumgolfKeyword) == 1 then
			npcHandler:say("Yeah, of course they can't do without my {worms}. Mining and {worms} go hand in hand. Well, in the case of the {worms} it is only an imaginary hand of course. I'll send them some of my finest {worms}.", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Humgolf, 3)
		end
	elseif MsgContains(message, "threaten") and npcHandler:getTopic(playerId) == 1 then
		if player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 1 and player:getStorageValue(TheNewFrontier.Mission05.HumgolfKeyword) == 2 then
			npcHandler:say("Hah! Now you talk like a dwarf! That's the spirit! Of course you can have some of my {worms}. I'll send a bunch to Farmine as soon as possible.", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Humgolf, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 and player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 2 and player:removeItem(10026, 1) then
			npcHandler:say("Uh, how cute! Look how he's snapping for my fingers! You really know how to make an old dwarf happy! Well, so let's try again. Why do you think I should send my precious {worms} to Farmine?", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Humgolf, 1)
			npcHandler:setTopic(playerId, 1)
		end
	else
		if player:getStorageValue(TheNewFrontier.Questline) == 14 and player:getStorageValue(TheNewFrontier.Mission05.Humgolf) == 1 then
			npcHandler:say("I don't think that's a very convincing argument. I have nothing more to say about {farmine}.", npc, creature)
			player:setStorageValue(TheNewFrontier.Mission05.Humgolf, 2)
		end
	end
	return true
end

-- Classic dialogue ported from data/npc/scripts/Humgolf.lua (dialect-residual c4u):
-- the full Kazordoon lore set; the New Frontier Mission05 flow above stands.
keywordHandler:addKeyword({ "drilling licence" }, StdModule.say, { npcHandler = npcHandler, text = "I am not allowed to sell {worms} to people without a formular 007 licence to drill or a 0815 {artist licence}." })
keywordHandler:addKeyword({ "artist licence" }, StdModule.say, { npcHandler = npcHandler, text = "It's a special licence for artists. It was only used once as I sold a white worm to Frietsiek and Yor." })
keywordHandler:addKeyword({ "technomancer" }, StdModule.say, { npcHandler = npcHandler, text = "GO AWAY! I heard they think of replacing {worms} with machines. That is an OUTRAGE!" })
keywordHandler:addKeyword({ "pyromancer" }, StdModule.say, { npcHandler = npcHandler, text = "Hotheads." })
keywordHandler:addKeyword({ "stonegolem" }, StdModule.say, { npcHandler = npcHandler, text = "Too hard to be gnawed away by even the finest worm." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "I like the mines best." })
keywordHandler:addKeyword({ "geomancer" }, StdModule.say, { npcHandler = npcHandler, text = "They have an understanding of {worms}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "A true enemy of the {worms}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Silly fairy tale." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "If you own a good worm you need nothing else" })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, text = "They are stupid and ugly." })
keywordHandler:addKeyword({ "colossus" }, StdModule.say, { npcHandler = npcHandler, text = "Never was up there to look at it." })
keywordHandler:addKeyword({ "big old" }, StdModule.say, { npcHandler = npcHandler, text = "The mountain seems tasty as far as my {worms} are concerned." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, text = "Many noisy pepole down here are scaring my {worms}." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, text = "That guy is a {monster}! I despise rotwormkillers." })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, text = "The {emperor} should spend more {money} on rotworm husbandry." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "Unwormish creatures they are." })
keywordHandler:addKeyword({ "jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "His tavern is too crowded and too bright for a dwarf with taste like me." })
keywordHandler:addKeyword({ "maryza" }, StdModule.say, { npcHandler = npcHandler, text = "Don't like the way she looks at my {worms}." })
keywordHandler:addKeyword({ "kruzak" }, StdModule.say, { npcHandler = npcHandler, text = "The {emperor} should spend more {money} on rotworm husbandry." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "More nice beneath this noisy green surface." })
keywordHandler:addKeyword({ "worms" }, StdModule.say, { npcHandler = npcHandler, text = "They are so cute and so intelligent." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "They are not cute and not intelligent." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "They are not worth to be mentioned." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, text = "Home of the {worms}, home of my people, too." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, text = "Only a rotting {plant} is a good {plant}." })
keywordHandler:addKeyword({ "kroox" }, StdModule.say, { npcHandler = npcHandler, text = "Poor guy, has lost his {drilling licence} for drinking." })
keywordHandler:addKeyword({ "bezil" }, StdModule.say, { npcHandler = npcHandler, text = "Always chatting. How can someone talk that much?" })
keywordHandler:addKeyword({ "nezil" }, StdModule.say, { npcHandler = npcHandler, text = "Always chatting. How can someone talk that much?" })
keywordHandler:addKeyword({ "uzgod" }, StdModule.say, { npcHandler = npcHandler, text = "We are trading now and then. Fine dwarf he is." })
keywordHandler:addKeyword({ "etzel" }, StdModule.say, { npcHandler = npcHandler, text = "Does a worm need spells to work his kind of magic? I do neither." })
keywordHandler:addKeyword({ "motos" }, StdModule.say, { npcHandler = npcHandler, text = "That guy is a {monster}! I despise rotwormkillers." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, text = "If he'd live today he'd be a rotwormtamer like me." })
keywordHandler:addKeyword({ "duria" }, StdModule.say, { npcHandler = npcHandler, text = "Thinks she's to good to talk to rotwormtamers." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "{What} by the worm are you talking about?" })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, text = "{gold} is one of the things my {worms} can unearth." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Humgolf Molesight, Son of {Earth}, from the Molten Rock." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "Where {earth} is giving, {fire} is taking. That's the way of the elements." })
keywordHandler:addKeyword({ "0815" }, StdModule.say, { npcHandler = npcHandler, text = "It's a special licence for artists. It was only used once as I sold a white worm to Frietsiek and Yor." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "Can't say I like it much." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "They should remember old dwarfish rotworm tactics. Think like a worm and the battle is almost won." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "I am here to {help} the {worms}, not the fools." })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, text = "{What} by the worm are you talking about?" })
keywordHandler:addKeyword({ "what" }, StdModule.say, { npcHandler = npcHandler, text = "{What} by the worm are you talking about?" })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, text = "{gold} is one of the things my {worms} can unearth." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} does not matter to a dwarf who understands the ways of the worm." })
keywordHandler:addKeyword({ "fish" }, StdModule.say, { npcHandler = npcHandler, text = "Go away with that waterthing!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am chief rotwormtamer of {Kazordoon}. I sell rotworms and buy meat and tasty, fresh rats for my {worms}." })
keywordHandler:addKeyword({ "orc" }, StdModule.say, { npcHandler = npcHandler, text = "They are even more stupid and ugly than {minotaurs}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The worm does not care about {gods}, why should I?" })
keywordHandler:addKeyword({ "007" }, StdModule.say, { npcHandler = npcHandler, text = "I am not allowed to sell {worms} to people without a formular 007 licence to drill or a 0815 {artist licence}." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "Who needs {news} if the old things are still good enough?" })


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Come, come my little babies... food for you!" },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "buy rotworm" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to buy a rotworm?" })
keywordHandler:addKeyword({ "humans" }, StdModule.say, { npcHandler = npcHandler, text = "They are not cute and not intelligent." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, text = "They are stupid and ugly." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Who needs {news} if the old things are still good enough?" })
keywordHandler:addKeyword({ "orcs" }, StdModule.say, { npcHandler = npcHandler, text = "They are even more stupid and ugly than {minotaurs}." })
keywordHandler:addKeyword({ "sell fish" }, StdModule.say, { npcHandler = npcHandler, text = "Go away with that waterthing!" })
keywordHandler:addKeyword({ "stone golem" }, StdModule.say, { npcHandler = npcHandler, text = "Too hard to be gnawed away by even the finest worm." })
keywordHandler:addKeyword({ "what do" }, StdModule.say, { npcHandler = npcHandler, text = "{What} by the worm are you talking about?" })
npcHandler:setMessage(MESSAGE_GREET, "|PLAYERNAME|, good day .. or night, whatever.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "meat", clientId = 3577, sell = 2 },
	{ itemName = "ham", clientId = 3582, sell = 4 },
	{ itemName = "dead rat", clientId = 3994, sell = 2 },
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


-- npcType registering the npcConfig table
npcType:register(npcConfig)
