local internalNpcName = "Elvith"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 76,
	lookBody = 3,
	lookLegs = 0,
	lookFeet = 76,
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
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} musical {instruments} of many kinds." })
keywordHandler:addKeyword({ "instruments" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "music" }, StdModule.say, { npcHandler = npcHandler, text = "{Music} is an attempt to condensate emotions in {harmonies} and save them for the {times} to come." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} has its own {song}. Close your eyes and listen to the symphony of the seasons." })
keywordHandler:addKeyword({ "song" }, StdModule.say, { npcHandler = npcHandler, text = "Everything is a {song}. Life, death, history ... everything. To listen to the {song} of something is the first step to understand it." })
keywordHandler:addKeyword({ "melody" }, StdModule.say, { npcHandler = npcHandler, text = "Everything is a {song}. Life, death, history ... everything. To listen to the {song} of something is the first step to understand it." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, text = "We are the most graceful of all races. We feel the {music} of the universe in our hearts and souls." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "They could dig some halls for a big musical event, but they won't listen to me about that matter." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "I bet they were great musicians." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "That is some god the {humans} worship. Our pople are not interested in this gods anymore." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, text = "They are too loud and don't even understand the concept of a {melody}." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "The other {deraisim} are too much concerned with mastering the nature so they don't listen to its {music} anymore." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "The {Cenath} think they know the 'art' but the only true art is the {music}." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, text = "I went down to the mines and tried to lighten up their spirit, the foolish creatures did not listen to my {songs}, though." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I don't feel like teaching {magic} today." })
keywordHandler:addKeyword({ "hellgate" }, StdModule.say, { npcHandler = npcHandler, text = "For the worst of crimes, criminals are cast into {hellgate}. It is said no one can return from there. Since it is not actually forbidden to enter {hellgate}, you might convince {Elathriel} to grant you entrance." })

-- STAGED REPLACEMENT for data/npc/crystalserver/shops/mixed/elvith.lua
-- (Kissing a Pig Quest, mission "Poem for Elvith", 8.10).
-- Served Elvith had a "love poem" shop line only (poem scroll 200
-- gp). Added here (diff = this header + "kiss"/"poem" branches +
-- topic-10 "yes" handling, nothing else): "kiss" -> transcript
-- lines ("I will not share the secrets of kissing with someone
-- not worthy. Impress me! ..." + parchment/inkwell hint) and sets
-- ElvithAsked=1, opening the poem-writing window (see
-- poem_writing.lua); "poem" -> "Do you have a love poem that might
-- impress me?" (topic 10); "yes" (topic 10) -> if a perfect poem
-- is ready (PoemReady=1) and a parchment is taken: genius lines,
-- Elvith flag = 1, "Poet Laureate" achievement. "Yes" without a
-- ready poem, and "poem"/"yes" after completion, repeat the ask
-- line (GT text reuse, no second grant). Note the branch order:
-- "love poem" (served shop) MUST precede "poem", since the former
-- contains the latter.
-- Storages (see NOTES.md patch): U8_1.KissingAPig.Elvith (41362),
-- ElvithAsked (41371), PoemReady (41372).

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "songs of the forest") then
		npcHandler:say({
			"The last issue I had was bought by Randor Swiftfinger. He was banished through the {hellgate} and probably took the book with him ...",
			"I would not recommend seeking him or the book there, but of course it is possible.",
		}, npc, creature)
	elseif MsgContains(message, "love poem") then
		npcHandler:say("Do you want to {buy} a poem scroll for 200 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "kiss") then
		npcHandler:say({
			"I will not share the secrets of kissing with someone not worthy. Impress me! Write a {good} love poem and then show it to me ...",
			"You can {buy} {poetry} parchment at the Thaian embassy. Use an inkwell on it to write a poem.",
		}, npc, creature)
		player:setStorageValue(Storage.Quest.U8_1.KissingAPig.ElvithAsked, 1)
	elseif MsgContains(message, "poem") then
		npcHandler:say("{Do you have} a love poem that might impress me?", npc, creature)
		npcHandler:setTopic(playerId, 10)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			local K = Storage.Quest.U8_1.KissingAPig
			if player:getStorageValue(K.Elvith) == 1 then
				npcHandler:say("{Do you have} a love poem that might impress me?", npc, creature)
			elseif player:getStorageValue(K.PoemReady) == 1 and player:removeItem(172, 1) then
				npcHandler:say({
					"You are a pure genius! You should really consider writing a few {songs} for me. It's a pleasure to share my little secrets with you. So listen <whisper> <whisper>.",
				}, npc, creature)
				player:setStorageValue(K.Elvith, 1)
				player:addAchievement("Poet Laureate")
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("{Do you have} a love poem that might impress me?", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 1 then
			npcHandler:setTopic(playerId, 0)
			local player = Player(creature)
			if not player:removeMoneyBank(200) then
				npcHandler:say("You don't have enough money.", npc, creature)
				return true
			end

			player:addItem(6119, 1)
			npcHandler:say("Here it is.", npc, creature)
		end
	end
	return true
end

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Ashari, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Asha Thrazi, |PLAYERNAME|." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "They could at least use their picks and hammers with more rythm." })
keywordHandler:addKeyword({ "elathriel" }, StdModule.say, { npcHandler = npcHandler, text = "He is a {kuridai} and the local Az'irel. Something like the head of the {human} townsguards." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "We are the most graceful of all races. We feel the {music} of the universe in our hearts and souls." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "hellsgate" }, StdModule.say, { npcHandler = npcHandler, text = "For the worst of crimes the criminals are cast into {hellgate}. Its said noone can return from there. Since it is not forbidden to enter {hellgate} you might convince {Elathriel} to grant you entrance." })
keywordHandler:addKeyword({ "instrument" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
npcHandler:setMessage(MESSAGE_GREET, "Ashari |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Asha Thrazi, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Asha Thrazi, |PLAYERNAME|!")

-- Classic dialogue ported from Elvith.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Elvith Rollingstone." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is a city that thrives for a {harmony} it can never achive." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I heared about {Thais} and id did not sound like a place I'd want to visit." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "By all what I heared this city is not only built into a swamp but its a swamp of intrigue and corruption itself." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, text = "This man trys too hard not to offend someone." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, text = "He appreciates my {music} and allthough he is loud and clumsy as all {humans} it seems not everything is lost." })
keywordHandler:addKeyword({ "harmonies" }, StdModule.say, { npcHandler = npcHandler, text = "Everything is a {song}. Life, death, history ... everything. To listen to the {song} of something is the first step to understand it." })
keywordHandler:addKeyword({ "melodies" }, StdModule.say, { npcHandler = npcHandler, text = "Everything is a {song}. Life, death, history ... everything. To listen to the {song} of something is the first step to understand it." })
keywordHandler:addKeyword({ "harmony" }, StdModule.say, { npcHandler = npcHandler, text = "Everything is a {song}. Life, death, history ... everything. To listen to the {song} of something is the first step to understand it." })
keywordHandler:addKeyword({ "sing" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, but there is a {melody} in my heart that wants to be born. I would loose it before by singing right now." })
keywordHandler:addKeyword({ "elve" }, StdModule.say, { npcHandler = npcHandler, text = "We are the most graceful of all races. We feel the {music} of the universe in our hearts and souls." })
keywordHandler:addKeyword({ "dwar" }, StdModule.say, { npcHandler = npcHandler, text = "They could at least use their picks and hammers with more rythm." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "The wanderers have no patience. You need patience and passion to create and to enjoy {music}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Only {humans} made {songs} about him and his evil deeds." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "There are too many {songs} about that weapon to retell them all. Most of them are {human} and therefore quite crude anyways." })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I don't feel like teaching {magic} today." })
keywordHandler:addKeyword({ "poetry" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, I have no issue of this book left." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })
keywordHandler:addKeyword({ "instrum" }, StdModule.say, { npcHandler = npcHandler, text = "I {sell} lyres, lutes, drums, and simple fanfares." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "drum", clientId = 14253, buy = 140 },
	{ itemName = "lute", clientId = 2950, buy = 195 },
	{ itemName = "lyre", clientId = 2949, buy = 120 },
	{ itemName = "simple fanfare", clientId = 2954, buy = 150 },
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
