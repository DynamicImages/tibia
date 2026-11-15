local internalNpcName = "Flint"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 134,
	lookHead = 95,
	lookBody = 57,
	lookLegs = 76,
	lookFeet = 39,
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
npcHandler:setMessage(MESSAGE_GREET, "Hello, citizen. If you need {equipment}, ask for a {trade}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Be well, citizen.")
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, text = "Make your choice, {friend}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the local blacksmith. I used to be a soldier and city guard, and the {equipment} I forge is meant to keep the people safe." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "I {buy} {glooth}-based {equipment}, if you have some to {sell}, ask for a {trade}." })
keywordHandler:addKeyword({ "mino" }, StdModule.say, { npcHandler = npcHandler, text = "<grinds teeth> The plague of this island. You will need {equipment} against them. Ask me for a {trade}." })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, text = "One floor upstairs, {friend}." })
keywordHandler:addKeyword({ "distance" }, StdModule.say, { npcHandler = npcHandler, text = "One floor upstairs, {friend}." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "One floor upstairs, {friend}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "Wounded by the {minos}, eh? {Azalea} can stitch you up." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Certainly. Ask me for a {trade} to browse through my stock." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Certainly. Ask me for a {trade} to browse through my stock." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Certainly. Ask me for a {trade} to browse through my stock." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "Certainly. Ask me for a {trade} to browse through my stock." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, text = "Certainly. Ask me for a {trade} to browse through my stock." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I am interested in buying {glooth}-based {weapons} and {armors} or other local {equipment} you found. Just ask me for a {trade}." })
keywordHandler:addKeyword({ "captain caveworm" }, StdModule.say, { npcHandler = npcHandler, text = "{Captain Caveworm} is the hero of the people, a champion of the weak." })
keywordHandler:addKeyword({ "maxxen" }, StdModule.say, { npcHandler = npcHandler, text = "Hm, sounds unfamiliar." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is 11:46 am, citizen." })
keywordHandler:addKeyword({ "friend" }, StdModule.say, { npcHandler = npcHandler, text = "None of your business." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Captain John {Flint}." })
keywordHandler:addKeyword({ "flint" }, StdModule.say, { npcHandler = npcHandler, text = "Yes. Exactly." })
keywordHandler:addKeyword({ "christine" }, StdModule.say, { npcHandler = npcHandler, text = "Lovely voice. Good {glooth} sandwiches." })
keywordHandler:addKeyword({ "fyodor" }, StdModule.say, { npcHandler = npcHandler, text = "Talks a lot. Good soul underneath." })
keywordHandler:addKeyword({ "graham" }, StdModule.say, { npcHandler = npcHandler, text = "You need knight spells? Go see him in the old barbican. Two houses down the street." })
keywordHandler:addKeyword({ "nicholas" }, StdModule.say, { npcHandler = npcHandler, text = "Strange lad. Head full of tapestry and clocks." })
keywordHandler:addKeyword({ "fayla" }, StdModule.say, { npcHandler = npcHandler, text = "Still a beautiful woman. Carried a torch for her in my youth. Heh. {Sells} instruments now, doesn't she?" })
keywordHandler:addKeyword({ "alaistar" }, StdModule.say, { npcHandler = npcHandler, text = "Fancy ideas about minotaurs. Intrepid man, though." })
keywordHandler:addKeyword({ "azalea" }, StdModule.say, { npcHandler = npcHandler, text = "Local druid. Good healer and teacher. Rears some nice flowers, too." })
keywordHandler:addKeyword({ "edmund" }, StdModule.say, { npcHandler = npcHandler, text = "Benign gentleman, keen on gems. Short-sighted like a mole, though." })
keywordHandler:addKeyword({ "maro" }, StdModule.say, { npcHandler = npcHandler, text = "The toolmaker {mino}? An exception to the rule." })
keywordHandler:addKeyword({ "mordecai" }, StdModule.say, { npcHandler = npcHandler, text = "Only interested in making runes and wands. If you need magical {equipment}, go see him." })
keywordHandler:addKeyword({ "silas" }, StdModule.say, { npcHandler = npcHandler, text = "One floor upstairs, {friend}." })
keywordHandler:addKeyword({ "virgil" }, StdModule.say, { npcHandler = npcHandler, text = "Bank manager. Very influential. Don't get on his bad side, {friend}." })
keywordHandler:addKeyword({ "carefew" }, StdModule.say, { npcHandler = npcHandler, text = "Bank manager. Very influential. Don't get on his bad side, {friend}." })

npcConfig.shop = {
	{ itemName = "alloy legs", clientId = 21168, sell = 11000 },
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
	{ itemName = "cowtana", clientId = 21177, sell = 2500 },
	{ itemName = "crest of the deep seas", clientId = 21892, sell = 10000 },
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
	{ itemName = "execowtioner axe", clientId = 21176, sell = 12000 },
	{ itemName = "exercise axe", clientId = 28553, buy = 347222, count = 500 },
	{ itemName = "exercise bow", clientId = 28555, buy = 347222, count = 500 },
	{ itemName = "exercise club", clientId = 28554, buy = 347222, count = 500 },
	{ itemName = "exercise shield", clientId = 44065, buy = 347222, count = 500 },
	{ itemName = "exercise sword", clientId = 28552, buy = 347222, count = 500 },
	{ itemName = "exercise wraps", clientId = 50293, buy = 347222, subType = 500 },
	{ itemName = "fire sword", clientId = 3280, sell = 1000 },
	{ itemName = "gearwheel chain", clientId = 21170, sell = 5000 },
	{ itemName = "glooth amulet", clientId = 21183, sell = 2000 },
	{ itemName = "glooth axe", clientId = 21180, sell = 1500 },
	{ itemName = "glooth blade", clientId = 21179, sell = 1500 },
	{ itemName = "glooth cap", clientId = 21164, sell = 7000 },
	{ itemName = "glooth club", clientId = 21178, sell = 1500 },
	{ itemName = "glooth whip", clientId = 21172, sell = 2500 },
	{ itemName = "halberd", clientId = 3269, sell = 400 },
	{ itemName = "hand axe", clientId = 3268, buy = 8, sell = 4 },
	{ itemName = "hatchet", clientId = 3276, sell = 25 },
	{ itemName = "heat core", clientId = 21167, sell = 10000 },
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
	{ itemName = "mace", clientId = 3286, buy = 90, sell = 30 },
	{ itemName = "metal bat", clientId = 21171, sell = 9000 },
	{ itemName = "metal spats", clientId = 21169, sell = 2000 },
	{ itemName = "mino lance", clientId = 21174, sell = 7000 },
	{ itemName = "mino shield", clientId = 21175, sell = 3000 },
	{ itemName = "mooh'tah plate", clientId = 21166, sell = 6000 },
	{ itemName = "moohtant cudgel", clientId = 21173, sell = 14000 },
	{ itemName = "morning star", clientId = 3282, buy = 430, sell = 100 },
	{ itemName = "orcish axe", clientId = 3316, sell = 350 },
	{ itemName = "plate armor", clientId = 3357, buy = 1200, sell = 400 },
	{ itemName = "plate legs", clientId = 3557, sell = 115 },
	{ itemName = "plate shield", clientId = 3410, buy = 125, sell = 45 },
	{ itemName = "rapier", clientId = 3272, buy = 15, sell = 5 },
	{ itemName = "rubber cap", clientId = 21165, sell = 11000 },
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
	{ itemName = "sword", clientId = 3264, buy = 85 },
	{ itemName = "throwing knife", clientId = 3298, buy = 25 },
	{ itemName = "two handed sword", clientId = 3265, buy = 950 },
	{ itemName = "viking helmet", clientId = 3367, buy = 265 },
	{ itemName = "viking shield", clientId = 3431, buy = 260 },
	{ itemName = "war hammer", clientId = 3279, buy = 10000 },
	{ itemName = "wooden shield", clientId = 3412, buy = 15 },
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
