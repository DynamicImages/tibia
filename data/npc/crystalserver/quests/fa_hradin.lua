local internalNpcName = "Fa'Hradin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 80,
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
		npcHandler:say("Whoa! A {human}! This is no place for you, |PLAYERNAME|. Go and play somewhere else.", npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Start) == 1 then
		npcHandler:say({
			"Hahahaha! ...",
			"|PLAYERNAME|, that almost sounded like the word of greeting. {Humans} - cute they are!",
		}, npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Aaaah... what have we here. A {human} - interesting. And such an ugly specimen, too... All right, {human} |PLAYERNAME|. How can I help you?", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local missionProgress = player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02)
	if MsgContains(message, "spy report") or MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission01) ~= 2 then
			npcHandler:say("Looking for work, are you? Well, it's very tempting, you know, but I'm afraid we do not really employ beginners. Perhaps our cook could need a helping hand in the kitchen.", npc, creature)
		elseif missionProgress < 1 then
			npcHandler:say({
				"I have heard some good things about you from Bo'ques. But I don't know. ...",
				"Well, all right. I do have a {job} for you. ...",
				"In order to stay informed about our enemy's doings, we have managed to plant a spy in Mal'ouquah. ...",
				"He has kept the {Efreet} and {Malor} under surveillance for quite some time. ...",
				"But unfortunately, I have lost contact with him months ago. ...",
				"I do not fear for his safety because his cover is foolproof, but I cannot contact him either. This is where you come in. ...",
				"I need you to infiltrate Mal'ouqhah, contact our man there and get his latest spyreport. The password is {PIEDPIPER}. Remember it well! ...",
				"I do not have to add that this is a dangerous mission, do I? If you are discovered expect to be attacked! So goodluck, {human}!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02, 1)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.DoorToEfreetTerritory, 1)
		elseif missionProgress == 1 then
			npcHandler:say("Did you already retrieve the spyreport?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("Did you already talk to {Gabel} about the report? I think he will have further instructions for you.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.RataMari) ~= 2 or not player:removeItem(3232, 1) then
				npcHandler:say({
					"Don't waste any more time. We need the spyreport of our man in Mal'ouquah as soon as possible! ...",
					"Also don't forget the password to contact our man: PIEDPIPER!",
				}, npc, creature)
			else
				npcHandler:say({
					"You really have made it? You have the report? How come you did not get slaughtered? I must say I'm impressed. Your race will never cease to surprise me. ...",
					"Well, let's see. ...",
					"I think I need to talk to {Gabel} about this. I am sure he will know what to do. Perhaps you should have a word with him, too.",
				}, npc, creature)
				player:setStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02, 2)
			end
		elseif MsgContains(message, "no") then
			npcHandler:say({
				"Don't waste any more time. We need the spyreport of our man in Mal'ouquah as soon as possible! ...",
				"Also don't forget the password to contact our man: PIEDPIPER!",
			}, npc, creature)
		end
	end
	return true
end

-- Lore dialogue ported from leak fahradin.npc (FULL BEHAVIOUR Wave 3, djinn family):
-- the serving file answered only the spy-report mission; wording is the leak's own.
-- The mission/work/report lines stay with the serving creatureSayCallback (proven).
-- The leak's two-keyword "fa'hradin"+"lamp" combo line cannot be expressed as a
-- single-phrase keyword and is not ported; the plain "lamp" line below is.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am known as Fa'hradin." })
keywordHandler:addKeyword({ "fa'hradin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, that is me. It seems you have heard my {name} before." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, you could say I am the wizard of the {Marid}. Of course, I know that all {djinn} are magical creatures. But let us put it this way: I am slightly better at wielding magic then your average {djinn} in the street." })
keywordHandler:addKeyword({ "djinn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our race is in a deplorable state at the moment. However, it is interesting from a scientific point of view. I am really curious to see if the {Efreet} and the {Marid} are really going to develop into two completely different species..." })
keywordHandler:addKeyword({ "efreet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I have not be been able to figure out exactly why the {Efreet} have developed a different skin colour. ...",
	"This poses an interesting scientific problem, you know. Perhaps it is a magical effect, but I have a feeling that there are other forces at work here.",
} })
keywordHandler:addKeyword({ "marid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is what we call ourselves. We like to think of ourselves as the true inheritors of the {djinn} legacy." })
keywordHandler:addKeyword({ "gabel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is our leader. He does have his mistakes, but then he always tries to do what he thinks is right, and I suppose that makes him a good leader." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Djinns} do not have {kings}. {Gabel} has long abdicated the title because of his convictions, and {Malor}... Well, I suppose he would not refuse to take the crown, but I doubt he will ever get a chance to do so." })
keywordHandler:addKeyword({ "malor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That treacherous snake has been waiting for a chance to seize power for as long as I can remember. He and {Gabel} used to be as close as brothers, you know." })
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Mal'ouquah is {Malor}'s fortress which lies to the south. I know it well even though I have never been there myself. Insider information, you know." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02) < 1
end)
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Mal'ouquah is {Malor}'s fortress which lies to the south. Of course you cannot enter it through the front door. But there's also an unguarded back door in the north-west corner of the fortress..." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02) >= 1
end)
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is what this place is called. It is not difficult to guess that that {name} was not my idea." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"You are a curious species: Weak, yet strong. Stupid, yet clever. Evil, yet good. Fascinating, really. ...",
	"For thousands of years we regarded the northern continent as barbaric and wild. ...",
	"And all of sudden there are roads and pastures and mighty cities. The problem with us {djinn} is that we always underestimate other species, especially {humans}.",
} })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"He created our race, but we find it hard to love him. Sometimes I think that whole {war} has erupted because there is something like a design flaw in us {djinns}, an inconsistency in the way we are. ...",
	"I have never been able to put my finger on it, but it keeps me wondering...",
} })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Eons ago when I was still young I felt the world was a place of wonder and joy. Now all I see is a badly working system full of design flaws. ...",
	"Must have been the first world the gods have created. Who knows? Perhaps they have learnt from their mistakes, and they are creating a better world somewhere else?",
} })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I have met him myself. He was a sharp thinker and a charismatic conversationalist. ...",
	"I suppose he never managed to convince me quite as thoroughly as he managed to convince {Gabel}, but I came to admire his amazing personal integrity. ...",
	"In the end I chose to follow his creed because I felt that we {djinn} lacked something, and I thought that perhaps {Daraman} had an answer.",
} })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"{Darashia} is comparatively young. The local ruler managed to establish his own little caliphate thanks to the riches he accumulated. ...",
	"As long as he continues to control the eastern trade routes {Darashia} will continue to flourish.",
} })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"An interesting species. Oh, they are as thick as two short planks, of course, but there is definitely something magic about them. ...",
	"I have not carried out many studies, however, because dissecting {scarabs} is a real hassle.",
} })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much of a traveller, but I would like to see the northern cities everbody is talking about. Perhaps one day I will do that. Oh, I will use some kind of magical disguise, of course." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is one of the oldest {human} settlements in the whole of {Tibia}. I understand it is currently ruled by the {pharaoh} - some sort of undead priest-{king}. I am sure that must be a charming fellow." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Apparently the whole issue of dying in order to extend the natural life span was his idea. Those {humans}. You never know what they come up with next!" })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The {pharaoh}'s {palace} in {Ankrahmun} is an impressive building. At least that is how I remember it to be. ...",
	"I suppose it is a little less cheerful these days, with all that undead riff-raff roaming its halls.",
} })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A fundamental part of the {pharaoh}'s cult. I have not studied it in any detail, though." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another cornerstone of the undead {pharaoh}'s theological theories. I do not know much more about it, I'm afraid." })
keywordHandler:addKeyword({ "uthun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another cornerstone of the undead {pharaoh}'s theological theories. I do not know much more about it, I'm afraid." })
keywordHandler:addKeyword({ "akh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another cornerstone of the undead {pharaoh}'s theological theories. I do not know much more about it, I'm afraid." })
keywordHandler:addKeyword({ "kha'zeel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "None of the mountains here has developed naturally. The whole range has been raised by using powerful magic, and a lot of this magic lingers to this very day. A great place to be a wizard, but a dangerous place to travel." })
keywordHandler:addKeyword({ "kha'labal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The Kha'labal used to be a paradise. I remember it well. The fact that it is a barren desert today might give you an idea of the things that happened during the {war}." })
keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"For a long time it seemed that the {war} was over for good. But now that {Malor} is free again he will surely kindle the flame of {war} again. ...",
	"Damn that foolish orc. If I manage to get hold of him he will be turned into something much worse than a slime.",
} })
keywordHandler:addKeyword({ "melchior" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah. I remember him. A trader, was he not? I haven't seen him for a long time." })
keywordHandler:addKeyword({ "alesar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That {name} brings up bad memories. I never really liked him, but you just had to admire his skills at the forge. His desertion was a great loss for our cause." })
keywordHandler:addKeyword({ "baa'leal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Oh, you just have to love that {djinn}. We have met on the battlefield on half a dozen occasions, and he lost each single one of these battles. ...",
	"To be sure, he is a great warrior, but he is also lousy general and a complete dunce. As long as he is {Malor}'s commander-in-chief I think we're safe.",
} })
keywordHandler:addKeyword({ "lamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah yes. We {djinn} sleep in {lamps}. We have a natural ability to dematerialise, you see." })
keywordHandler:addKeyword({ "rata'mari" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah yes. Have you seen him? One of my best works so far. Nobody will ever suspect he is in fact a transformed {djinn}. The only problem is I'm much better with transforming people into other forms than with transforming them back. Poor fellow." })

-- Greeting
keywordHandler:addCustomGreetKeyword({ "djanni'hah" }, greetCallback, { npcHandler = npcHandler })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "fa'hradin lamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hate to flatter myself, but that {lamp} was a masterpiece. {Malor} would have been imprisoned in it for the rest of his miserable life if it had not been for that nincompoop who calls himself an orc {king}. That foolish troglodyte!" })
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, {human}. I will always remember you. Unless I forget you, of course.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, {human}. I will always remember you. Unless I forget you, of course.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
