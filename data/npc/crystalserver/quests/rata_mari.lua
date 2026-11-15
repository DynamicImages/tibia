local internalNpcName = "Rata'Mari"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 21,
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

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	if Player(creature):getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission02) == -1 then
		return false
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "spy report") then
		local reportProgress = player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.RataMari)
		if reportProgress < 1 then
			npcHandler:say({
				"You have come for the report? Great! I have been working hard on it during the last months. And nobody came to pick it up. I thought everybody had forgotten about me! ...",
				"Do you have any idea how difficult it is to hold a pen when you have claws instead of hands? ...",
				"But - you know - now I have worked so hard on this report I somehow don't want to part with it. At least not without some decent payment. ...",
				"All right - listen - I know Fa'hradin would not approve of this, but I can't help it. I need some cheese! I need it now! ...",
				"And I will not give the report to you until you get me some! Meep!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.RataMari, 1)
		elseif reportProgress == 1 then
			npcHandler:say("Ok, have you brought me the cheese, I've asked for?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("I already gave you the report. I'm not going to write another one!", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if not player:removeItem(3607, 1) then
				npcHandler:say("No cheese - no report.", npc, creature)
				return true
			end
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.RataMari, 2)
			player:addItem(3232, 1)
			npcHandler:say("Meep! Meep! Great! Here is the spyreport for you!", npc, creature)
		else
			npcHandler:say("No cheese - no report.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have many {names} and faces. But I suppose you can call me Rata'mari." })
keywordHandler:addKeyword({ "rata'mari" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Shh! The walls have ears, you know!?" })
keywordHandler:addKeyword({ "password" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "'Pied Piper'. Hilarious. Fa'Hradin has a very strange sense of humour." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm a spy. Now guess what I've come here for!" })
keywordHandler:addKeyword({ "trade" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Trade}? Look at me! Do I look as if I had any pockets to stash stuff in?" })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Daraman}? Well, he was a great prophet, but... look, this is not a good point of time to discuss philosophy, ok?" })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "So Fa'hradin turned you into a {human}? That's really hard, buddy. {Rats}, {humans}... what comes next?" })
keywordHandler:addKeyword({ "fa'hradin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That damn dabbler! 'I am going to disguise you', he said. 'Nobody will ever recognise you', he said! Now look at me! That botching fool! And I can't even bite his ankles!" })
keywordHandler:addKeyword({ "djinn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I used to be one, too. That was before Fa'hradin had the bright idea to turn me into a flea-ridden rodent." })
keywordHandler:addKeyword({ "efreet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "After many months of careful study I have come to the conclusion the {efreet} are much more different from us {Marid} then I thought! Their skin is green, for a start!" })
keywordHandler:addKeyword({ "marid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I haven't seen my brothers for a long time." })
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hate this place. It is cold and damp! And the local {rats} are real snobs!" })
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I miss the place. I really feel homesick, you know? ..." })
keywordHandler:addKeyword({ "gabel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Gabel} is our undisputed leader, even though he is too modest to brag with it. Even though Fa'hradin coordinates all military operations it is always {Gabel} who has the final say." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No more {kings} for us! We are a democratic people now! Well, sort of." })
keywordHandler:addKeyword({ "malor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have found out all kinds of things about him! He is left-handed, his favourite dish is hyena chop roasted in sandwasp honey marinade, and he has this weird habit of scratching his right ear whenever he is angry - which happens quite" })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Zathroth} was the creator of our race. Which doesn't mean we like him. But too be honest, I don't think this is the time and place to discuss religious matters." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A nice world. I think I prefer it to all others. Not that I have seen any others, of course." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have heard nice things about that city. I wish I had an assignment there rather than in this god-forsaken place." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A {scarab}? What? Where? Hey, don't give me shock like that! Did you know they eat {rats}?!" })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have heard lots about the {human} cities to the north. Perhaps I will be sent there one day. That would be a lovely change." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That is the one place where I would hate to work even more. My sources there have told me the city is now controlled by some loony who thinks he is a god or something." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They say the new {pharaoh} is completely out of his mind. Rumour has it that he became an undead on his own free will! I think that says it all." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {palace} in {Ankrahmun} used to be renowned for its splendour and its hospitable atmosphere. Now I suppose {rats} are the only living creatures that are still tolerated in this place. Hang on... I hope this does not give {Gabel} ideas." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not much into religion, but from what I know this is an important part of that foolish {pharaoh}'s creed." })
keywordHandler:addKeyword({ "rah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes... rings a bell. Has to do with {Ankrahmun}'s {pharaoh}, hasn't it?" })
keywordHandler:addKeyword({ "kha'zeel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Gosh, these mountains! Can you imagine what they look like to somebody who is moving three inches above the floor? They are so... massive! " })
keywordHandler:addKeyword({ "kha'labal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The Kha'labal is a huge desert to the east. It is a cruel, inhospitable land. Not even a {rat} could survive there very long." })
keywordHandler:addKeyword({ "lamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh to sleep in warm, comfy {lamp}! It's been such a long time!" })
keywordHandler:addKeyword({ "melchior" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hm. No - doesn't ring a bell." })
keywordHandler:addKeyword({ "alesar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "His defection was a serious blow to our cause. Both {Gabel} and Fa'hradin are more concerned about it than they dare admit. ..." })
keywordHandler:addKeyword({ "baa'leal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Baa'leal is {Malor}'s lieutenant. He is fiercely loyal to his boss, and that is one of the main reasons why no {Efreet} has ever dared challenge {Malor}'s authority. If it hadn't been for him a new leader would have come up in {Malor}'s absen" })
keywordHandler:addKeyword({ "rat" }, StdModule.say, { npcHandler = npcHandler, text = "Your power of observation is stunning. Yes, I'm a {rat}." })

-- Greeting message
keywordHandler:addGreetKeyword({ "piedpiper" }, { npcHandler = npcHandler, text = "Meep? I mean - hello! Sorry, |PLAYERNAME|... Being a {rat} has kind of grown on me." })

npcHandler:setMessage(MESSAGE_GREET, "Meep? I mean - hello! Sorry, |PLAYERNAME|... Being a {rat} has kind of grown on me.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Meep!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Meep!")

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
