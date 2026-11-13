local internalNpcName = "Scutty"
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
	lookHead = 76,
	lookBody = 0,
	lookLegs = 19,
	lookFeet = 114,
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

-- Quest dialogue ported from the upstream crystalserver Scutty (the only full source; classic is an empty stub).
-- The storage keys this dialogue gates on were minted 2026-11-13 (hourly
-- driver, RECEIPT 73: Mission04/Mission04MustPay/Mission04WormCount/Door_04
-- 42512-42515, ShadowsOfYalahar Mission01/ResearchScutty 42516-42517), so
-- scuttyQuestAvailable now evaluates true and the full dialogue is live.
-- The setters that were still owed then are wired 2026-11-13 (RECEIPT 76):
-- Mission04 = 1 is set by Rapanaio's mission-4 briefing (quests/rapanaio.lua),
-- Mission04 = 3 by the 6th scared worm (actions/quests/p1p2_isle_of_evil.lua).
-- Note the two counter families are parallel by pack: the crystal dialogue
-- counts Mission04WormCount, the Questlog-pack punisher counts RightWorm
-- (42507); the payment handler below resets both families.
local scuttyShadows = Storage.Quest.U8_5.ShadowsOfYalahar
local scuttyIsle = Storage.Quest.U8_5.TheIsleOfEvil
local scuttyQuestAvailable = scuttyShadows.Mission01 ~= nil and scuttyShadows.ResearchScutty ~= nil
	and scuttyIsle.Mission04 ~= nil and scuttyIsle.Mission04MustPay ~= nil
	and scuttyIsle.Mission04WormCount ~= nil and scuttyIsle.Door_04 ~= nil

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if not scuttyQuestAvailable and (MsgContains(message, "research notes") or MsgContains(message, "machine") or MsgContains(message, "mission")) then
		npcHandler:say("I am in the middle of an experiment right now. Come back another time.", npc, creature)
		return true
	end

	if MsgContains(message, "research notes") and player:getStorageValue(Storage.Quest.U8_5.ShadowsOfYalahar.Mission01) == 1 then
		if player:getStorageValue(Storage.Quest.U8_5.ShadowsOfYalahar.ResearchScutty) == 1 then
			npcHandler:say("We've already talked about this.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say({
				"Ok, ok. Considering how much knowledge Telas was willing to share and keeping in mind that he promised to send me the results of his research I'll make an exception. I will send him the information he wants .. even a bit more. ...",
				"He'd better live up to his promises, a dwarf does not forget or forgive easily.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_5.ShadowsOfYalahar.ResearchScutty, 1)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	elseif MsgContains(message, "machine") and player:getStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04) == 1 then
		npcHandler:say({
			"So Rapanaio thinks I'd just hand out one of my greatest creations for a few coins of gold? Wrong! It works like this: you help me, then I'll help you. ...",
			"At the moment I'm tied up with an ongoing experiment and I could do with some help in a more mundane task. Are you in?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 1)
		return true
	elseif MsgContains(message, "mission") and player:getStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04) == 2 then
		if player:getStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04MustPay) == 1 then
			npcHandler:say("You let one of my precious drilling worms get hurt! I'll need 500 gold to cover the damages before you can go back out there. Will you pay?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("Come back after finish your task.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	elseif MsgContains(message, "mission") and player:getStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04) == 3 then
		npcHandler:say("Finally! I could have shaved off and grown a new beard in the time it has taken you to complate that task. However, here is your machine. Now leave me alone, I have experiments to carry out.", npc, creature)
		player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04, 4)
		player:addItem(9390, 1) -- machine crate (verified by name in our items.xml)
		return true
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Fine. As for the problem: you might know that we dwarfs sometimes use tamed rotworms to help dig our tunnels. Actually the worms we use are specially bred for that purpose. ...",
				"Though they are tame and docile they are still rotworms of course with their natural instincts. Recently some carrion worms dug their way into our drilling worm kennel. ...",
				"Though they pose no actual danger they cause our tame rotworms to panic and become agitated. ...",
				"If we leave this unchecked some of our worms might go feral and escape into the depths forever. Long story short, it's up to you to get rid of the carrion worms. Sadly, they are too cowardly to stay for a good fight. ...",
				"Instead I will lend you this hammer - the legendary'worm punisher'. Now hitting them with that hammer might teach them a lesson but it won't keep them away for long. ...",
				"Therefore you'll have to heat up the hammer on one of the ovens over there and hit a carrion worm while the hammer is still hot. That will make the silly beasts think they have hit a pocket of lava and they will retreat for good. ...",
				"I think if you scare off six of those beasts the rest will follow them. But DON'T hit any of the ordinary worms! ...",
				"If you scare them even more you will have to pay me 500 gold in compensation before I'll allow you to continue. ...",
				"As soon as you have scared away six of the carrion worms talk to me about the worms and I'll give you that machine. Do we have a deal?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Good. Here is the 'Worm punisher'. Remember DO NOT hurt the drilling worms! If you do it will cost you 500 gold!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04, 2)
			player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Door_04, 1)
			player:addItem(9234, 1) -- worm punisher (verified by name in our items.xml)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeMoney(500) then
				player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04MustPay, 0)
				player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.Mission04WormCount, 0)
				-- Hourly driver 2026-11-13 (RECEIPT 76): the payment must
				-- also settle the Questlog-pack side -- PunishFee back to
				-- -1 (fee settled, punish door uid 2106 opens again),
				-- WrongWorm back to -1 (the heated punisher refuses while
				-- it is 1), RightWorm back to -1 (the spoiler: "restart
				-- the task completely"). Without these the paid player
				-- could neither re-enter the kennel nor use the punisher.
				player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.PunishFee, -1)
				player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.WrongWorm, -1)
				player:setStorageValue(Storage.Quest.U8_5.TheIsleOfEvil.RightWorm, -1)
				npcHandler:say("There we go. Now get back out there and be more careful with my drilling worms this time!", npc, creature)
			else
				npcHandler:say("You don't even have 500 gold on you...", npc, creature)
			end
		end
		return true
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("Well, come back when you ahve the money then.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		return true
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Greet/farewell from the classic Scutty.xml (upstream's "Hello there." greet dropped in favour of the XML).
npcHandler:setMessage(MESSAGE_GREET, "Greetings, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
