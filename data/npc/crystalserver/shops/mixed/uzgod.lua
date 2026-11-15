local internalNpcName = "Uzgod"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 96,
	lookBody = 60,
	lookLegs = 97,
	lookFeet = 116,
}

npcConfig.flags = {
	floorchange = false,
}

-- Voice from angelion-86 Uzgod.xml <voices> (also the fandom sound line).
npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "By the sons of fire! Best {weapons} in town!" },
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

	if MsgContains(message, "piece of draconian steel") and player:getStorageValue(Storage.Quest.U7_8.ObsidianKnife) < 1 then
		npcHandler:say("You bringing me draconian steel and obsidian lance in exchange for obsidian knife?", npc, creature)
		npcHandler:setTopic(playerId, 15)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 15 then
		if player:getItemCount(5889) >= 1 and player:getItemCount(3313) >= 1 then
			if player:removeItem(5889, 1) and player:removeItem(3313, 1) then
				npcHandler:say("Here you have it.", npc, creature)
				player:addItem(5908, 1)
				player:setStorageValue(Storage.Quest.U7_8.ObsidianKnife, 1)
				npcHandler:setTopic(playerId, 0)
			end
		else
			npcHandler:say("You don't have these items.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	-- Excalibug joke (leak uzgod.npc topic 3): asked as a question here so
	-- the yes/no answers below can close it. Topic 16 is unused elsewhere
	-- in this file (forge flow uses 1-9, obsidian uses 15).
	if MsgContains(message, "excalibug") then
		npcHandler:say("You want {sell} me excalibug for 1000 platinum coins and an enchanted {armor}?", npc, creature)
		npcHandler:setTopic(playerId, 16)
	end

	if MsgContains(message, "pickaxe") then
		if player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers) == 1 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 1 then
			npcHandler:say("True dwarven pickaxes having to be maded by true weaponsmith! You wanting to get pickaxe for explorer society?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "crimson sword") then
		if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05) == 1 then
			npcHandler:say("Me don't {sell} crimson sword.", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "forge") then
		if npcHandler:getTopic(playerId) == 5 then
			npcHandler:say("You telling me to forge one?! Especially for you? You making fun of me?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "brooch") then
		if player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers) == 3 and player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine) == 3 then
			npcHandler:say("You got me brooch?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Me order book quite full is. But telling you what: You getting me something me lost and Uzgod seeing that your pickaxe comes first. Jawoll! You interested?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Good good. You listening: Me was stolen valuable heirloom. Brooch from my family. Good thing is criminal was caught. Bad thing is, criminal now in dwarven {prison} of dwacatra is and must have taken brooch with him ...", npc, creature)
			npcHandler:say("To get into dwacatra you having to get several keys. Each key opening way to other key until you get key to dwarven {prison} ...", npc, creature)
			npcHandler:say("Last key should be in the generals quarter near armory. Only General might have key to enter there too. But me not knowing how to enter Generals private room at barracks. You looking on your own ...", npc, creature)
			npcHandler:say("When got key, then you going down to dwarven {prison} and getting me that brooch. Tell me that you got brooch when having it.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers, 2)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.DwacatraDoor, 1)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 2)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(4834, 1) then -----
				npcHandler:say("Thanking you for brooch. Me guessing you now want your pickaxe?", npc, creature)
				npcHandler:setTopic(playerId, 4)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			npcHandler:say("Here you have it.", npc, creature)
			player:addItem(4845, 1)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.JoiningTheExplorers, 4)
			player:setStorageValue(Storage.Quest.U7_6.ExplorerSociety.QuestLine, 4)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 9 then
			if player:getMoney() + player:getBankBalance() >= 250 and player:getItemCount(5880) >= 3 then
				if player:removeMoneyBank(250) and player:removeItem(5880, 3) then
					npcHandler:say("Ah, that's how me like me customers. Ok, me do this... <pling pling> ... another fine swing of the hammer here and there... <ploing>... here you have it!", npc, creature)
					player:addItem(860, 1)
					player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05, 2)
					npcHandler:setTopic(playerId, 0)
				end
			end
		elseif npcHandler:getTopic(playerId) == 16 then
			npcHandler:say("Stop make fun of old dwarf, you not having it!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 6 then
			npcHandler:say("Well. Thinking about it, me a smith, so why not. 1000 gold for your personal crimson sword. Ok?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif npcHandler:getTopic(playerId) == 7 then
			npcHandler:say("Too expensive?! You think me work is cheap? Well, if you want cheap, I can make cheap. Hrmpf. I make cheap sword for 300 gold. Ok?", npc, creature)
			npcHandler:setTopic(playerId, 8)
		elseif npcHandler:getTopic(playerId) == 8 then
			npcHandler:say("Cheap but good quality? Impossible. Unless... you bring material. Three iron ores, 250 gold. Okay?", npc, creature)
			npcHandler:setTopic(playerId, 9)
		elseif npcHandler:getTopic(playerId) == 16 then
			npcHandler:say("Me wouldn't {sell} it, too.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Hiho |PLAYERNAME|! Wanna {weapon}, eh?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Guut bye. Coming back soon.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Guut bye. Coming back soon.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- Classic dialogue ported from data/npc/scripts/Uzgod.lua (dialect-residual c4u):
-- lore/category keywords only; the crystal shop and forge quest flows stand.
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "Me make often hunt on big nasties. Me small, but very big muscles me have, jawoll." })
keywordHandler:addKeyword({ "dungeon" }, StdModule.say, { npcHandler = npcHandler, text = "We no {dungeon} need. We {prison} isle have." })
keywordHandler:addKeyword({ "prison" }, StdModule.say, { npcHandler = npcHandler, text = "Bad ones locked up there. Never come out again there, jawoll." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "Me {offer} you {light} an' {heavy} {weapons}." })
keywordHandler:addKeyword({ "helmet" }, StdModule.say, { npcHandler = npcHandler, text = "Me just {sell} {weapons}." })
keywordHandler:addKeyword({ "shield" }, StdModule.say, { npcHandler = npcHandler, text = "Me just {sell} {weapons}." })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, text = "Me hacking and smashing rocks as me was little dwarf, jawoll." })
keywordHandler:addKeyword({ "thank" }, StdModule.say, { npcHandler = npcHandler, text = "Me enjoy doing that." })
-- Leak uzgod.npc also answers "thanks" and "thank you" with this line;
-- "thank" already substring-matches "thank you", so only "thanks" is new.
keywordHandler:addKeyword({ "thanks" }, StdModule.say, { npcHandler = npcHandler, text = "Me enjoy doing that." })
keywordHandler:addKeyword({ "light" }, StdModule.say, { npcHandler = npcHandler, text = "Me having clubs, daggers, spears, axes, swords, maces, rapiers, and sabres. What is your choice?" })
keywordHandler:addKeyword({ "heavy" }, StdModule.say, { npcHandler = npcHandler, text = "Me having the best two handed swords in tibia. I also {sell} battle hammers. What is your choice?" })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "Me {offer} you {light} an' {heavy} {weapons}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, text = "Me just {sell} {weapons}." })
keywordHandler:addKeyword({ "shop" }, StdModule.say, { npcHandler = npcHandler, text = "Me a blacksmith is, an' {weapons} me {sell}. You want buy {weapons}?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Me is Uzgod Hammerslammer, son of Fire, from the Savage Axes. You can say you to me." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "You can buy the {weapons} me maked or {sell} {weapons} you have, jawoll." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "What you need? Me just the {weapons} {sell}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "What you need? Me just the {weapons} {sell}." })
keywordHandler:addKeyword({ "legs" }, StdModule.say, { npcHandler = npcHandler, text = "Me just {sell} {weapons}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is |{TIME}| now." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Me a blacksmith is, an' {weapons} me {sell}. You want buy {weapons}?" })

-- Shop corrections (all three 8.6-era sources agree against the serving
-- values; the modern fandom prices are what the serving values match, and
-- PORT-RULES says the 8.6 source governs on conflict): spear buy 9->10,
-- dagger sell 2->1, battle axe sell 80->75, battle hammer sell 120->50
-- (leak uzgod.npc + classic Uzgod.lua + angelion-86 Uzgod.xml shop lists).
-- Sell entries the leak/classic/angelion all list but serving lacked are
-- added (mace 23, spear 1, rapier 3, sabre 5, sword 15, morning star 100,
-- two handed sword 190, war hammer 470, spike sword 225); orcish axe
-- sell 350 is angelion-only (name verified in data/items/items.xml,
-- id 3316). The club price is UNCHANGED at buy 5 (canonical).
npcConfig.shop = {
	{ itemName = "arrow", clientId = 3447, buy = 3 },
	{ itemName = "axe", clientId = 3274, buy = 20, sell = 7 },
	{ itemName = "battle axe", clientId = 3266, buy = 235, sell = 75 },
	{ itemName = "battle hammer", clientId = 3305, buy = 350, sell = 50 },
	{ itemName = "blue quiver", clientId = 35848, buy = 400 },
	{ itemName = "bolt", clientId = 3446, buy = 4 },
	{ itemName = "bone club", clientId = 3337, sell = 5 },
	{ itemName = "bone sword", clientId = 3338, buy = 75, sell = 20 },
	{ itemName = "bow", clientId = 3350, buy = 400 },
	{ itemName = "carlin sword", clientId = 3283, buy = 473, sell = 118 },
	{ itemName = "club", clientId = 3270, buy = 5, sell = 1 },
	{ itemName = "crossbow", clientId = 3349, buy = 500 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "dagger", clientId = 3267, buy = 5, sell = 1 },
	{ itemName = "double axe", clientId = 3275, sell = 260 },
	{ itemName = "durable exercise axe", clientId = 35280, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise bow", clientId = 35282, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise club", clientId = 35281, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise shield", clientId = 44066, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise sword", clientId = 35279, buy = 1250000, count = 1800 },
	{ itemName = "durable exercise wraps", clientId = 50294, buy = 1250000, subType = 1800 },
	{ itemName = "exercise axe", clientId = 28553, buy = 347222, count = 500 },
	{ itemName = "exercise bow", clientId = 28555, buy = 347222, count = 500 },
	{ itemName = "exercise club", clientId = 28554, buy = 347222, count = 500 },
	{ itemName = "exercise shield", clientId = 44065, buy = 347222, count = 500 },
	{ itemName = "exercise sword", clientId = 28552, buy = 347222, count = 500 },
	{ itemName = "exercise wraps", clientId = 50293, buy = 347222, subType = 500 },
	{ itemName = "fire sword", clientId = 3280, sell = 1000 },
	{ itemName = "halberd", clientId = 3269, sell = 310 },
	{ itemName = "hand axe", clientId = 3268, buy = 8, sell = 4 },
	{ itemName = "hatchet", clientId = 3276, sell = 25 },
	{ itemName = "katana", clientId = 3300, sell = 35 },
	{ itemName = "lasting exercise axe", clientId = 35286, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise bow", clientId = 35288, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise club", clientId = 35287, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise shield", clientId = 44067, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise sword", clientId = 35285, buy = 10000000, count = 14400 },
	{ itemName = "lasting exercise wraps", clientId = 50295, buy = 10000000, subType = 14400 },
	{ itemName = "longsword", clientId = 3285, buy = 160, sell = 51 },
	{ itemName = "mace", clientId = 3286, buy = 90, sell = 23 },
	{ itemName = "morning star", clientId = 3282, buy = 430, sell = 100 },
	{ itemName = "quiver", clientId = 35562, buy = 400 },
	{ itemName = "rapier", clientId = 3272, buy = 15, sell = 3 },
	{ itemName = "orcish axe", clientId = 3316, sell = 350 },
	{ itemName = "red quiver", clientId = 35849, buy = 400 },
	{ itemName = "sabre", clientId = 3273, buy = 35, sell = 5 },
	{ itemName = "short sword", clientId = 3294, buy = 26 },
	{ itemName = "sickle", clientId = 3293, buy = 7 },
	{ itemName = "spear", clientId = 3277, buy = 10, sell = 1 },
	{ itemName = "spike sword", clientId = 3271, buy = 8000, sell = 225 },
	{ itemName = "sword", clientId = 3264, buy = 85, sell = 15 },
	{ itemName = "throwing knife", clientId = 3298, buy = 25 },
	{ itemName = "two handed sword", clientId = 3265, buy = 950, sell = 190 },
	{ itemName = "war hammer", clientId = 3279, buy = 10000, sell = 470 },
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
