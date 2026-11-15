local internalNpcName = "Zebron"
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
	lookHead = 114,
	lookBody = 18,
	lookLegs = 71,
	lookFeet = 128,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hey mate, up for a game of dice?" },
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

-- STAGED REPLACEMENT for data/npc/crystalserver/services/zebron.lua
-- (Kissing a Pig Quest, mission "Play with Zebron", 8.10).
-- Served Zebron had the money/dice gambling game only (topics
-- 0-4). Added here (diff = this header + "kiss"/"worthy" branches
-- + topic-10 "yes" handling + the streak table, nothing else):
-- "kiss" -> transcript line; "worthy" -> transcript challenge
-- ("beat me 3 times in a row", topic 10); each "yes" (topic 10)
-- plays one dice game: both roll 1-6 (ties re-rolled invisibly --
-- no tie outcome is recorded, so no tie line is invented); win ->
-- "You win with P over Z. You'll keep your 25 gold this time. Are
-- you ready for another game?"; third consecutive win -> secrets
-- line + Zebron flag = 1; loss -> 25 gold taken (removeMoney) and
-- the SERVED loss line ("Ok, here we go ... X! You have lost. Bad
-- luck. One more game?") reused, since no quest loss line is
-- recorded. A loss resets the streak. "No" during the quest game
-- falls through to the served no-line and exits the game (topic 1).
-- Winning costs nothing; losing costs 25 gold (spoiler). Too poor
-- to pay a loss -> served "I am sorry, but you don't have so much
-- money." + game over (topic 0). The quest game is replayable
-- after completion (flag stays set, no second grant).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.Zebron (41364).

local zebronStreak = {}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "kiss") then
		npcHandler:say("Ah, love is the most exciting game of all. I've learnt a few tricks of this game, too and I might share them with someone worthy.", npc, creature)
	elseif MsgContains(message, "worthy") then
		npcHandler:say("If you want to learn my kissing secrets, you will have to beat me in a game of dice first! Your bet is 25 gold a game, beat me 3 {times} in a row and I will tell you all my littlesecrets. Are you interested?", npc, creature)
		zebronStreak[playerId] = 0
		npcHandler:setTopic(playerId, 10)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			npc:getPosition():sendMagicEffect(CONST_ME_CRAPS)
			local playerRoll, zebronRoll = math.random(6), math.random(6)
			while playerRoll == zebronRoll do
				playerRoll, zebronRoll = math.random(6), math.random(6)
			end
			if playerRoll > zebronRoll then
				zebronStreak[playerId] = (zebronStreak[playerId] or 0) + 1
				if zebronStreak[playerId] >= 3 then
					npcHandler:say("You win with " .. playerRoll .. " over " .. zebronRoll .. ". I'm mildly impressed. You've beaten me 3 {times} in a row, so what? Oh well, now listen to my secrets: <whisper> <whisper> <whisper>. Interesting,isn't it?", npc, creature)
					player:setStorageValue(Storage.Quest.U8_1.KissingAPig.Zebron, 1)
					zebronStreak[playerId] = 0
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("You win with " .. playerRoll .. " over " .. zebronRoll .. ". You'll keep your 25 gold this {time}. Are you ready for another game?", npc, creature)
				end
			else
				zebronStreak[playerId] = 0
				if not player:removeMoney(25) then
					npcHandler:say("I am sorry, but you don't have so much money.", npc, creature)
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("Ok, here we go ... " .. playerRoll .. "! You have lost. Bad luck. One more game?", npc, creature)
				end
			end
		elseif npcHandler:getTopic(playerId) == 0 then
			npcHandler:say("Hmmm, would you like to play for {money} or for a chance to win your own {dice}?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 4 then
			if not player:removeMoneyBank(100) then
				npcHandler:say("I am sorry, but you don't have so much money.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return false
			end

			npc:getPosition():sendMagicEffect(CONST_ME_CRAPS)
			local realRoll = math.random(30)
			local roll = math.random(5)
			if realRoll < 30 then
				npcHandler:say("Ok, here we go ... " .. roll .. "! You have lost. Bad luck. One more game?", npc, creature)
			else
				npcHandler:say("Ok, here we go ... 6! You have won a dice, congratulations. One more game?", npc, creature)
				player:addItem(5792, 1)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "game") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("So you care for a civilized game of dice?", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "money") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("I thought so. Okay, I will roll a dice. If it shows 6, you will get five {times} your bet. How much do you want to bet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "dice") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Hehe, good choice. Okay, the price for this game is 100 gold pieces. I will roll a dice. If I roll a 6, you can have my dice. Agreed?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif tonumber(message) then
		local amount = tonumber(message)
		if amount < 1 or amount > 99 then
			npcHandler:say("I am sorry, but I accept only bets between 1 and 99 gold. I don't want to ruin you after all. How much do you want to bet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
			return false
		end

		if not player:removeMoneyBank(amount) then
			npcHandler:say("I am sorry, but you don't have so much money.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return false
		end

		npc:getPosition():sendMagicEffect(CONST_ME_CRAPS)
		local roll = math.random(6)
		if roll < 6 then
			npcHandler:say("Ok, here we go ... " .. roll .. "! You have lost. Bad luck. One more game?", npc, creature)
		else
			npcHandler:say("Ok, here we go ... 6! You have won " .. amount * 5 .. ", congratulations. One more game?", npc, creature)
			player:addMoney(amount * 5)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") then
		npcHandler:say("Oh come on, don't be a child.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Greetings, high roller. So you care for a game, |PLAYERNAME|?")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Hey, you can't leave. Luck is smiling on you. I can feel it!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Hey, you can't leave, |PLAYERNAME|. Luck is smiling on you. I can feel it!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, I am just sitting around here and gamble now and then." })
keywordHandler:addKeyword({ "tavern" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a fine place to be around, isn't it?" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am known as Zebron." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, our beloved {king}! Bless him for the gambling {licence} of {Venore}." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah, our beloved {king}! Bless him for the gambling {licence} of {Venore}." })
keywordHandler:addKeyword({ "licence" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care much for that law stuff, but as far as I know those {Venore} merchants got a royal gambling {licence} for the city." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Aaaah, {Venore}, {Venore}, what a wonderful town. Especially for someone with love for gambling like me." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hehe, they spent a good part of their salary here in the {tavern}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I would not bet that anyone will ever find it." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is a bit too conservative for me." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What would I need more than that what I can get right here?" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Carlin}, the beerless ... what a shame." })
keywordHandler:addKeyword({ "hugo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I had a cousin named {hugo}, why do you ask?" })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, always the same chitchat. Swampelves this and {amazons} that ... blah blah." })
keywordHandler:addKeyword({ "rumo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, always the same chitchat. Swampelves this and {amazons} that ... blah blah." })
keywordHandler:addKeyword({ "swamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, always the same chitchat. Swampelves this and {amazons} that ... blah blah." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, always the same chitchat. Swampelves this and {amazons} that ... blah blah." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is exactly |{TIME}|." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
