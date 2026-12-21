local internalNpcName = "Arito"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 59,
	lookBody = 111,
	lookLegs = 99,
	lookFeet = 115,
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

local function greetCallback(npc, player)
	if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask) == 2 then
		npcHandler:setMessage(MESSAGE_GREET, "Thank god you are back!! Did you find....err...what we were talking about??")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Be mourned, pilgrim in flesh. Be mourned in my {tavern}.")
	end

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local AritosTask = player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask)

	-- Check if the message contains "nomads"
	if MsgContains(message, "nomads") then
		if AritosTask <= 0 and player:getItemCount(7533) > 0 then
			npcHandler:say({
				"What?? My {name} on a deathlist which you retrieved from a nomad?? Show me!! ...",
				"Oh my god! They found me! You must help me! Please !!!! Are you willing to do that?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		-- Check if the message contains "yes"
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 and AritosTask <= 0 then
			npcHandler:say({
				"Thank you thousand {times}! Well, I think I start telling you what I think they are after...",
				"You have to know, I was one of them before I opened that shop here. Sure they fear about their hideout being revealed by me. Please go to the north, there is a small cave in the mountains with a rock in the middle. ...",
				"If you stand in front of it, place a scimitar - which is the weapon of the nomads - left of you and make a sacrifice to the earth by pouring some water on the floor to your right. ...",
				"The entrance to their hideout will be revealed in front of you. I don't know who is in charge there right now but please tell him that I won't spoil their secret...",
				"... well, I just told you but anyway .... I won't tell it to anybody else. Now hurry up before they get here!!",
			}, npc, creature)
			if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart) <= 0 then
				player:setStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart, 1)
			end
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask, 1)
			npcHandler:setTopic(playerId, 0)
		elseif AritosTask == 2 then
			npcHandler:say("And what did they say?? Do I have to give up everything here? Come on tell me!!", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
		-- Check if the message contains "Acquitted" and topic is 2
	elseif MsgContains(message, "Acquitted") and npcHandler:getTopic(playerId) == 2 and AritosTask == 2 then
		npcHandler:say("These are great {news}!! Thank you for your help! I don't have much, but without you I wouldn't have anything so please take this as a reward.", npc, creature)
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask, 3)
		player:addItem(3035, 100)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Come in, have a drink and something to eat." },
}

npcHandler:setMessage(MESSAGE_FAREWELL, "Do visit us again.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Do visit us again.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Sure, browse through my {offers}.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

-- npc-converter additions MOVED to top level 2026-10-25 (were inside
-- greetCallback's AritosTask == 2 branch, so they only registered when
-- a player greeted at that storage -- never for normal players, prover).
-- Texts byte-identical to the moved lines. ORDER MATTERS: the matcher is
-- substring + first-registered-wins, so "akh'rah uthun" MUST precede
-- "akh", and the whole block MUST precede the classic block below
-- ("uthun"/"rah"/"have"/"new"/"rumor"/"undea" would otherwise swallow
-- these phrases; the shared-substring pairs carry identical texts, so
-- the only behaviour change is the long phrase finally winning).
-- Proven second layer this also fixes: at storage == 2, "akh'rah uthun"
-- used to answer the original "uthun" line (boot registration beat the
-- greet-time node); now the top-level long phrase wins outright.
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh}'{rah} {Uthun} is what constitutes our self." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh} is our body, both in death and in life." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "For us mortals {ascension} is but a distant dream." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard some blasphemous adventurers have excavated one of the ancient burial sites in the desert." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard some blasphemous adventurers have excavated one of the ancient burial sites in the desert." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is a blessing." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is a blessing." })

-- Classic dialogue ported from Arito.lua (dialect-residual c1a):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "This servant of evil won't even dare to enter our {city} and to call the wrath of our {pharaoh} upon him." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} does not have any use for such a weapon. Powerful though it may be, it is nothing compared to his divine power." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is a marvel. It is the envy of the whole world." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} is our father, shepherd and teacher." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, text = "{Mortality} keeps us from finding our way to {ascension}." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "A foolish king who resides over foolish mortals." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "A {city} of the lost." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} is our father, shepherd and teacher." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "I know little about his heretic teachings." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, text = "This {tavern} is called the 'Old Scarab's Shell'." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is the twin sister of {Thais}. Another {city} that has not found the true path yet." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "This is our continent. {Ankrahmun} is its biggest and most marvelous {city}." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "The residence of our beloved {pharaoh} can be found to the south of the {arena}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} is to the east, not far from the shore." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "The {arena} is located close to the centre of {Ankrahmun}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais} is the capital of an insolent realm. Its people embrace life without understanding the alternative." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Why, this is our world of course." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard some blasphemous adventurers have excavated one of the ancient burial sites in the desert." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is a blessing." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Uthun} is what we learn and remember." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "{Mortality} is a curse. That is why mortals have to be mourned." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Arito." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Our {army} is strong and unyielding." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} is a marvel. It is the envy of the whole world." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, text = "Looking for {food}? I have lemonade, wine, water, bread, cheese, ham, meat and fish." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is exactly |{TIME}|." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the owner of this {tavern}." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard some blasphemous adventurers have excavated one of the ancient burial sites in the desert." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} is our lifeforce. It is the source of our inner light." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I can {offer} you bread, cheese, ham or meat." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 8 },
	{ itemName = "cheese", clientId = 3607, buy = 12 },
	{ itemName = "fish", clientId = 3578, buy = 6 },
	{ itemName = "ham", clientId = 3582, buy = 16 },
	{ itemName = "ice cube", clientId = 7441, sell = 250 },
	{ itemName = "meat", clientId = 3577, buy = 10 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 1, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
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
