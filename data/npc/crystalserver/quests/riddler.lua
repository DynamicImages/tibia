local internalNpcName = "Riddler"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 48,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- This engine has no Storage.Quest.* tables; map the canary field names
	-- onto this datapack's PlayerStorageKeys (see data/lib/core/storages.lua).
	local storage = {
		TheFearedHugo = PlayerStorageKeys.paradoxTowerFearedHugo,
		FavoriteColour = PlayerStorageKeys.paradoxTowerFavoriteColour,
		Mathemagics = PlayerStorageKeys.paradoxTowerMathemagics,
		-- Registered in storages.lua. Never leak QuestValue numbers
		-- (leak QV(1)/QV(2)) here.
		MathemagicsAnswer = PlayerStorageKeys.paradoxTowerMathemagicsAnswer,
		FavoriteColourIndex = PlayerStorageKeys.paradoxTowerFavoriteColourIndex,
	}
	-- Leak colour order (riddler.npc Topic=10 -> QuestValue(2)): red=1,
	-- blue=2, black=3, white=4, orange=5, green=6, yellow=7, brown=8,
	-- violet=9, pink=10, silver=11, gold=12, grey=13.
	local paradoxColours = { "red", "blue", "black", "white", "orange", "green", "yellow", "brown", "violet", "pink", "silver", "gold", "grey" }
	-- Leak mathemagics answers (prisoner.npc Topic=9, Amount 1-4):
	-- 1->49, 2->94, 3->13, 4->1. Same table as a_prisoner.lua.
	local mathemagicsAnswers = { "49", "94", "13", "1" }
	if MsgContains(message, "test") then
		npcHandler:say("Death awaits those who fail the test of the three seals! Do you really want me to test you?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say(
			"FOOL! Now you're doomed! But well ... \z
			So be it! Let's start out with the Seal of Knowledge and the first question: \z
			What {name} did the necromant king choose for himself?",
			npc,
			creature
		)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "goshnar") and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say(
			"HOHO! You have learned your lesson well. \z
			Question number two then: Who or what is the feared Hugo?",
			npc,
			creature
		)
		npcHandler:setTopic(playerId, 3)
	elseif MsgContains(message, "demonbunny") and npcHandler:getTopic(playerId) == 3 then
		if player:getStorageValue(storage.TheFearedHugo) == 4 then
			npcHandler:say("HOHO! Right again. All right. The final question of the first seal: Who was the first warrior to follow the path of the Mooh'Tah?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		else
			npcHandler:say("Hmmm, so you think cheating will get you through that test? Then your final question of the first seal is: What is the meaning of life?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "tha'kull") and npcHandler:getTopic(playerId) == 4 then
		npcHandler:say("HOHO! Lucky you. You have passed the first seal! So ... would you like to continue with the Seal of the Mind?", npc, creature)
		npcHandler:setTopic(playerId, 6)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 6 then
		npcHandler:say("As you wish, foolish one! Here is my first question: It's lighter then a feather but no living creature can hold it for ten minutes?", npc, creature)
		npcHandler:setTopic(playerId, 7)
	elseif MsgContains(message, "breath") and npcHandler:getTopic(playerId) == 7 then
		npcHandler:say("That was an easy one. Let's try the second: If you {name} it, you break it.", npc, creature)
		npcHandler:setTopic(playerId, 8)
	elseif MsgContains(message, "silence") and npcHandler:getTopic(playerId) == 8 then
		npcHandler:say(
			"Hm. I bet you think you're smart. All right. \z
			How about this: What does everybody want to become but nobody to be?",
			npc,
			creature
		)
		npcHandler:setTopic(playerId, 9)
	elseif MsgContains(message, "old") and npcHandler:getTopic(playerId) == 9 then
		npcHandler:say("ARGH! You did it again! Well all right. Do you wish to break the Seal of Madness?", npc, creature)
		npcHandler:setTopic(playerId, 10)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 10 then
		npcHandler:say("GOOD! So I will get you at last. Answer this: What is your favourite colour?", npc, creature)
		npcHandler:setTopic(playerId, 11)
	elseif npcHandler:getTopic(playerId) == 11 then
		-- Leak (riddler.npc Topic=10): ANY of the 13 colours is accepted and
		-- recorded; the prisoner later gates on this recorded colour.
		-- The FavoriteColour mission flag is kept as before (1 = told).
		local toldColour = nil
		for index, colour in ipairs(paradoxColours) do
			if MsgContains(message, colour) then
				toldColour = index
				break
			end
		end
		if toldColour then
			if player:getStorageValue(storage.FavoriteColour) < 1 then
				player:setStorageValue(storage.FavoriteColour, 1)
			end
			player:setStorageValue(storage.FavoriteColourIndex, toldColour)
			npcHandler:say(
				"UHM UH OH ... How could you guess that? Are you mad??? All right. \z
				Penultimate question: What is the opposite?",
				npc,
				creature
			)
			npcHandler:setTopic(playerId, 12)
		else
			-- No colour word: same outcome as before (the old chain fell
			-- through to the WRONG! catch-all below).
			npcHandler:say("WRONG!", npc, creature)
			player:teleportTo({ x = 32725, y = 31589, z = 12 })
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
	elseif MsgContains(message, "none") and npcHandler:getTopic(playerId) == 12 then
		npcHandler:say(
			"NO! NO! NO! That can't be true. You're not only mad, you are a complete idiot! \z
			Ah well. Here is the last question: What is 1 plus 1?",
			npc,
			creature
		)
		npcHandler:setTopic(playerId, 13)
	elseif npcHandler:getTopic(playerId) == 13 then
		-- Leak (riddler.npc Topic=12): the answer is EXACTLY the number the
		-- prisoner taught this player ("49$"/"94$"/"13$"/"1$" anchored), and
		-- the leak's own header warns the Riddler must ask for a WHOLE word
		-- or cheating follows. The old MsgContains(message, "1") substring
		-- gate accepted "13"/"10"/"anything-with-1" and rejected "49"/"94".
		local roll = player:getStorageValue(storage.MathemagicsAnswer)
		local answer = mathemagicsAnswers[roll]
		local normalized = message:lower():match("^%s*(.-)%s*$")
		if answer and normalized == answer and player:getStorageValue(storage.Mathemagics) >= 1 then
			-- Complete mission mathemagics
			if player:getStorageValue(storage.Mathemagics) == 1 then
				player:setStorageValue(storage.Mathemagics, 2)
			end
			-- Complete mission favorite colour
			if player:getStorageValue(storage.FavoriteColour) == 1 then
				player:setStorageValue(storage.FavoriteColour, 2)
			end

			player:teleportTo({ x = 32478, y = 31905, z = 1 })
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			npcHandler:say("DAMN YOUUUUUUUUUUUUUUUUUUUUUU!", npc, creature)
		else
			npcHandler:say("WRONG!", npc, creature)
			player:teleportTo({ x = 32725, y = 31589, z = 12 })
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
	elseif npcHandler:getTopic(playerId) == 5 then
		npcHandler:say("WRONG! Next {time} get your own answers. To hell with thee, cheater Sischfried!", npc, creature)
		player:teleportTo({ x = 32725, y = 31589, z = 12 })
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	elseif npcHandler:getTopic(playerId) >= 1 then
		-- FIXLANE item 4: the old catch-all fired WRONG + Hellgate teleport
		-- for ANY unmatched message, including a fresh player's "hi"
		-- (topic 0, not in the test). The greet's delayed say was then
		-- cancelled by WRONG's delayed say, and WRONG's by the farewell
		-- from the out-of-range unGreet, so the player saw only the
		-- farewell and could never start the test. WRONG + teleport now
		-- only fire once the test has started (topic >= 1); a fresh
		-- player saying "hi" (or any non-test word) gets no reply here
		-- and keeps the greet + focus.
		npcHandler:say("WRONG!", npc, creature)
		player:teleportTo({ x = 32725, y = 31589, z = 12 })
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

keywordHandler:addKeyword({ "paradox" }, StdModule.say, { npcHandler = npcHandler, text = "This {tower}, of course, silly one. It holds my {master'}s {treasure}." })
keywordHandler:addAliasKeyword({ "tower" })

keywordHandler:addKeyword({ "master" }, StdModule.say, { npcHandler = npcHandler, text = "His {name} is none of your business" })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, text = "I am guarding the {treasures} of the {tower}. Only those who pass the {test} of the three {sigils} may pass." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am known as the riddler. That is all you need to know." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the guardian of the {paradox} {tower}." })
keywordHandler:addKeyword({ "key" }, StdModule.say, { npcHandler = npcHandler, text = "The {key} of this {tower}! You will never find it! A malicious plant spirit is guarding it!." })
-- Leak-only dialogue (riddler.npc): quiz mechanics above are the proven port and stay untouched.
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It is the age of the talon." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "I am guarding the {treasures} of the {tower}. Only those who pass the {test} of the three {sigils} may pass." })
keywordHandler:addKeyword({ "sigil" }, StdModule.say, { npcHandler = npcHandler, text = "I am guarding the {treasures} of the {tower}. Only those who pass the {test} of the three {sigils} may pass." })
keywordHandler:addAliasKeyword({ "door" })

npcHandler:setMessage(MESSAGE_GREET, "|PLAYERNAME| HEHEHEHE! Another fool visits the {tower}! Excellent!")
npcHandler:setMessage(MESSAGE_FAREWELL, "HEHEHE! I knew you don't have the stomach.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "COWARD! CHICKEN! HEHEHEHE!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
