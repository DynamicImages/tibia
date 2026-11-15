local npcName = "John"
local npcType = Game.createNpcType("John (Bounac)")
local npcConfig = {}

npcConfig.name = npcName
npcConfig.description = npcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 1245,
	lookHead = 40,
	lookBody = 0,
	lookLegs = 99,
	lookFeet = 28,
	lookAddons = 3,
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
npcHandler:setMessage(MESSAGE_GREET, "Good evening, sorry but it's already quite late and I'm technically on vacation... please make it quick!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye for now!")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is {John}, nice to meet you! Even if... it's a bit late, don't you think? Quite late indeed." })
keywordHandler:addKeyword({ "john" }, StdModule.say, { npcHandler = npcHandler, text = "That would be me. I was bitten by a snake, that's why I have to take a bath in a lake beneath {Bounac} just as Lesh told me." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the local carpenter." })
keywordHandler:addKeyword({ "bounac" }, StdModule.say, { npcHandler = npcHandler, text = "{Bounac} is an excellent place to live, don't you agree? Of course you do." })
keywordHandler:addKeyword({ "fragments" }, StdModule.say, { npcHandler = npcHandler, text = "{Fragments}... you say? I have quite a fragmented back, hopping down here all the way from the mountain just to get a moment of peace here in that well. So - if you'd kindly leave me recure in peace, thanks!" })
keywordHandler:addKeyword({ "lesh the seer" }, StdModule.say, { npcHandler = npcHandler, text = "Lesh is our seer, a strange guy but he knows his stuff around nature and its hazards." })
keywordHandler:addKeyword({ "onfroi" }, StdModule.say, { npcHandler = npcHandler, text = "{Onfroi} will heal you, sure. But try to go to him to treat a simple snake bite. He will turn you away! Go to Lesh for that." })
keywordHandler:addKeyword({ "kesar the younger" }, StdModule.say, { npcHandler = npcHandler, text = "As for me porsonally, Kesar is the {king} and rightful ruler of these lands, I have no doubts about him." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "As for me porsonally, Kesar is the {king} and rightful ruler of these lands, I have no doubts about him." })
keywordHandler:addKeyword({ "wes the smith" }, StdModule.say, { npcHandler = npcHandler, text = "Wes is a good friend of mine. He's probably the best blacksmith I know." })
keywordHandler:addKeyword({ "dal the huntress" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Dal hunts all sorts of creatures and provides for the people of {Bounac}. In turn some of the people of {Bounac} also seem to be on the hunt... ...",
		"...on the hunt for Dal's attention.",
	},
})
keywordHandler:addKeyword({ "jehan the baker" }, StdModule.say, { npcHandler = npcHandler, text = "I am the local carpenter." })
keywordHandler:addKeyword({ "fral the butcher" }, StdModule.say, { npcHandler = npcHandler, text = "Fral is this town's butcher." })
keywordHandler:addKeyword({ "evrard the miller" }, StdModule.say, { npcHandler = npcHandler, text = "Evrard, yes, our local miller. Honest type." })
keywordHandler:addKeyword({ "innkeeper alphonse" }, StdModule.say, { npcHandler = npcHandler, text = "Alphonse runs the local inn, the Lionheart just south of town." })
keywordHandler:addKeyword({ "augustin" }, StdModule.say, { npcHandler = npcHandler, text = "{Augustin} {trades} a lot of exotic wares." })
keywordHandler:addKeyword({ "yselda" }, StdModule.say, { npcHandler = npcHandler, text = "Ah yes, {Yselda}. All but lost yet ever remembered by the people of {Bounac}." })
keywordHandler:addKeyword({ "siege" }, StdModule.say, { npcHandler = npcHandler, text = "I used to stay away from politics but times have changed it seems." })
keywordHandler:addKeyword({ "drume" }, StdModule.say, { npcHandler = npcHandler, text = "I used to stay away from politics but times have changed it seems." })
keywordHandler:addKeyword({ "fugue" }, StdModule.say, { npcHandler = npcHandler, text = "I used to stay away from politics but times have changed it seems." })

npcConfig.shop = {
	{ clientId = 36951, buy = 10000 },
	{ clientId = 36952, buy = 10000 },
	{ clientId = 36953, buy = 10000 },
	{ clientId = 36954, buy = 10000 },
	{ clientId = 36955, buy = 10000 },
	{ clientId = 36956, buy = 10000 },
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
