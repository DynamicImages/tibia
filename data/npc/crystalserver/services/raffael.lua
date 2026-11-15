local internalNpcName = "Raffael"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	-- The classic's shop voices (the crystal carried one generic bank line).
	{ text = "Get your shovels, ropes and torches here!" },
	{ text = "Do you need health {potions}, young knight? All the {potions} you could wish for are here!" },
	{ text = "Aaaaaall basic {equipment} for your adventure at Raffael's!" },
	-- The one transcript idle line the serving voices lacked.
	{ text = "Out of arrows or spears, young paladin? Get them in my tent!" },
	{ text = "If you don't want to spend your money, I can also deposit it on your bank account for you. Or even better, withdraw it so you can shop!" },
	{ text = "Lost in the dark and out of mana to cast a light spell? Buy a torch now!" },
	{ text = "Cheapest offers on the whole island! - Well, the only offers!" },
	{ text = "Special offers for {premium} customers!" },
	{ text = "Don't leave for {mainland} without stopping by!" },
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Parse bank
	npc:parseBank(message, npc, creature, npcHandler)
	-- Parse guild bank
	npc:parseGuildBank(message, npc, creature, playerId, npcHandler)
	-- Normal messages
	npc:parseBankMessages(message, npc, creature, npcHandler)
	return true
end

-- Dialogue from the s2ward wiki transcript (Isle_of_Destiny/Raffael.txt),
-- as root keywords in the file's StdModule idiom. Keyword processing runs
-- before the default callback, so these never disturb bank parsing.
-- Deliberately NOT keywords: "bank", "transfer", "advanced" (the bank
-- mechanism owns that vocabulary; transcript lines for them describe
-- mainland-only bank functions the serving mechanism already handles)
-- and "trade" (the NPC system owns the shop window). Greet/farewell stay
-- the serving classic bank lines (already set).
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm Raffael, the owner of this lovely little booth." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm selling {equipment} for adventurers. Business is not going as well as I hoped, but I'm doing my best. Well, I took up a side {job} as Tibian banker, so at least I get a regular salary." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's |{TIME}|." })
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are four different {vocations} in Tibia - {knights}, {paladins}, {sorcerers} and {druids}." })
keywordHandler:addKeyword({ "knights" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm just a simple trader, not familiar with fighting. Ask {Hykrion} for information about {knights}." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes I have to import a better armor for him from the {mainland}." })
keywordHandler:addKeyword({ "paladins" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, sometimes I have to chase after customers who 'forgot' to pay, but otherwise I'm not familiar with distance fighting. Ask {Narai} for information about {paladins}." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She's a good customer. I love {paladins}. Sooner or later they all need to come here and buy arrows or spears. Hehehe." })
keywordHandler:addKeyword({ "sorcerers" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That 'Abracadabra' business has no appeal to me. Ask {Estrella} for information about {sorcerers}." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just between us, I think that woman has a drinking problem. She's addicted to mana {potions}! Aren't most {sorcerers}?" })
keywordHandler:addKeyword({ "druids" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I do protect nature by recycling my garbage, hehe. Apart from that I'm not interested in that flower stuff. Ask {Yandur} for information about {druids}." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hm, I can't really make business with him. He can provide {food} and healing for himself and he's too stingy for mana {potions}, so there's nothing left that I could sell to him." })
keywordHandler:addKeyword({ "mainland" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll find the best {trades} on {mainland}. Once you have a {vocation}, you can go there and experience it for yourself. Just talk to {Captain Kurt}." })
keywordHandler:addKeyword({ "captain kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That old sea dog will bring you to a {city} of your choice once you have a {vocation}. However, you may stay and hunt on this island until you are level 9." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The best source of information about cities is {Captain Kurt}. I think he has sailed all available routes." })
keywordHandler:addKeyword({ "premium" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, if you pay some real cash for your account you get all the nice offers and features. Should be worth considering." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Food} is important for your health! Eat plenty! Ask me for a {trade} to see which {food} I sell." })
keywordHandler:addKeyword({ "tools" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I sell a lot of {tools}, such as ropes, torches, shovels and the like. Ask me for a {trade} to see my wares." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I sell different {equipment} such as {armors}, {weapons} or {ammunition}, as well as important {tools}, {potions} and {food}. I also buy a few things. If you'd like to see my offers, ask me for a {trade}." })
keywordHandler:addKeyword({ "armors" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, it depends on the choice of your {vocation} which armor suits you best. Once you have chosen a {vocation}, I'll be happy to tell you more." })
keywordHandler:addKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, it depends on the choice of your {vocation} which weapon suits you best. Once you have chosen a {vocation}, I'll be happy to tell you more." })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Uhm, I don't think you need {ammunition}. Only {paladins} use them for their bows." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I sell health and mana {potions}. Ask me for a {trade} to see my wares." })
keywordHandler:addKeyword({ "oracle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, I got the idea for this from some pirate passing by after he had a couple of beers. I've been making a pretty penny ever since! If you want one, ask me about your {souvenir}." })
-- Transcript souvenir offer, adapted: the "one per person" limit has no
-- storage gate here, so the line points at the shop (which now sells the
-- figurine for the transcript's 100 gold) instead of opening a yes/no
-- sale that could not enforce the limit.
keywordHandler:addKeyword({ "souvenir" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can buy a cute little {oracle} figurine from me for 100 gold. Ask me for a {trade} to see it." })

-- Greet is the classic's ("Welcome to the Tibian {bank}..."); the crystal
-- greet was a generic mainland banker's. Bank business itself stays the
-- crystal's native parseBank/parseGuildBank handling (the pilot-proven
-- banker mechanism) -- what the classic had and the crystal lost is the
-- SHOP below: Raffael is the Isle of Destiny's only shopkeeper.
npcHandler:setMessage(MESSAGE_GREET, "Welcome to the Tibian {bank}, |PLAYERNAME|! What can I do for you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Have a nice day.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Have a nice day.")
npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- Shop restored from Raffael.xml's classic shop parameters (buy/sell by
-- item name + price), ids resolved by name in this datapack's items.xml.
-- Dropped as unresolvable here: quiver / blue quiver / red quiver /
-- daramian mace -- post-8.6 items that do not exist in this items.xml.
npcConfig.shop = {
	{ itemName = "backpack", clientId = 2854, buy = 20 },
	{ itemName = "bow", clientId = 3350, buy = 350 },
	{ itemName = "brass armor", clientId = 3359, buy = 450 },
	{ itemName = "chain armor", clientId = 3358, buy = 200, sell = 40 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "health potion", clientId = 266, buy = 50 },
	{ itemName = "jagged sword", clientId = 7774, buy = 500 },
	{ itemName = "leather boots", clientId = 3552, buy = 10, sell = 2 },
	{ itemName = "mage hat", clientId = 7992, buy = 150 },
	{ itemName = "magician's robe", clientId = 7991, buy = 450 },
	{ itemName = "mana potion", clientId = 268, buy = 56 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "orange", clientId = 3586, buy = 7 },
	{ itemName = "plate shield", clientId = 3410, buy = 125, sell = 40 },
	{ itemName = "ranger's cloak", clientId = 3571, buy = 450 },
	{ itemName = "scarf", clientId = 3572, buy = 15 },
	{ itemName = "snakebite rod", clientId = 3066, buy = 500 },
	{ itemName = "soldier helmet", clientId = 3375, buy = 200 },
	{ itemName = "spear", clientId = 3277, buy = 10, sell = 3 },
	{ itemName = "steel axe", clientId = 7773, buy = 500 },
	{ itemName = "steel shield", clientId = 3409, buy = 200 },
	{ itemName = "viking shield", clientId = 3431, buy = 260 },
	{ itemName = "wand of vortex", clientId = 3074, buy = 500 },
	{ itemName = "arrow", clientId = 5779, buy = 3 },
	{ itemName = "brass legs", clientId = 3372, buy = 195 },
	{ itemName = "studded legs", clientId = 3362, buy = 50, sell = 15 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
	{ itemName = "brass helmet", clientId = 3354, sell = 22 },
	{ itemName = "katana", clientId = 3300, sell = 35 },
	{ itemName = "legion helmet", clientId = 3374, sell = 22 },
	{ itemName = "mace", clientId = 3286, sell = 30 },
	{ itemName = "sabre", clientId = 3273, sell = 12 },
	{ itemName = "short sword", clientId = 3294, sell = 10 },
	{ itemName = "studded club", clientId = 3336, sell = 10 },
	{ itemName = "sword", clientId = 3264, sell = 25 },
	{ itemName = "brass shield", clientId = 3411, sell = 25 },
	{ itemName = "copper shield", clientId = 3430, sell = 50 },
	{ itemName = "leather armor", clientId = 3361, sell = 12 },
	{ itemName = "leather helmet", clientId = 3355, sell = 4 },
	{ itemName = "leather legs", clientId = 3559, sell = 9 },
	{ itemName = "studded armor", clientId = 3378, sell = 20 },
	{ itemName = "studded shield", clientId = 3426, sell = 16 },
	{ itemName = "wooden shield", clientId = 3412, sell = 3 },
	-- Wares the serving voices already advertise ("Get your shovels, ropes
	-- and torches here!"), prices from the fandom shop list (no conflicting
	-- 8.6 source; classic XML omits them). Oracle figurine price from the
	-- transcript's souvenir branch; its "one per person" limit has no
	-- storage gate in this datapack, so it sells through the shop like
	-- every other ware (see the "souvenir" keyword below). Deliberately
	-- NOT added: egg/fish (fandom-only, no voice or dialogue
	-- corroboration) and empty potion flask sell (fandom-only).
	{ itemName = "rope", clientId = 3003, buy = 50 },
	{ itemName = "shovel", clientId = 3457, buy = 50 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "oracle figurine", clientId = 8146, buy = 100 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end

npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end

npcType.onCheckItem = function(npc, player, clientId, subType) end

-- npcType registering the npcConfig table
npcType:register(npcConfig)
