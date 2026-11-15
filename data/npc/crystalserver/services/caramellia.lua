local internalNpcName = "Caramellia"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 96,
	lookBody = 34,
	lookLegs = 34,
	lookFeet = 34,
	lookAddons = 1,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Can I finally have some peace...?" },
	{ text = "Please leave me alone in my {mourning}." },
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

keywordHandler:addKeyword({ "mourning" }, StdModule.say, { npcHandler = npcHandler, text = "All is lost. With {Winfred} dead, my love has died and I'm only an empty shell without hope or purpose." })
keywordHandler:addKeyword({ "port hope" }, StdModule.say, { npcHandler = npcHandler, text = "We put all our hope in this far away colony. Sadly, we never made it there and I will never know what our life would have been like in {Port Hope}." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "I guess he was the one that put my father up to the whole thing. He spied on Winfred and me and it was certainly him that suggested my {imprisonment} in this tower." })
keywordHandler:addKeyword({ "imprisonment" }, StdModule.say, { npcHandler = npcHandler, text = "This forsaken place seems as remote from the rest of the world as my heart is." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Please leave me alone in my {mourning}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "The bustling streets of {Thais} are all but a faint memory to me." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is a lovely and green city as far as I remember." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "My father wanted me to marry a wealthy Venorean. He understood so little about love and the ways of the heart." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "The city of the elves is an exotic wonder." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The city is like the dwarfs that built it. Stony, never-changing and hard to understand for an outsider." })

-- STAGED REPLACEMENT for data/npc/crystalserver/services/caramellia.lua
-- (Kissing a Pig Quest, mission "Saving Caramellia", tower step,
-- 8.10).
-- Served Caramellia had the Winfred/father/tower backstory only.
-- Added here (diff = this header + the "true love never dies"
-- branch + topic-10 "yes" handling, nothing else): quoting
-- Winfred's letter ("True love never dies") -> "Those were his
-- words, weren't they?" (topic 10); "yes" (topic 10) -> the four
-- love/kiss lesson messages + Caramellia flag = 1. After
-- completion, "true love never dies" / "yes" repeat the question
-- line (GT text reuse, no second grant). The served "winfred"
-- backstory and the served "mourning" keyword (which already
-- carries the GT "All is lost..." line) are untouched; the quest
-- chain does not depend on them.
-- REACHABILITY NOTE: in-game, Caramellia sits atop the Femor
-- Hills Tower (spawn (32586,31786,2)) behind jungle grass
-- (z=4 patch, x32583-32594, y31787-31796) that per the spoiler
-- requires Hoggle's lawn skill (GardenDone >= 1) to cut -- and
-- the lawn tile itself is held (see hoggle_quest.lua header).
-- The dialogue here is staged and prover-provable via storage;
-- tower traversal is held with the lawn script.
-- Storages (see NOTES.md patch): U8_1.KissingAPig.Caramellia
-- (41361).

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "winfred") then
		npcHandler:say({
			"He was my one and only true love. He was a mere commoner and so my {father} forbid me to see him ...",
			"We met anyway, we had plans to flee to {Port Hope} and to start a new life there ...",
			"A {druid}, in service of my father, had spied on us. So they brought me here and locked me into this {tower}. The {druid} cast a spell on the plants at the entrance which kept everyone from entering the tower ...",
			"I could see Winfred from the window but he could not come to me. One day he disappeared. I knew immediately that something horrible had happened to him.",
		}, npc, creature)
	elseif MsgContains(message, "father") then
		npcHandler:say({
			"He wasn't a bad man. He was only misguided by false friends who told him what society expected of him ...",
			"By trying to uphold a respectable image in society, he ruined not only my life but also his own.",
		}, npc, creature)
	elseif MsgContains(message, "tower") then
		npcHandler:say({
			"Once, this tower has been my prison but after the death of Winfred it has become my refuge from the rest of the world. ...",
			"I welcome the loneliness here because it mirrors the state of my heart.",
		}, npc, creature)
	elseif MsgContains(message, "true love never dies") then
		npcHandler:say("Those were his words, weren't they?", npc, creature)
		npcHandler:setTopic(playerId, 10)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			if player:getStorageValue(Storage.Quest.U8_1.KissingAPig.Caramellia) == 1 then
				npcHandler:say("Those were his words, weren't they?", npc, creature)
			else
				npcHandler:say({
					"Yes, it's true, he is so right. As long as I remember the love and happiness we shared, neither love nor my beloved will be truly dead ...",
					"They will always have a special place in my heart. Thank you stranger, for reminding me about it. Know that life is like a kiss of lovers ...",
					"It's about sharing emotions and feelings, it's about knowing that you are not alone but belong to something greater, something more beautiful ...",
					"Keep this in mind and your life will improve and so will your kisses.",
				}, npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.KissingAPig.Caramellia, 1)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Hello, |PLAYERNAME|. Please leave me alone in my {mourning}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
