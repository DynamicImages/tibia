-- STAGED REPLACEMENT for data/npc/crystalserver/quests/muhad.lua
-- (Nomads Land Quest, 8.10, Ankrahmun / Kha'labal, premium).
-- What is new here vs the served file (see NOTES.md for provenance):
--   * "mission" before the mission is accepted -> the transcript line
--     "So who sent you to me?" (served had no "mission" keyword; the
--     transcript's first meeting opens with it).
--   * Topic-1 "yes" second message restores the transcript sentence
--     "Maybe you could help us in this case. Are you willing to do
--     that?" (served dropped it).
--   * Stateful greet: "Welcome back my friend." once the mission is
--     accepted or rewarded (transcript's second-meeting greet); the
--     served first-meeting greet is kept otherwise.
--   * Return branches ("mission" or "casket" once accepted): with the
--     casket flag -> "I can't believe you made it!! I don't know how
--     to thank you. Take this as a reward and know that I am deeply
--     indebted to you. Come back to me anytime you like my friend.";
--     without it -> the "We followed you and saw what happened. My
--     people took the casket so we have it back." variant. Both grant
--     50 platinum coins + jewel case 7527 ("It contains a secret
--     treasure from the nomads. You don't dare open it."), one time.
--     The casket itself has NO item id in 8.6 data (searched OUR
--     items.xml, orts2, canary), so the with/without distinction is
--     carried by the CasketObtained storage the future dresser script
--     sets -- not by an item check (see NOTES.md).
--   * Post-completion "mission"/"casket" -> the GT tail excerpt "Come
--     back to me anytime you like my friend." with no second grant.
-- Unchanged from served: the arito chain (incl. AritosTask 1 -> 2 and
-- AritosTaskDoor), all generic keywords, farewell, outfit.
-- HELD (not in this file): the pillar entry + hideout stealth dungeon
-- (levers, lights, tiger, crates/amphora, dresser, teleporter, 5-min
-- lockout) -- hideout tiles unlocated in our map (see NOTES.md).
-- Storages (see NOTES.md patch): Storage.Quest.U8_1.NomadsLand.Reward
-- (41359), Storage.Quest.U8_1.NomadsLand.CasketObtained (41360).
-- AritosTask (41475) / AritosTaskDoor (41479) are pre-existing.

local internalNpcName = "Muhad"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 146,
	lookHead = 116,
	lookBody = 116,
	lookLegs = 78,
	lookFeet = 114,
	lookAddons = 2,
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

keywordHandler:addKeyword({ "here" }, StdModule.say, { npcHandler = npcHandler, text = "I am the leader of the true sons of {Daraman}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the leader of the true sons of {Daraman}." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "This is our home - the land of the desert." })
keywordHandler:addKeyword({ "{Ankrahmun}" }, StdModule.say, { npcHandler = npcHandler, text = "We will fight that {city} until we get back what belongs to us." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "We avoid these places you call cities." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "I would go crazy living in a cage like that." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "We have nothing that would be of value for you." })
keywordHandler:addKeyword({ "undead" }, StdModule.say, { npcHandler = npcHandler, text = "That is the curse for not following the rules of the desert. No son of the desert has ever come back from the dead." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "We have nothing that would be of value for you." })

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local AritosTask = player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask)
	local NomadsLand = Storage.Quest.U8_1.NomadsLand

	-- Return branches: "mission" or "casket" once the mission is accepted.
	if MsgContains(message, "mission") or MsgContains(message, "casket") then
		if AritosTask == 2 then
			if player:getStorageValue(NomadsLand.Reward) == 1 then
				npcHandler:say("Come back to me anytime you like my friend.", npc, creature)
				return true
			end
			local totalWeight = ItemType(3035):getWeight() * 50 + ItemType(7527):getWeight()
			if player:getFreeCapacity() < totalWeight then
				player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
				return true
			end
			player:addItem(3035, 50)
			player:addItem(7527, 1)
			player:setStorageValue(NomadsLand.Reward, 1)
			if player:getStorageValue(NomadsLand.CasketObtained) == 1 then
				npcHandler:say("I can't believe you made it!! I don't know how to thank you. Take this as a reward and know that I am deeply indebted to you. Come back to me anytime you like my friend.", npc, creature)
			else
				npcHandler:say("I can't believe you made it!! We followed you and saw what happened. My people took the casket so we have it back. Take this as a reward and know that I am deeply indebted to you. Come back to me anytime you like my friend.", npc, creature)
			end
			return true
		end
		if MsgContains(message, "mission") then
			npcHandler:say("So who sent you to me?", npc, creature)
			return true
		end
	end

	-- Check if the message contains "arito"
	if MsgContains(message, "arito") then
		if AritosTask == 1 then
			npcHandler:say({
				"I don't know how something like this ever could be possible. He met a girl from {Ankrahmun} and she must have twisted his head. Arito started to tell stories about the Pharaoh and about {Ankrahmun}. ...",
				"In the wink of an eye he left us and was never seen again. I think he feared revenge for leaving us - which partially is not without reason. Why are you asking me about him? Did he send you to me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		-- Check if the message contains "yes"
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:say({
				"Ahh, I know that some of my people fear that Arito tells the old secrets of our race and want to see him dead but I don't bear him a grudge. I will have to have a serious word with my people. ...",
				"Tell him that he can consider himself as acquitted. He is not the reason for our attacks towards {Ankrahmun}. Maybe you could help us in this case. Are you willing to do that?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif topic == 2 then
			npcHandler:say({
				"I appreciate your will to help the sons of the desert. Recently a bunch of thieves have stolen something very valuable from us. It is a secret the true sons kept for aeons and I am not allowed to tell you about it. ...",
				"All we know about the thieves is that they have their hideout somewhere in {Ankrahmun}. We managed to catch one of them and he told us that there is a pillar in {Ankrahmun} with a hidden mechanism. ...",
				"If you press the eye of the hawk symbol a secret passage will appear that leads to their hideout. Once inside you have to look for a small casket. ...",
				"Try to sneak in undetectedly and bring back our treasure as soon as you obtain it. May {Daraman} hold his protective hand over you on your mission. I wish you good luck. ...",
				"One last thing before you leave. Take the path behind me and you will get out of our hideout unharmed.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask, 2)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTaskDoor, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, foreigner under the sun of Darama. What brings you {here}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "May {Daraman} be with you on your travels.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May {Daraman} be with you on your travels.")

local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask) == 2
		or player:getStorageValue(Storage.Quest.U8_1.NomadsLand.Reward) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back my friend.")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Be greeted, foreigner under the sun of Darama. What brings you {here}?")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic dialogue ported from Muhad.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = 'We will fight that {city} until we get back what belongs to us.' })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
