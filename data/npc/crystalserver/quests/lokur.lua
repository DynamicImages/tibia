local internalNpcName = "Lokur"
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
	lookHead = 57,
	lookBody = 79,
	lookLegs = 79,
	lookFeet = 95,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Don't forget to deposit your {money} here in the Tibian {Bank} before you head out for adventure.", yell = false },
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

	-- Mail dialogue from the leak lokur.npc (Topic=1): tell about the mail system on "yes".
	if MsgContains(message, "mail") then
		npcHandler:say("The mail system was invented by dwarfs! Do you want me to tell you about it?", npc, creature)
		npcHandler:setTopic(playerId, 10)
		return true
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 10 then
		npcHandler:say("The mail system enables you to send and receive letters and parcels. You can buy them here if you want.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 10 then
		npcHandler:say("Is there anything else, I can do for you?", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	end

	if MsgContains(message, "ticket") then
		if Player(creature):getStorageValue(Storage.WagonTicket) >= os.time() then
			npcHandler:say("Your weekly ticket is still valid. Would be a waste of {money} to purchase a second one", npc, creature)
			return true
		end

		npcHandler:say("Do you want to purchase a weekly ticket for the ore wagons? With it you can travel freely and swiftly through Kazordoon for one week. 250 gold only. Deal?", npc, creature)
		npcHandler:setTopic(playerId, 9)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) > 0 then
		local player = Player(creature)
		if npcHandler:getTopic(playerId) == 9 then
			if not player:removeMoneyBank(250) then
				npcHandler:say("You don't have enough {money}.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.WagonTicket, os.time() + 7 * 24 * 60 * 60)
			npcHandler:say("Here is your stamp. It can't be transferred to another person and will last one week from now. You'll get notified upon using an ore wagon when it isn't valid anymore.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) > 0 then
		npcHandler:say("No then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 6 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsKroox) ~= 1 then
			npcHandler:say("Come on, I have no clue what they are. Better ask my armorer Kroox for such nonsense.Go and ask him for good ol' Lokurs measurements, he'll know.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
		end
	end

	return true
end

-- Bank flavour keywords ported from the classic Lokur.lua StdModule set; bank operations themselves are handled by parseBank/parseBankMessages above.
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "change" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are three different coin types in Tibia: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. So if you'd like to {change} 100 gold into 1 platinum, simply say '{change gold}' and then '1 platinum'." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can {change} {money} for you. You can also access your {bank account}." })
keywordHandler:addKeyword({ "advanced" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your {bank} account will be used automatically when you want to {rent} a house or place an {offer} on an item on the {market}. Let me know if you want to know about how either one works." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "functions" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
keywordHandler:addKeyword({ "basic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can check the {balance} of your {bank} account, {deposit} {money} or {withdraw} it. You can also {transfer} {money} to other characters, provided that they have a vocation." })
-- Lokur's own keywords from the leak lokur.npc / gen-post.ndb (priority over the classic bank template "job").
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the royal postdwarf and damned proud of it." })
keywordHandler:addKeyword({ "office" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's not big but I like the company." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Lokur Stampsmasher, son of Earth of the Dragoneaters." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Too bad, I forgot my watch at home." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {depots} are very easy to use. Just step in front of them and you will find your items in them. They are free for all tibian citizens." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm selling letters and parcels." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {king} has a treasure room and does not need a {depot}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Imagine, they have a postoffice their too, jawoll." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Imagine, they have a postoffice their too, jawoll." })
keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, this human is persistant as a dwarf. A worthy leader indeed, jawoll." })
keywordHandler:addKeyword({ "postner" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, this human is persistant as a dwarf. A worthy leader indeed, jawoll." })
keywordHandler:addKeyword({ "postmasters guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The guild keeps things running. Organized and reliable. I appreciate that, jawoll." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our members are handpicked by {Kevin} {postner} in our {headquarter}." })
keywordHandler:addKeyword({ "headquarter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Its south of kazordoon. Just follow that road, can't miss it." })

npcHandler:setMessage(MESSAGE_GREET, "Yes? What may I do for you, |PLAYERNAME|? {Bank} business, perhaps?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Have a nice day.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Have a nice day.")
npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- Post shop restored from the classic Lokur.xml (angelion-86): parcel/letter/label.
npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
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
