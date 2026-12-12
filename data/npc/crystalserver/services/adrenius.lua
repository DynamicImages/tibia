local internalNpcName = "Adrenius"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 9,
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Adrenius." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm a priest of {Fafnar}." })
keywordHandler:addKeyword({ "fafnar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fafnar} is the stronger one of the two suns above our world." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yyyyess. Yes, it's the capital city of Tibia I think." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Carlin}? Don't you mean {Thais}?" })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Who needs a {king}? I don't." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Who needs {weapons}? I never had and i never will have {weapons} - what for?" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Help}? {Help}? Nothing more? Don't we all demand some {help}?" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Time}? What is {time}? A word? A thing? An object?" })
keywordHandler:addKeyword({ "sword" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Swords}? Don't you have something else to do?" })
keywordHandler:addKeyword({ "desert" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sand, sand and again sand. Sand all over. Yes, I'd say: it's truly a {desert}!" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What's that? You start annoying me." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Leave me alone. I don't want to {fight}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fafnar} is the greatest among the {gods}." })
keywordHandler:addKeyword({ "way" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Way}? Which {way}? I forgot where most {ways} go to... excuse me." })
keywordHandler:addKeyword({ "door" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Who needs {doors}? Free your mind!" })
keywordHandler:addKeyword({ "secret" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Secrets} ... What do you mean?" })
keywordHandler:addKeyword({ "treasure" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Treasures}? What is a {treasure} for you?" })
keywordHandler:addKeyword({ "book" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Read {books}, it increases your intelligence and, furthermore, it's a great source of inspiration!" })
keywordHandler:addKeyword({ "gharonk" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hmmmm... I don't know much about it." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can {offer} you religion and mysticism." })
keywordHandler:addKeyword({ "library" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heard of the {library}, but I never was very interested in it." })


-- The Netlios quiz (ported from the legacy script). The reward key is granted plainly:
-- this fork has no Item:setSpecialDescription, so the legacy "(Key: 4023)" inscription is dropped.
local fire = Condition(CONDITION_FIRE)
fire:setParameter(CONDITION_PARAM_DELAYED, 1)
fire:addDamage(450, 3000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "netlios") then
		npcHandler:say("This fool! His {book} is nothing but a hoax! At least I believe that. Or did you find an answer for my questions?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say("By the {way}, I would like a donation for my temple. Are 500 gold ok?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif MsgContains(message, "no") then
			npcHandler:say("Oh. So once again I am proved right.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("You can't even say 'yes' or 'no'. You are not worth talking to me!", npc, creature)
			npcHandler:setTopic(playerId, 0)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(creature)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:removeMoneyBank(500) then
				npcHandler:say("Thank you very much. Now, {name} me the first person in alphabetical order, his age, his fate, and how long he was on his journeys!", npc, creature)
				npcHandler:setTopic(playerId, 4)
			else
				npcHandler:say("You want to fool me? May {Fafnar} burn your soul!", npc, creature)
				npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
				player:addCondition(fire)
				npcHandler:setTopic(playerId, 0)
			end
		else
			npcHandler:say("Then I don't want to talk to you.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(creature)
		end
	elseif npcHandler:getTopic(playerId) == 4 then
		if MsgContains(message, "anaso") and MsgContains(message, "41") and MsgContains(message, "mother") and MsgContains(message, "117") then
			npcHandler:say("Hmmm, maybe. What can you tell me about the second 'adventurer'?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		else
			npcHandler:say("No, sorry, that doesn't sound correct to me. Maybe you should reconsider your words one more {time}...", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 5 then
		if MsgContains(message, "elaeus") and MsgContains(message, "39") and MsgContains(message, "dragon") and MsgContains(message, "100") then
			npcHandler:say("Yes, that might be true. What did you find out about the third man?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		else
			npcHandler:say("No, no, no! Think about it, that simply can't be true!", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 6 then
		if MsgContains(message, "gadinius") and MsgContains(message, "42") and MsgContains(message, "fire") and MsgContains(message, "83") then
			npcHandler:say("Correct again! Hmmmm... I doubt you know anything about the fourth person!", npc, creature)
			npcHandler:setTopic(playerId, 7)
		else
			npcHandler:say("Hmmmm... well, no. That is not true, it does not fit to the data provided by the {books}.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 7 then
		if MsgContains(message, "heso") and MsgContains(message, "40") and MsgContains(message, "troll") and MsgContains(message, "66") then
			npcHandler:say("Yes! Really, how did you figure that out? I bet, you don't know anything about the last adventurer!", npc, creature)
			npcHandler:setTopic(playerId, 8)
		else
			npcHandler:say("No, sorry. Incorrect...", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 8 then
		if MsgContains(message, "hestus") and MsgContains(message, "38") and MsgContains(message, "poison") and MsgContains(message, "134") then
			npcHandler:say("That's right! Why didn't I see it? It's obvious, Netlios was right, and his stories are great! Wait, I'll give you something!", npc, creature)
			local key = player:addItem(2969, 1) -- silver key (era 2088 = statue in serving xml)
			if key then
				key:setActionId(2016)
			end
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("Well, and again it was shown: I am right and Netlios is wrong!", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|! What can I do for you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Leave me, I am used to it anyways...")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Hmmm, hmmm." },
}
npcType:register(npcConfig)
