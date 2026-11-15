local internalNpcName = "Memech"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 21,
	lookBody = 21,
	lookLegs = 21,
	lookFeet = 116,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Selling {weapons} and {armors} to protect mortal souls." },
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

npcHandler:setMessage(MESSAGE_GREET, "Be mourned, |PLAYERNAME|, pilgrim in flesh. Have a look at my fine {weapons} and {armors}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May enlightenment be your path, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May enlightenment be your path.")
-- Classic dialogue ported from Memech.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {weapons} and {armor} to protect your mortal shell." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am the mourned Memech." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is only a burden to the flesh." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "You will find the {temple} in the northeastern part of the town." })
keywordHandler:addKeyword({ "oldpharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "Praised be our {pharaoh} who gave his father all the {time} in the world for contemplation and {ascension}." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "The {pharaoh} is a living {god} and his power is rising with every day." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, text = "The {scarabs} are wise as far as I know. They test each warrior's strength." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "This world is but a dying spark of a once great fire." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The lost cities of the Tibian continent are caught in their {false gods}' jaws." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The lost cities of the Tibian continent are caught in their {false gods}' jaws." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "The lost cities of the Tibian continent are caught in their {false gods}' jaws." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "The lost cities of the Tibian continent are caught in their {false gods}' jaws." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "I have been told the {dwarves} are worthy fighters. It is a shame their {Rah} will perish upon death." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "I have been told the {dwarves} are worthy fighters. It is a shame their {Rah} will perish upon death." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "I have been told the {dwarves} are worthy fighters. It is a shame their {Rah} will perish upon death." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight on this continent. I know little about this race and their ways." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight on this continent. I know little about this race and their ways." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight on this continent. I know little about this race and their ways." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "{Daraman} is acknowledged as a prophet, though it is said he was misguided. I think you should better ask somebody in the {temple} about such issues." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "The continent's {name} was changed to {Darama} after {Daraman} spread his teachings here. I don't know its old {name}, I'm afraid." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "Our home is blessed and protected by the power of our {pharaoh}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "Well, the {temple} teaches us that the {false gods} want to steal our {Rah}." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "This is nothing I understand. I am but a simple man." })
keywordHandler:addKeyword({ "Akh'rah" }, StdModule.say, { npcHandler = npcHandler, text = "Thats religious stuff, and I don't know much about it. It's about the union and the separation of {Akh}, {Rah} and {Uthun}." })
keywordHandler:addKeyword({ "Akh" }, StdModule.say, { npcHandler = npcHandler, text = "Well, that is the mortal body. It is full of needs and thus sinful." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} must be great. No need to eat, to sleep or to do other things like that, you know." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} is what people from other religions call the soul." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "That's what we learn and remember. It is who we are because of our memories. At least that's what I understand." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "Mortality is a bad thing. The dead {mourn} us for that. Quite nice of them. We should {mourn} ourselves as well, if I understand the priests correctly." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "The {arena} is a fun place to visit. You should go there to try out our quality equipment." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "That's where our {pharaohs} resides. The {palace} is to the east." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "My {offers} are {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "My {offers} are {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "My {offers} are {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "I have hand axes, axes, spears, maces, battle hammers, swords, rapiers, daggers, and sabres. What's your choice?" })
keywordHandler:addKeyword({ "helmet" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling leather {helmets} and chain {helmets}. What do you want?" })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling leather, chain, and brass {armor}. What do you need?" })
keywordHandler:addKeyword({ "shield" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling wooden {shields} and steel {shields}. What do you want?" })
keywordHandler:addKeyword({ "trousers" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling chain {legs}. Do you want to buy any?" })
keywordHandler:addKeyword({ "legs" }, StdModule.say, { npcHandler = npcHandler, text = "I am selling chain {legs}. Do you want to buy any?" })

-- Ported from leak memech.npc (FULL BEHAVIOUR Wave 2): phrases the classic port missed,
-- plus the magic plate armor special sale (leak Topic=3/4; legacy also lists it sellable
-- at 6400). Item id verified by name in data/items/items.xml: magic plate armor = 3366.
keywordHandler:addKeyword({ "false gods" }, StdModule.say, { npcHandler = npcHandler, text = "Well, the {temple} teaches us that the {false gods} want to steal our {Rah}." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} must be great. No need to eat, to sleep or to do other things like that, you know." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} must be great. No need to eat, to sleep or to do other things like that, you know." })
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, text = "Thats religious stuff, and I don't know much about it. It's about the union and the separation of {Akh}, {Rah} and {Uthun}." })

local mpaKeyword = keywordHandler:addKeyword({ "sell magic plate armor" }, StdModule.say, { npcHandler = npcHandler, text = "WOW! Do you really want to {sell} me a MAGIC plate {armor}?" })
local mpaOfferKeyword = mpaKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, unbelievable! I would pay 6400 gold for this wonderful piece of {armor}. Are you still interested?" })
mpaOfferKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Finally it is mine! Here is your money. Can I be of any further help?", reset = true }, function(player)
	return player:getItemCount(3366) > 0
end, function(player)
	player:removeItem(3366, 1)
	player:addMoney(6400)
end)
mpaOfferKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Argl! You do not have one! Trying to tease me? Get lost or I call the guards!", reset = true })
mpaOfferKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Maybe my {offer} is too low? Unfortunately I can not bring up more money, I am just a smith.", reset = true })
mpaKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Hmmm, what a pity! I have been looking for such an {armor} since a long {time}.", reset = true })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "axe", clientId = 3274, buy = 20, sell = 7 },
	{ itemName = "battle axe", clientId = 3266, buy = 235, sell = 80 },
	{ itemName = "battle hammer", clientId = 3305, buy = 350, sell = 120 },
	{ itemName = "battle shield", clientId = 3413, sell = 95 },
	{ itemName = "bone club", clientId = 3337, sell = 5 },
	{ itemName = "bone sword", clientId = 3338, buy = 75, sell = 20 },
	{ itemName = "brass armor", clientId = 3359, buy = 450, sell = 150 },
	{ itemName = "brass helmet", clientId = 3354, buy = 120, sell = 30 },
	{ itemName = "brass legs", clientId = 3372, buy = 195, sell = 49 },
	{ itemName = "brass shield", clientId = 3411, buy = 65, sell = 25 },
	{ itemName = "carlin sword", clientId = 3283, buy = 473, sell = 118 },
	{ itemName = "chain armor", clientId = 3358, buy = 200, sell = 70 },
	{ itemName = "chain helmet", clientId = 3352, buy = 52, sell = 17 },
	{ itemName = "chain legs", clientId = 3558, buy = 80, sell = 25 },
	{ itemName = "club", clientId = 3270, buy = 5, sell = 1 },
	{ itemName = "coat", clientId = 3562, buy = 8, sell = 1 },
	{ itemName = "copper shield", clientId = 3430, sell = 50 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "dagger", clientId = 3267, buy = 5, sell = 2 },
	{ itemName = "double axe", clientId = 3275, sell = 260 },
	{ itemName = "doublet", clientId = 3379, buy = 16, sell = 3 },
	{ itemName = "durable exercise axe", clientId = 35280, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise bow", clientId = 35282, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise club", clientId = 35281, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise shield", clientId = 44066, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise sword", clientId = 35279, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise wraps", clientId = 50294, buy = 1250000, subType = 1800 },
	{ itemName = "dwarven shield", clientId = 3425, buy = 500, sell = 100 },
	{ itemName = "exercise axe", clientId = 28553, buy = 347222, count = 500 },
	{ itemName = "exercise bow", clientId = 28555, buy = 347222, count = 500 },
	{ itemName = "exercise club", clientId = 28554, buy = 347222, count = 500 },
	{ itemName = "exercise shield", clientId = 44065, buy = 347222, count = 500 },
	{ itemName = "exercise sword", clientId = 28552, buy = 347222, count = 500 },
	{ itemName = "exercise wraps", clientId = 50293, buy = 347222, subType = 500 },
	{ itemName = "fire sword", clientId = 3280, sell = 1000 },
	{ itemName = "halberd", clientId = 3269, sell = 400 },
	{ itemName = "hand axe", clientId = 3268, buy = 8, sell = 4 },
	{ itemName = "hatchet", clientId = 3276, sell = 25 },
	{ itemName = "iron helmet", clientId = 3353, buy = 390, sell = 150 },
	{ itemName = "jacket", clientId = 3561, buy = 12, sell = 1 },
	{ itemName = "katana", clientId = 3300, sell = 35 },
	{ itemName = "lasting exercise axe", clientId = 35286, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise bow", clientId = 35288, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise club", clientId = 35287, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise shield", clientId = 44067, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise sword", clientId = 35285, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise wraps", clientId = 50295, buy = 10000000, subType = 14400 },
	{ itemName = "leather armor", clientId = 3361, buy = 35, sell = 12 },
	{ itemName = "leather boots", clientId = 3552, buy = 10, sell = 2 },
	{ itemName = "leather helmet", clientId = 3355, buy = 12, sell = 4 },
	{ itemName = "leather legs", clientId = 3559, buy = 10, sell = 9 },
	{ itemName = "legion helmet", clientId = 3374, sell = 22 },
	{ itemName = "longsword", clientId = 3285, buy = 160, sell = 51 },
	{ itemName = "magic plate armor", clientId = 3366, sell = 6400 },
	{ itemName = "mace", clientId = 3286, buy = 90, sell = 30 },
	{ itemName = "morning star", clientId = 3282, buy = 430, sell = 100 },
	{ itemName = "orcish axe", clientId = 3316, sell = 350 },
	{ itemName = "plate armor", clientId = 3357, buy = 1200, sell = 400 },
	{ itemName = "plate legs", clientId = 3557, sell = 115 },
	{ itemName = "plate shield", clientId = 3410, buy = 125, sell = 45 },
	{ itemName = "rapier", clientId = 3272, buy = 15, sell = 5 },
	{ itemName = "sabre", clientId = 3273, buy = 35, sell = 12 },
	{ itemName = "scale armor", clientId = 3377, buy = 260, sell = 75 },
	{ itemName = "short sword", clientId = 3294, buy = 26, sell = 10 },
	{ itemName = "sickle", clientId = 3293, buy = 7, sell = 3 },
	{ itemName = "small axe", clientId = 3462, sell = 5 },
	{ itemName = "soldier helmet", clientId = 3375, buy = 110, sell = 16 },
	{ itemName = "spike sword", clientId = 3271, buy = 8000, sell = 240 },
	{ itemName = "steel helmet", clientId = 3351, buy = 580, sell = 293 },
	{ itemName = "steel shield", clientId = 3409, buy = 240, sell = 80 },
	{ itemName = "studded armor", clientId = 3378, buy = 90, sell = 25 },
	{ itemName = "studded club", clientId = 3336, sell = 10 },
	{ itemName = "studded helmet", clientId = 3376, buy = 63 },
	{ itemName = "studded legs", clientId = 3362, buy = 50 },
	{ itemName = "studded shield", clientId = 3426, buy = 50 },
	{ itemName = "sword", clientId = 3264, buy = 85, sell = 25 },
	{ itemName = "throwing knife", clientId = 3298, buy = 25 },
	{ itemName = "throwing star", clientId = 3287, buy = 42 },
	{ itemName = "two handed sword", clientId = 3265, buy = 950, sell = 450 },
	{ itemName = "viking helmet", clientId = 3367, buy = 265 },
	{ itemName = "viking shield", clientId = 3431, buy = 260 },
	{ itemName = "war hammer", clientId = 3279, buy = 10000 },
	{ itemName = "wooden shield", clientId = 3412, buy = 15, sell = 5 },
	{ itemName = "pair of monk fists", clientId = 50181, buy = 270, sell = 90 },
	{ itemName = "nunchaku", clientId = 50182, buy = 405, sell = 135 },
	{ itemName = "sai", clientId = 50183, buy = 540, sell = 180 },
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
