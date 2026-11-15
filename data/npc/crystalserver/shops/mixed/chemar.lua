local internalNpcName = "Chemar"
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
	lookHead = 95,
	lookBody = 3,
	lookLegs = 14,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Ask me if you need letters or {parcels}. I'll deliver them via airmail, of course!" },
	{ text = "Feel the wind in your hair during one of my carpet {rides}!" },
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

local function hasCheese(player)
	return player:getItemCount(169) > 0
end

local function addTravelKeyword(keyword, text, cost, destination, condition)
	if condition then
		keywordHandler:addKeyword({ keyword }, StdModule.say, {
			npcHandler = npcHandler,
			text = "Never heard about a place like this.",
		}, condition)
		-- No return here: the travel node below must still register, or a
		-- player who HAS met the condition can never ride (the refusal
		-- node's condition simply stops matching and the handler falls
		-- through to the travel node). Same helper shape as the other
		-- carpet pilots (uzon/pino/gewen/...). Chemar's used to return
		-- early, which made his farmine/zao routes unreachable for
		-- everyone -- proven in readiness/DIALECT-RESIDUAL.md.
	end

	local travelKeyword = keywordHandler:addKeyword({ keyword }, StdModule.say, {
		npcHandler = npcHandler,
		text = text ~= "" and text or "Do you seek a ride to " .. keyword:titleCase() .. " for |TRAVELCOST|?",
		cost = cost,
		discount = "postman",
	})

	travelKeyword:addChildKeyword({ "yes" }, StdModule.say, {
		npcHandler = npcHandler,
		text = "Ugh... What is that stench? Cough! Cough! Not scarab cheese! Get out of here!",
		reset = true,
	}, hasCheese)

	travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, {
		npcHandler = npcHandler,
		premium = false,
		text = "Hold on!",
		cost = cost,
		discount = "postman",
		destination = destination,
	}, function(player)
		return not hasCheese(player)
	end)

	travelKeyword:addChildKeyword({ "no" }, StdModule.say, {
		npcHandler = npcHandler,
		text = "You shouldn't miss the experience.",
		reset = true,
	})
end

addTravelKeyword("farmine", "Do you seek a ride to Farmine for |TRAVELCOST|?", 60, Position(32983, 31539, 1), function(player)
	return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
end)

addTravelKeyword("zao", "Do you seek a ride to Farmine for |TRAVELCOST|?", 60, Position(32983, 31539, 1), function(player)
	return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
end)

addTravelKeyword("edron", "", 40, Position(33193, 31784, 3))
addTravelKeyword("svargrond", "", 60, Position(32253, 31097, 4))
addTravelKeyword("femor hills", "", 60, Position(32536, 31837, 4))
keywordHandler:addAliasKeyword({ "hills" })
addTravelKeyword("kazordoon", "", 80, Position(32588, 31941, 0))
keywordHandler:addAliasKeyword({ "kazor" })

-- The classic's topic exchanges (flying-carpet joke, airmail explainer,
-- conversational parcel sale), as keyword nodes. Parcel: 15 gold, items
-- in this datapack's ids (parcel 3503, label 3507, crystal coin 3043).
-- The "flying" node is registered BEFORE the "fly" keyword below on
-- purpose: keyword matching is substring-based, so "flying" would
-- otherwise be swallowed by "fly" (in the classic, the callback saw
-- "flying" first too).
local flyingKeyword = keywordHandler:addKeyword({ "flying" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to buy a {flying} carpet for 5000 platinum coins?" })
flyingKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, I am sorry, but you have no pilot licence.", reset = true }, function(player)
	return player:getItemCount(3043) >= 500
end)
flyingKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "You don't own enough worldly wealth to afford this item.", reset = true })
flyingKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "Maybe another day then, my friend.", reset = true })

local mailKeyword = keywordHandler:addKeyword({ "mail" }, StdModule.say, { npcHandler = npcHandler, text = "Our {mail} system is unique! And everyone can use it. Do you want to know more about it?" })
mailKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "The Darashian Airmail System enables you to send and receive letters and {parcels}. You can buy them here if you want.", reset = true })

local parcelKeyword = keywordHandler:addKeyword({ "parcel" }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to buy a {parcel} for 15 gold?" })
parcelKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are. Don't forget to write the {name} and the address of the receiver on the label. The label has to be in the {parcel} before you put the {parcel} in a mailbox.", reset = true }, function(player)
	return player:getMoney() >= 15
end, function(player)
	player:removeMoney(15)
	player:addItem(3503, 1)
	player:addItem(3507, 1)
end)
parcelKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, you have not enough gold to buy a {parcel}.", reset = true })

npcHandler:setMessage(MESSAGE_GREET, "{Daraman}'s blessings, traveller |PLAYERNAME|.")
keywordHandler:addKeyword({ "fly" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?",
})

-- Classic airmail dialogue, ported from data/npc/scripts/Chemar.lua (the
-- shadowed classic). The passage family points at this file's own route
-- list (the classic text named only Femor Hills/Edron; the live file
-- flies more routes, so its own "fly" wording is reused for truth).
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Chemar Ibn Kalith." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a licensed carpetpilot and responsible for the Darashian airmail. I can bring you to the {Femor Hills}, {Edron}, or you can buy letters and {parcels}." })
keywordHandler:addKeyword({ "caliph" }, StdModule.say, { npcHandler = npcHandler, text = "The {caliph} depends heavily on his carpetfleet for commerce and for war alike." })
keywordHandler:addKeyword({ "kazzan" }, StdModule.say, { npcHandler = npcHandler, text = "The {caliph} depends heavily on his carpetfleet for commerce and for war alike." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "The prophet of our people; praised be his {name}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "This scourge of the west may have connections to the evil soils in {Drefia}." })
keywordHandler:addKeyword({ "derfia" }, StdModule.say, { npcHandler = npcHandler, text = "In the west a big city existed. Its people were corrupted and drew the wrath of the djinn upon them and {Drefia} was destroyed." })
keywordHandler:addKeyword({ "drefia" }, StdModule.say, { npcHandler = npcHandler, text = "In the west a big city existed. Its people were corrupted and drew the wrath of the djinn upon them and {Drefia} was destroyed." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "I have been almost everywhere in the world and think it's only a myth." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I think it's a rolemodel for what befalls people if they forget the teachings of {Daraman}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "That city is getting noisier and more crowded each month." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "Our carpetpilots bring in too many {news} to recall them all." })
keywordHandler:addKeyword({ "rumour" }, StdModule.say, { npcHandler = npcHandler, text = "Our carpetpilots bring in too many {news} to recall them all." })
keywordHandler:addKeyword({ "rumor" }, StdModule.say, { npcHandler = npcHandler, text = "Our carpetpilots bring in too many {news} to recall them all." })
keywordHandler:addKeyword({ "passage" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "go" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "transport" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "ride" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "trip" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "I can {fly} you to {Edron}, {Svargrond}, {Kazordoon} or {Femor Hills} if you like. Where do you want to {go}?" })
keywordHandler:addKeyword({ "femur" }, StdModule.say, { npcHandler = npcHandler, text = "Are you sure that you are not talking about the {FEMOR Hills}?" })
keywordHandler:addKeyword({ "femor" }, StdModule.say, { npcHandler = npcHandler, text = "Are you sure that you are not talking about the {FEMOR Hills}?" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's |{TIME}|, precisely." })

npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "It was a pleasure to help you, |PLAYERNAME|.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "label", clientId = 3507, buy = 1 },
	{ itemName = "letter", clientId = 3505, buy = 8 },
	{ itemName = "parcel", clientId = 3503, buy = 15 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end

npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end

npcType.onCheckItem = function(npc, player, clientId, subType) end
npcType:register(npcConfig)
