local internalNpcName = "Ahmet"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 57,
	lookBody = 116,
	lookLegs = 97,
	lookFeet = 114,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}
npcConfig.shop = { -- Sellable items
	{ itemName = "basket", clientId = 2855, buy = 6 },
	{ itemName = "bottle", clientId = 2875, buy = 3 },
	{ itemName = "bucket", clientId = 2873, buy = 4 },
	{ itemName = "candelabrum", clientId = 2912, buy = 8 },
	{ itemName = "candlestick", clientId = 2917, buy = 2 },
	{ itemName = "closed trap", clientId = 3481, buy = 280, sell = 75 },
	{ itemName = "crowbar", clientId = 3304, buy = 260, sell = 50 },
	{ itemName = "crusher", clientId = 46627, buy = 500 },
	{ itemName = "cup", clientId = 2881, buy = 2 },
	{ itemName = "deed of ownership", clientId = 7866, buy = 1000 },
	{ itemName = "document", clientId = 2818, buy = 12 },
	{ itemName = "fishing rod", clientId = 3483, buy = 40, sell = 40 },
	{ itemName = "golden backpack", clientId = 2871, buy = 10 },
	{ itemName = "golden bag", clientId = 2863, buy = 4 },
	{ itemName = "hand auger", clientId = 31334, buy = 25 },
	{ itemName = "machete", clientId = 3308, buy = 6, sell = 6 },
	{ itemName = "net", clientId = 31489, buy = 50 },
	{ itemName = "parchment", clientId = 2817, buy = 8 },
	{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
	{ itemName = "plate", clientId = 2905, buy = 6 },
	{ itemName = "present", clientId = 2856, buy = 10 },
	{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
	{ itemName = "scroll", clientId = 2815, buy = 5 },
	{ itemName = "scythe", clientId = 3453, buy = 50, sell = 10 },
	{ itemName = "shovel", clientId = 3457, buy = 10, sell = 8 },
	{ itemName = "torch", clientId = 2920, buy = 2 },
	{ itemName = "vial of oil", clientId = 2874, buy = 20, count = 7 },
	{ itemName = "vial of water", clientId = 2874, buy = 40, count = 1 },
	{ itemName = "watch", clientId = 2906, buy = 20, sell = 6 },
	{ itemName = "waterskin of water", clientId = 2901, buy = 40, count = 1 },
	{ itemName = "wooden hammer", clientId = 3459, sell = 15 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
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

local ThreatenedDreams = Storage.Quest.U11_40.ThreatenedDreams
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "documents") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04) == 2 then
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 3)
			npcHandler:say({
				"You need some forged documents? But I will only forge something for a friend. ...",
				"The nomads at the northern oasis killed someone dear to me. Go and kill at least one of them, then we talk about your document.",
			}, npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.RewardOasis) == 1 then
			npcHandler:say("The slayer of my enemies is my friend! For a mere 1000 gold I will create the documents you need. Are you interested?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "mission") or MsgContains(message, "quest") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) < 1 then
			npcHandler:say({
				"What are you talking about?? I was robbed!!!! Someone catch those filthy thieves!!!!! GUARDS! ...",
				"<nothing happens>....<SIGH> Like usual, they hide at the slightest sign of trouble! YOU! Want to earn some quick money?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) == 1 or player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves) == 2 then
			npcHandler:say("Did you find my stuff?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "book") then
		npcHandler:say("I see: You want me to add an additional story to this book. A legend about how it brings ill luck to kill a white deer. I could do that, yes. It costs 5000 gold, however. Are you still interested?", npc, creature)
		npcHandler:setTopic(playerId, 5)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeMoneyBank(1000) then
				player:addItem(7866, 1)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 5)
				npcHandler:say("And here they are! Now forget where you got them from.", npc, creature)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say({
				"Of course you do! Go hunt down the thieves and bring back the stuff they have stolen from me. ...",
				" I saw them running out of town and then to the north. Maybe they hide at the oasis.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves, 1)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(235, 1) then
				npcHandler:say("GREAT! If you ever need a {job} as my personal security guard, let me know. Here is the reward I promised you.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.StealFromThieves, 3)
				player:addItem(3031, 100)
				player:addItem(3725, 100)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Come back when you find my stuff.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getStorageValue(ThreatenedDreams.Mission01[1]) == 1 and player:getStorageValue(ThreatenedDreams.Mission01.PoacherChest) == 1 then
				if player:getItemCount(25235) >= 1 and player:getMoney() >= 5000 then
					player:removeMoney(5000)
					npcHandler:say({
						"Well then. Here, take the book, I added the story. Oh, just a piece of advice: Not to inflame prejudice but poachers are of rather simple disposition. I doubt they are ardent readers. ...",
						"So if you want to make sure they read this anytime soon, perhaps don't hide the book in a shelf or chest. Make sure to place it somewhere where they will find it easily, like very obviously on a table or something.",
					}, npc, creature)
					player:setStorageValue(ThreatenedDreams.Mission01[1], 2)
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("You need 5000 gps and book with ancient legends.", npc, creature)
				end
			else
				npcHandler:say("You are not in this mission.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end


npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Have a look at the largest sortiment of general {goods} in town." },
}

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and six-packs of {worms}, too." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and six-packs of {worms}, too." })
keywordHandler:addKeyword({ "dwarfes" }, StdModule.say, { npcHandler = npcHandler, text = "We rarely see a traveler of the small folk here." })
keywordHandler:addKeyword({ "elfes" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight in our lands." })
keywordHandler:addKeyword({ "false gods" }, StdModule.say, { npcHandler = npcHandler, text = "The great traitors are trying to doom us." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and six-packs of {worms}, too." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the path to {ascension} which the {chosen} may follow." })
keywordHandler:addKeyword({ "undeath" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the path to {ascension} which the {chosen} may follow." })
keywordHandler:addKeyword({ "worm" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {worms} only in sixpacks for 5 gold each, how many sixpacks of {worms} do you want to {buy}?" })
keywordHandler:addKeyword({ "worms" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {worms} only in sixpacks for 5 gold each, how many sixpacks of {worms} do you want to {buy}?" })
npcHandler:setMessage(MESSAGE_GREET, "Be mourned pilgrim in flesh. I'm selling general {goods}. Just ask me for a {trade}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "What do you mean with 'bye'?? You got to stay here dutifully!!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- Classic dialogue ported from Ahmet.lua (dialect-residual c1a):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "akh'rah uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Akh}'{rah} {Uthun} is what we are." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight in our lands." })
keywordHandler:addKeyword({ "oldpharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "The foolish old {pharaoh} withheld knowledge and power from his son, knowing that he would surpass him in every aspects. But his son granted him the chance to ascend." })
keywordHandler:addKeyword({ "arkhothep" }, StdModule.say, { npcHandler = npcHandler, text = "Blessed be the {pharaoh}. He is our saviour. I hope that one day I will be {chosen}." })
keywordHandler:addKeyword({ "ashmunrah" }, StdModule.say, { npcHandler = npcHandler, text = "Blessed be the {pharaoh}. He is our saviour. I hope that one day I will be {chosen}." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "" })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "Our city will endure the sands of the desert and the grinding teeth of {time}." })
keywordHandler:addKeyword({ "mortality" }, StdModule.say, { npcHandler = npcHandler, text = "{Mortality} is our curse. Mourned shall we be." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, text = "Godhood is at our disposal if only we throw of the shackles of mortal flesh." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "The foolishness of their ways will eventually spell their doom." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, text = "Our {pharaoh} holds the key to our {ascension}. Praised be our {pharaoh}." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "We rarely see a traveler of the small folk here." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "He was close to the truth, but he lacked the wisdom and vision of our {pharaoh}." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The {temple} is a school for us mourned mortals. The teachings of the {temple} help us to find our way through our mortal days." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, text = "The eternal burrowers are the keepers of all the secrets their kind has unearthed in countless aeons." })
keywordHandler:addKeyword({ "chosen" }, StdModule.say, { npcHandler = npcHandler, text = "Only the most worthy and pious are {chosen} to join the armies of the {pharaoh}. In {undeath} they follow the path of {ascension}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The vain cities of the Tibian continent think they are at the centre of the universe. Little do they know about the wisdom of the {pharaoh}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "The vain cities of the Tibian continent think they are at the centre of the universe. Little do they know about the wisdom of the {pharaoh}." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "Life here is harsh, but only this way can we deny the temptations that might damage our {Rah} and our {Uthun} to our traitorous flesh." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "The {palace} is the home of our beloved {pharaoh}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "The world is nothing but a sigil of death, a monument of decay. We have to attune to death to become one with the world." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The vain cities of the Tibian continent think they are at the centre of the universe. Little do they know about the wisdom of the {pharaoh}." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "The vain cities of the Tibian continent think they are at the centre of the universe. Little do they know about the wisdom of the {pharaoh}." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "We rarely see a traveler of the small folk here." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight in our lands." })
keywordHandler:addKeyword({ "false" }, StdModule.say, { npcHandler = npcHandler, text = "The great traitors are trying to doom us." })
keywordHandler:addKeyword({ "undea" }, StdModule.say, { npcHandler = npcHandler, text = "{Undeath} is the path to {ascension} which the {chosen} may follow." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, text = "The {Uthun} is that what we learn and remember." })
keywordHandler:addKeyword({ "mourn" }, StdModule.say, { npcHandler = npcHandler, text = "We are mortals and thus miserable creatures that are to be mourned." })
keywordHandler:addKeyword({ "arena" }, StdModule.say, { npcHandler = npcHandler, text = "The {arena} is east of here." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })
keywordHandler:addKeyword({ "light" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} torches, candlesticks, candelabra, and oil." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am the mourned Ahmet." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It were foolish of me to tell you the {time}, because then you won't {buy} a watch." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} {equipment} of all sorts." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "{Elves} are a rare sight in our lands." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, text = "Your cursed bodys are called the {Akh}. As long as we are alive the {Akh} makes us weak and vulnerable." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, text = "The {Rah} could be called our soul." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} shovels, picks, scythes, bags, ropes, backpacks, plates, cups, scrolls, documents, parchments, lightsources and watches. Of course, I {sell} fishing rods and {worms}, too." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
