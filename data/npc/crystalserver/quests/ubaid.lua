local internalNpcName = "Ubaid"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 51,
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

local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not MsgContains(message, "djanni'hah") then
		npcHandler:say("Shove off, little one! {Humans} are not welcome here, |PLAYERNAME|!", npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Start) == 1 then
		npcHandler:say({
			"Hahahaha! ...",
			"|PLAYERNAME|, that almost sounded like the word of greeting. {Humans} - cute they are!",
		}, npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.Greeting) == -1 then
		npcHandler:say({
			"Hahahaha! ...",
			"|PLAYERNAME|, that almost sounded like the word of greeting. {Humans} - cute they are!",
		}, npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.EfreetDoor) ~= 1 then
		npcHandler:say("What? You know the word, |PLAYERNAME|? All right then - I won't kill you. At least, not now.  What brings you {here}?", npc, creature)
	else
		npcHandler:say("Still alive, |PLAYERNAME|? What brings you {here}?", npc, creature)
	end

	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- To Appease the Mighty Quest
	if MsgContains(message, "mission") and player:getStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest) == 2 then
		npcHandler:say({
			"You have the smell of the {Marid} on you. Tell me who sent you?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 9)
	elseif MsgContains(message, "kazzan") and npcHandler:getTopic(playerId) == 9 then
		npcHandler:say({
			"And he is sending a worm like you to us!?! The mighty {Efreet}!! Tell him that we won't be part in his 'great' plans and now LEAVE!! ...",
			"...or do you want to {join} us and fight those stinking {Marid} who claim themselves to be noble and righteous?!? Just let me know.",
		}, npc, creature)
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest, player:getStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest) + 1)
	end

	if MsgContains(message, "passage") then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.EfreetDoor) ~= 1 then
			npcHandler:say({
				"Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ...",
				"All {Marid} and little worms like yourself should leave now or something bad may happen. Am I right?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("You already pledged loyalty to {king} {Malor}!", npc, creature)
		end
	elseif MsgContains(message, "here") then
		npcHandler:say({
			"Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ...",
			"All {Marid} and little worms like yourself should leave now or something bad may happen. Am I right?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say("Of course. Then don't waste my time and shove off.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.MaridDoor) == 1 then
				npcHandler:say("Who do you think you are? A {Marid}? Shove off you worm!", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say({
					"Of cour... Huh!? No!? I can't believe it! ...",
					"You... you got some nerves... Hmm. ...",
					"Maybe we have some use for someone like you. Would you be interested in working for us. Helping to fight the {Marid}?",
				}, npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			npcHandler:say("So you pledge loyalty to {king} {Malor} and you are willing to never ever set foot on {Marid}'s territory, unless you want to kill them? Yes?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif MsgContains(message, "no") then
			npcHandler:say("Of course. Then don't waste my time and shove off.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			npcHandler:say({
				"Well then - welcome to Mal'ouquah. ...",
				"Go now to general Baa'leal and don't forget to greet him correctly! ...",
				"And don't touch anything!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.EfreetDoor, 1)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.Greeting, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Of course. Then don't waste my time and shove off.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addCustomGreetKeyword({ "djanni'hah" }, greetCallback, { npcHandler = npcHandler })
-- Ported 2026-10-23 (TibiaLegacy cross-check): standalone legacy lore dialogue only.
-- No faction/blessing state, storage or sale logic is touched by these lines.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is {Ubaid}. Why do you want to know that, {human}? Hmm... suspicious." })
keywordHandler:addKeyword({ "ubaid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is my {name}. I don't like it when a {human} pronounces it." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, what do you think? I keep watch around here to make sure people like you don't {enter}." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are an inferior race of feeble, scheming jerks. No offence." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Zathroth} is our father! Of course, the son always has a right to hate his father, right?" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This world is ours by right, and we will take it!" })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "How dare you utter that {name} in my presence, {human}. Don't strain my patience, worm! You may know the secret word, but... who knows... it is always possible that your head is torn off in some terrible accident." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A {human} settlement to the west? I have not been there yet, but when I do I'm sure I will be remembered." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They make good pets if you know how to keep them. Did you know they just adore {human} flesh?" })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the {name} of some petty {human} settlement?" })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They say {Ankrahmun} is now ruled by a crazy {pharaoh} who wants to tell his whole people into drooling undead. That's {humans}. Sickos and weirdos the lot of them." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One day we will sack that place and burn it to the ground." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One day we will sack that place and burn it to the ground." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think I've heard that term before. Has to do with that weirdo {pharaoh}, right?" })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you drunk?" })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you drunk?" })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you drunk?" })
keywordHandler:addKeyword({ "kha'zeel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This mountain range is our home. Too bad we have to share it with the {Marid}. That will change, though. And pretty soon, believe me." })
keywordHandler:addKeyword({ "kha'labal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I like the desert. Just ruins and sand. And no {human} scum to be seen. The Kha'labal is a foretaste of what the {djinn} will do to the whole of {Tibia}!" })
keywordHandler:addKeyword({ "alesar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not used to the sight of blueskins here in Mal'ouquah, and it does not make me too happy to see one. I am keeping an eye on this guy, and if I should ever find that he is playing games with us I will personally break his neck!" })
keywordHandler:addKeyword({ "fa'hradin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The old wizard is dangerous, but he will get what he deserves sooner or later." })
keywordHandler:addKeyword({ "lamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not taking a nap! I am on duty!" })



-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know that damn city well. A long time ago we laid siege to it. ..." })
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {Marids}' hideout, isn't it? I have never been there, but I am sure one day I will. That will be the day Ashta'daramai falls into our hands!" })
keywordHandler:addKeyword({ "baa'leal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "General Baa'leal is our commander-in-chief of all his minions. He is as tough as an ancient {scarab}'s buttocks and as sly a sand weasel." })
keywordHandler:addKeyword({ "djinn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are a race of rulers and dominators! Or at least we, the {Efreet}, are!" })
keywordHandler:addKeyword({ "door" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "efreet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {Efreet} are the true {djinn}! Those namby-pamby milksops who call themselves the {Marid} and still {follow} {Gabel}, no longer deserve the honour to call themselves {djinn}." })
keywordHandler:addKeyword({ "enter" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "follow" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "gabel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I used to serve under {Gabel}, but he is no longer my {king}. If that wacky wimp should ever come here to Mal'ouquah I will personally... you know... turn him away. Yes!" })
keywordHandler:addKeyword({ "gate" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {Malor} is not officially {king} of all {djinn} yet, but now our beloved leader is back that is a mere formality." })
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This place is our home, and as long as I'm here no meddler will trespass!" })
keywordHandler:addKeyword({ "malor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, {Malor} is not officially {king} of all {djinn} yet, but now our beloved leader is back that is a mere formality." })
keywordHandler:addKeyword({ "marid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Marid}? When? Where? How many? RED ALERT! ..." })
keywordHandler:addKeyword({ "pass" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the mighty {Efreet}, the true {djinn} of {Tibia}, may {enter} Mal'ouquah! ..." })
keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't know why I am stuck here! I should be at the front, killing {Marid} and {humans}. Well, perhaps I will kill you..." })
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell {human}!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell {human}!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
