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
	{ text = "Do you need health potions, young knight? All the potions you could wish for are here!" },
	{ text = "Aaaaaall basic equipment for your adventure at Raffael's!" },
	{ text = "If you don't want to spend your money, I can also deposit it on your bank account for you. Or even better, withdraw it so you can shop!" },
	{ text = "Lost in the dark and out of mana to cast a light spell? Buy a torch now!" },
	{ text = "Cheapest offers on the whole island! - Well, the only offers!" },
	{ text = "Special offers for premium customers!" },
	{ text = "Don't leave for mainland without stopping by!" },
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
