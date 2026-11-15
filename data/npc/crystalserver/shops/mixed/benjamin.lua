local internalNpcName = "Benjamin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 116,
	lookBody = 79,
	lookLegs = 117,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Welcome to the post {office}!" },
	{ text = "If you need help with letters or parcels, just ask me. I can explain everything." },
	{ text = "Hey, send a letter to your friend now and then. Keep in touch, you know." },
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

-- Legacy dialogue (ported from Jiddo 7.7 Benjamin)
keywordHandler:addKeyword({ "kevin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That {name} sounds familiar... who might that be..." })
keywordHandler:addKeyword({ "postner" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That {name} sounds familiar... who might that be..." })
keywordHandler:addKeyword({ "postmasters guild" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hm, I think I heard about that guild... oh wait, I am a member!" })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Uh... oh... Uhm... {Join} what?" })
keywordHandler:addKeyword({ "headquarter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Its just... I mean... there was that road, oh yes, its that house at that road." })
-- Coordinator fix-up (TibiaLegacy port, 2026-10-23): the legacy "mission"/"quest"
-- answers were placeholder copy ("Sorry, I'm just an illusion NPC, wait to next
-- update...") and a keyword node here would also preempt this file's postman
-- quest callback flow. Not ported; the quest is reached through the flow itself.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am working here at the post {office}. If you have questions about the Royal Tibia Mail System or the {depots} ask me." })
keywordHandler:addKeyword({ "office" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am always in my {office}. You are welcome at any {time}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Benjamin." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {depots} are very easy to use. Just step in front of them and you will find your items in them. They are free for all tibian citizens. Hail our {king}!" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oops, the {king}? I... can't remember his {name}..." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, {King} {Tibianus}, our wise ruler. He is sick for some {time}, isn't he?" })
keywordHandler:addKeyword({ "quentin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ooooh, nice man, visits me often... I think." })
keywordHandler:addKeyword({ "lynda" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is SO pretty!" })
keywordHandler:addKeyword({ "harkath" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, young {Harkath} will be a fine warrior some day." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "TO THE ARMS! MAN THE WALLS! {FERUMBRAS} IS NEAR!" })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "TO THE ARMS! MAN THE WALLS! {FERUMBRAS} IS NEAR!" })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "TO THE ARMS! MAN THE WALLS! {FERUMBRAS} IS NEAR!" })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ham? No thanks, I ate fish already." })
keywordHandler:addKeyword({ "frodo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Frodo}... {Frodo}... ? Uhm... isn't that the man that brings me food at lunchtime?" })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He sells equipment." })
keywordHandler:addKeyword({ "elane" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, she lives next door. I think she's a dentist, I sometimes hear some cries." })
keywordHandler:addKeyword({ "muriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This {Muriel} has a lot of correspondence." })
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Never heared of him." })
keywordHandler:addKeyword({ "marvik" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is always talking of healing me but I am fine... I fear he is a little nuts, poor man." })
keywordHandler:addKeyword({ "bozo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He hangs around here quite often. He claimes, I inspire him." })
keywordHandler:addKeyword({ "baxter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This naughty child, always stealing apples!" })
keywordHandler:addKeyword({ "sherry" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't drink alcohol while on duty." })
keywordHandler:addKeyword({ "lugri" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "NO! NO! NO! GO AWAY!." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can't remember that someone named like that lives here." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I don't read the letters we transmit." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the town you are currently in." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can sent letters and parcels to {Carlin}." })
keywordHandler:addKeyword({ "xodet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The young sorcerer is a good businessman." })
keywordHandler:addKeyword({ "quero" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I love his music! He is my best friend and I visit him as often as I can." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Now it's |{TIME}|. Maybe you want to buy a watch?" })

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		local player = Player(creature)
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsBenjamin) ~= 1 then
			npcHandler:say("Oh they don't change that much since in the old days as... <tells a boring and confusing story about a cake, a parcel, himself and two squirrels, at least he tells you his measurements in the end> ", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsBenjamin, 1)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end


-- npc-converter additions (add-only merge; per-line provenance in report.md)
npcHandler:setMessage(MESSAGE_GREET, "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the {mail} system.")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_WALKAWAY, "It was a pleasure to help you |PLAYERNAME|.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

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

npcType:register(npcConfig)
