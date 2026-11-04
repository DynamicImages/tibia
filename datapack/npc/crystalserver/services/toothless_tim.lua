local internalNpcName = "Toothless Tim"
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
	lookHead = 76,
	lookBody = 20,
	lookLegs = 116,
	lookFeet = 95,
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

-- STAGED REPLACEMENT for data/npc/crystalserver/services/toothless_tim.lua
-- (Kissing a Pig Quest, mission "Kiss Toothless Tim", 8.10).
-- Served Tim only mumbled (greet "Plll ghn nhhh.", farewell
-- "Bdlll.") with no dialogue at all. Added here (diff = this
-- header + greetCallback + kiss chain, nothing else): the greet
-- is stateful -- drunk players hear the transcript greet
-- ("Greetings my friend. What a splendid day we have, don't you
-- agree."), sober players hear the served mumbling (the spoiler:
-- you must be drunk to understand his mumbling); the farewell
-- stays the served mumbling (no farewell callback exists in this
-- NpcHandler, and the transcript farewell is drunk-context only).
-- "kiss" while drunk -> transcript line + topic 10; "yes" (topic
-- 10) -> "I could tell you much about kissing but I rather show
-- you how to kiss properly. Are you prepared?" + topic 11; "yes"
-- (topic 11) -> gendered kiss line (male: "Mhmmmm. You don't kiss
-- bad for a guy."; female: "Mhmmmm. It's been a while since I
-- kissed a lady.") + ToothlessTim flag = 1. "kiss" while sober
-- gets no quest response (unhandled: the spoiler's whole point is
-- that sober players cannot understand him). Drunk = the
-- CONDITION_DRUNK condition (served fluids.lua: drinking booze
-- applies it; 3 containers per the spoiler).
-- Storages (see NOTES.md patch): U8_1.KissingAPig.ToothlessTim
-- (41366).

local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getCondition(CONDITION_DRUNK) then
		npcHandler:setMessage(MESSAGE_GREET, "Greetings my friend. What a splendid day we have, don't you agree.")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Plll ghn nhhh.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "kiss") then
		if player:getCondition(CONDITION_DRUNK) then
			npcHandler:say("Ah, the joyous art of kissing is a sophisticated thing indeed. In my youth I enjoyed the delights of kissing with a few fine ladies. Would you like to learn more about kissing?", npc, creature)
			npcHandler:setTopic(playerId, 10)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			npcHandler:say("I could tell you much about kissing but I rather show you how to kiss properly. Are you prepared?", npc, creature)
			npcHandler:setTopic(playerId, 11)
		elseif npcHandler:getTopic(playerId) == 11 then
			if player:getSex() == 1 then
				npcHandler:say("Mhmmmm. You don't kiss bad for a guy.", npc, creature)
			else
				npcHandler:say("Mhmmmm. It's been a while since I kissed a lady.", npc, creature)
			end
			player:setStorageValue(Storage.Quest.U8_1.KissingAPig.ToothlessTim, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Plll ghn nhhh.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bdlll.")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
