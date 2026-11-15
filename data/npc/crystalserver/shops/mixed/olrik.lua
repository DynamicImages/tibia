local internalNpcName = "Olrik"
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
	lookHead = 115,
	lookBody = 79,
	lookLegs = 117,
	lookFeet = 76,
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

-- Legacy dialogue (ported from Jiddo 7.7 Olrik)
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
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Olrik." })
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
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's |{TIME}|." })

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsOlrik) ~= 1 then
			npcHandler:say("My measurements? Listen, lets make that a bit more exciting ... No, no, not what you think! I mean let's gamble. I will roll a dice. If I roll a 6 you win and I'll tell you what you need to know, else I win and get 5 gold. Deal? ", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if player:getMoney() + player:getBankBalance() >= 5 then
			player:removeMoneyBank(5)
			local number = math.random(6)
			if number ~= 6 then
				npcHandler:say("Ok, here we go ... " .. number .. "! You lose! Try again.", npc, creature)
			else
				npcHandler:say("Ok, here we go ... " .. number .. "! You have won! How lucky you are! So listen ...<tells you what you need to know> ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsOlrik, 1)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I look forward to meet them one day." })
keywordHandler:addKeyword({ "asha thrazi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Farewell." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are so wise and have an aura of mystic around them." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I honor all gods." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are so familiar with the woods and move with unparalleled grace." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Uhm, let's say I prefer the company of {elves}." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What a noble and graceful race." })
keywordHandler:addKeyword({ "humans" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I feel so clumsy around those {elves}." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are so diligent in the things they do and such awesome fighters." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You should talk to the {elves} about that." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The ambassador is the best choice for this position of responsibility." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I wonder where they have gone." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What nasty creatures." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Those generous merchants are charming people. I am always looking forward their visits." })
npcHandler:setMessage(MESSAGE_GREET, "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the {mail} system.")
npcHandler:setMessage(MESSAGE_FAREWELL, "It was a pleasure to help you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the {name} of the {receiver} in the first line.")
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
