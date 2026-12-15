local internalNpcName = "Eclesius"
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
	lookHead = 0,
	lookBody = 91,
	lookLegs = 12,
	lookFeet = 95,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "I'm looking for a new {assistant}!" },
	{ text = "Err, what was it again that I wanted...?" },
	{ text = "Do come in! Mind the step of the magical door, though." },
	{ text = "I'm so sorry... I promise it won't happen again. Problem is, I can't remember where I made the error..." },
	{ text = "Actually, I STILL prefer inexperienced {assistants}. They're easier to keep an eye on and don't tend to backstab you." },
	{ text = "So much to do, so much to do... uh... where should I start?" },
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

-- The Scatterbrained Sorcerer Quest, mission 1: the hat (ported from the legacy Eclesius script)
local ScatterbrainedSorcerer = Storage.Quest.U8_1.TibiaTales.ScatterbrainedSorcerer

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(ScatterbrainedSorcerer) < 1 then
			npcHandler:say({
				"Well, now that you mention it, there is in fact something you could do for me apart from your usual tasks. It's all because of that fool! ...",
				"I can't remember who it was, but someone ruined my favourite {hat} which used to complete my favourite outfit. It's totally dented! Also there are some suspicious stains on it. It is out of the question for me to wear it in that state!! ...",
				"So I guess I need a new {hat}. And while we're at it, I want it to be kind of stylish. Also manly. Not pink! And, uh, not too heavy. But since you're my {assistant}, I'll leave all that up to you. Hehe. ...",
				"Unfortunately I'm not good at sewing, so you might need to find a {tailor}. I heard they have a large warehouse for clothing in {Venore}. Maybe you can find someone there who could help you with the {hat}. Will you take on this mission?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(ScatterbrainedSorcerer) == 2 then
			npcHandler:say("Oh wow. A {hat}, you say? You've actually brought me a new {hat}?! How did you know I wanted one? That's almost sweet of you <sniff>. Can I see it?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("<claps hands> How splendid! ... What was it again? Uhm... I can't remember right now, but I feel happy anyway. Just surprise me with whatever you have planned. Hehe.", npc, creature)
			player:setStorageValue(ScatterbrainedSorcerer, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeItem(9127, 1) then -- dark hat: era server 10046 -> client 9127 (angelion items.otb)
				npcHandler:say("Ooooh... it's wonderful... it's perfect even! I love it! Here's your reward! You are my number one favourite {assistant}! Until I forgot why, that is..", npc, creature)
				player:setStorageValue(ScatterbrainedSorcerer, 3)
				player:addItem(3035, 10) -- platinum coins (era 2152 = pillar in serving xml)
				player:addExperience(2000, true)
			else
				npcHandler:say("That's not the {hat} I asked for. Bring me the new {hat} from the {tailor} in {Venore}.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

-- Basic
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Eclesius, the scatterbrained sorcerer of the {Edron} academy. At least I think that's my {name}. Uhm... yes." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a sorcerer of the academy here in {Edron}. I conduct very important experiments. Err... what was it again that I wanted to say?" })
keywordHandler:addKeyword({ "assistant" }, StdModule.say, { npcHandler = npcHandler, text = "I'm looking for a new {assistant}! An inexperienced one, they're easier to keep an eye on. Do you want to help me with a {mission}?" })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "{Edron} is a fine island for sorcerers. The academy here is... uhm... where was I?" })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "{Magic} is wonderful! I conduct experiments all day. Well, when I remember what I was experimenting on." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "They have a large warehouse for clothing in {Venore}. Maybe you can find a {tailor} there who could help you with the {hat}." })
keywordHandler:addKeyword({ "tailor" }, StdModule.say, { npcHandler = npcHandler, text = "I'm not good at sewing, so you might need to find a {tailor}. I heard they have a large warehouse for clothing in {Venore}." })
keywordHandler:addKeyword({ "hat" }, StdModule.say, { npcHandler = npcHandler, text = "My favourite {hat} is totally dented and stained! I need a new one, stylish and manly. Not pink! Ask me about a {mission} if you want to help." })

npcHandler:setMessage(MESSAGE_GREET, "Who are you? What do you want? You seem too experienced to become my {assistant}. Please leave.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Oh, have you already finished your tasks? Then, uh, have a pleasant day! Don't forget to drop by tomorrow!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
