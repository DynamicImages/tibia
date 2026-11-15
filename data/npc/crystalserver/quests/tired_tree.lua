local internalNpcName = "Tired Tree"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 25405,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "*yawn*" },
	{ text = "I just want to sleep." },
	{ text = "Sooo tired." },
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
	local tiredTreeStorage = 2033031
	local toothFairyStorage = 2033025
	-- Transcript "map" offer: same gate and same topic-1 "yes" line as the
	-- "mission" offer below, so both openers feed one dryads request.
	if MsgContains(message, "map") and player:getStorageValue(tiredTreeStorage) < 1 and player:getStorageValue(toothFairyStorage) == 2 then
		npcHandler:say("I have a part of a certain map, yes. I would consider giving it to you if you do me a small favour. Would you do that?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "mission") then
		if player:getStorageValue(tiredTreeStorage) < 1 and player:getStorageValue(toothFairyStorage) == 2 then
			npcHandler:say("My {siblings} and I, we are so tired. We'd love to sleep and dream but there are strange and wicked disturbances that trouble nature itself. Thus, it is very hard to fall asleep. Would you help us?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		if player:getStorageValue(tiredTreeStorage) == 1 then
			npcHandler:say("Have you found a story that could help us to drit off to sleep?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Thank you very much, human being! Perhaps a bedtime story would help. We'd like to hear something about the dryads.", npc, creature)
		player:setStorageValue(tiredTreeStorage, 1)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("I'm listening.", npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("What a pity! *yawn*.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 2 then
		-- Topic deliberately kept: the player can still answer "yes" to
		-- the standing "found a story" question afterwards.
		npcHandler:say("*yawn* I'm sorry to hear that.", npc, creature)
	elseif MsgContains(message, "seeds of life") and npcHandler:getTopic(playerId) == 3 then
		npcHandler:say({
			"Oh what a beautiful story. ... *yawn* Here, take this map part. We have no need for it when we are slumbering. *yawn* Some of our {siblings} have the third part. They took over a couple of stones in the north of some high mountains. ...",
			"There are ... {dwarves} I guess. ... Zzzzzz ...",
		}, npc, creature)
		player:addItem(24944, 1)
		player:setStorageValue(tiredTreeStorage, 2)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

-- Flavour dialogue from the s2ward wiki transcript (Carlin/Tired_Tree.txt),
-- as root keywords in the file's StdModule idiom. Keyword processing runs
-- before the default callback, so these never disturb the mission topic
-- machine above. Serving greet/farewell/voices and the map-part reward
-- (item 24944, storage-gated) are untouched.
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "These days my {name} is fagus sylvatica. It will change as soon as I take over another plant or animal." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Currently I'm a {tree}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's {time} to sleep." })
keywordHandler:addKeyword({ "tree" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Outside of our secret {realm} my {siblings} and I can't keep our true shape. If we want to travel other parts of the world, we must take over the bodies of animals. But we are causing them no harm and we just take control if necessary." })
keywordHandler:addKeyword({ "siblings" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"We call ourselves the {fae}. Some {name} us nature spirits or peri but we prefer the former term. Most of us are rather reclusive and live peaceful lives in our secret {realm}. We only leave it in order to protect our home. ...",
	"As we tend to be secretive about our true nature I'm afraid I can't tell you more.",
} })
keywordHandler:addKeyword({ "realm" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We call it {Feyrist} and it is a secret, hidden place. Just few mortals get permission to enter it. A long {time} ago, we learned how to hide our {realm} from the outside world. Only if you gain our {trust} I will tell you how to reach it." })
keywordHandler:addKeyword({ "feyrist" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We call it {Feyrist} and it is a secret, hidden place. Just few mortals get permission to enter it. A long {time} ago, we learned how to hide our {realm} from the outside world. Only if you gain our {trust} I will tell you how to reach it." })
keywordHandler:addKeyword({ "trust" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You should talk to {Alkestios} if you want to prove yourself trustworthy." })
keywordHandler:addKeyword({ "alkestios" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's one of our kind and took over the body of a white deer. You may find him near Ab'Dendriel." })
keywordHandler:addKeyword({ "rumours" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My sisters and brothers told me that there is a strange {evil} that threatens this world." })
keywordHandler:addKeyword({ "rumors" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My sisters and brothers told me that there is a strange {evil} that threatens this world." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My sisters and brothers told me that there is a strange {evil} that threatens this world." })
keywordHandler:addKeyword({ "evil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is some kind of dark energy that threatens nature's balance. I don't know the details. If you are interested you should talk to {Alkestios}." })
keywordHandler:addKeyword({ "aurita" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She's a beautiful mermaid, dwelling in the warm waters at {Feyrist}'s shores. She stole {Taegen}'s heart." })
keywordHandler:addKeyword({ "taegen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's one of my brethren, a faun. He preferred not to leave {Feyrist} - mainly because of {Aurita}, I assume." })
keywordHandler:addKeyword({ "benevola" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She's a druid who is living near Ab'Dendriel. {Alkestios} befriended her, so I guess she is trustworthy." })
keywordHandler:addKeyword({ "tooth fairy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She's one of our sisters and took over a white seagull. The last {time} I talked to her she seemed worried." })
keywordHandler:addKeyword({ "ikassis" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She's one of my sisters. I guess she took over the body of a snake." })
keywordHandler:addKeyword({ "maelyrra" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of the {fae} queens of {Feyrist}." })
keywordHandler:addKeyword({ "talila" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a pixies living in {Feyrist}." })
keywordHandler:addKeyword({ "valindara" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a swan maiden and lives in {Feyrist}." })
keywordHandler:addKeyword({ "fae" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Some call us nature spirits or peri but we prefer the term {fae}. Most of us are rather reclusive and live peaceful lives in our secret {realm}. We only leave it in order to protect our home. ...",
	"As we tend to be secretive about our true nature I'm afraid I can't tell you more.",
} })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of life and huge {trees}. The {elves} who are living there love plants and animals, so I guess it is a good place." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are inhabiting Ab'Dendriel and live in close touch with nature." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It has something to do with ... {dwarves}, I guess." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are living underneath the earth. I just don't understand why." })
keywordHandler:addKeyword({ "oramond" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have never heard of this place." })
keywordHandler:addKeyword({ "krailos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have never heard of this place." })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have never heard of this place." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the world we are living in. This place is rather pleasant because the nearby living mortal sometimes sits down here and raises sweet melodies on his flute. He calls himself {Humphrey}." })
keywordHandler:addKeyword({ "humphrey" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is living nearby and seems to be some kind of healer." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a place full of stone buildings and people. Very odd surrounding, if you ask me." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have never heard of this place." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "*yawn* Nature's blessings.")
npcHandler:setMessage(MESSAGE_FAREWELL, "*yawn* Nature's blessings.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
