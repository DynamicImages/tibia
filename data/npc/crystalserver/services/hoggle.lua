local internalNpcName = "Hoggle"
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
	lookHead = 21,
	lookBody = 46,
	lookLegs = 88,
	lookFeet = 94,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Oh, this misery..." },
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

npcHandler:setMessage(MESSAGE_GREET, "Welcome to my humble home!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am just a poor {fisherman}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Hoggle. I live in this house." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, this is not the {time} to go fishing." })
keywordHandler:addKeyword({ "mountain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, there is a {mountain} to the north, but it's of no interest. There isn't any {fish} on it." })
keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you are hungry you can go downstairs, perhaps you will find some {fish}. You can also take some shoes if you want." })
keywordHandler:addKeyword({ "map" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you go north-west you will find Lubo and his adventurer shop. I think he sells {maps}." })
keywordHandler:addKeyword({ "fisherman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a very hard {job}, cause without a {boat} I have to swim and {fish} at the same {time}!" })
keywordHandler:addKeyword({ "boat" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {boat} sunk. I thought it would be more aerodynamic with holes in it." })
keywordHandler:addKeyword({ "fish" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think they can talk, but they are wise enough to be silent. Once I saw a {mermaid}." })
keywordHandler:addKeyword({ "mermaid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I saw one! She had the body of a {fish}, and also the head of a {fish}. Amazing!" })
keywordHandler:addKeyword({ "stupid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My mom always said, {stupid} is who {stupid} does." })
keywordHandler:addKeyword({ "secret" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Can you keep a {secret}? I think {fish} can't breath on land!" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know this city. Sometimes I sell {fish} to {Frodo}." })
keywordHandler:addKeyword({ "frodo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He buys my {fish}." })
keywordHandler:addKeyword({ "finger" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, {fish} don't have {fingers}." })
keywordHandler:addKeyword({ "pet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Once there was a magician who named all his creatures like their species read backward." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are stories about a city behind the {mountain}, but why should I go there? There is enough {fish} here." })

-- STAGED REPLACEMENT for data/npc/crystalserver/services/hoggle.lua
-- (Kissing a Pig Quest, mission "Saving Caramellia", garden step,
-- 8.10).
-- Served Hoggle had fisherman smalltalk only, no garden content.
-- Added here (diff = this header + the garden callback, nothing
-- else): "garden" -> by state: GardenDone == 2 (already paid) ->
-- the return line again WITHOUT gold (GT text reuse, no second
-- payment); GardenDone == 1 (lawn cut, unpaid) -> return line +
-- 5 gold + GardenDone = 2; GardenAccepted == 1 (accepted, lawn
-- not yet cut) -> the accept lines again as a reminder (GT text
-- reuse); otherwise -> the ask lines ("My garden is full of
-- wild-growing plants ... I'll give you 5 shiny pieces of gold
-- for this job. Is this a deal?") + topic 10; "yes" (topic 10) ->
-- accept lines ("Excellent. You will have to rattle at the garden
-- gate a bit to get it open ... Tell me about the garden when you
-- are finished.") + GardenAccepted = 1.
-- HELD: the lawn-cutting itself. The spoiler's lawn tile ("one
-- square north, seven squares west of the sealed door") resolves
-- in OUR map to (32535,32142,7) -- a framework wall, not grass:
-- our Hoggle yard (gate (32542,32143,7), grass patch
-- x32543-32550, y32137-32147, z7) does not match the spoiler's
-- yard geometry, so no lawn tile can be pinned without invention.
-- Until the coordinator fixes/pins the lawn tile, GardenDone can
-- never become 1 in-game, so the garden payment and the Femor
-- Hills tower grass gate (which requires GardenDone >= 1) are
-- unreachable in-game -- the dialogue here is still staged and
-- prover-provable via storage, and the lawn script is held (see
-- NOTES.md). The garden is a prerequisite mechanic, NOT itself a
-- pig-count mission: the pig counts the Caramellia flag.
-- Storages (see NOTES.md patch): U8_1.KissingAPig.GardenAccepted
-- (41368), GardenDone (41369: 0 = no, 1 = cut done unpaid,
-- 2 = paid).

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local K = Storage.Quest.U8_1.KissingAPig
	if MsgContains(message, "garden") then
		if player:getStorageValue(K.GardenDone) == 2 then
			npcHandler:say("I hope you were diligent and accurate. Here is your gold. Don't spend it on alcohol or tobacco!", npc, creature)
		elseif player:getStorageValue(K.GardenDone) == 1 then
			npcHandler:say("I hope you were diligent and accurate. Here is your gold. Don't spend it on alcohol or tobacco!", npc, creature)
			player:addItem(3031, 5)
			player:setStorageValue(K.GardenDone, 2)
		elseif player:getStorageValue(K.GardenAccepted) == 1 then
			npcHandler:say({
				"Excellent. You will have to rattle at the garden gate a bit to get it open, it's quite old, you know. Tell me about the garden when you are finished.",
			}, npc, creature)
		else
			npcHandler:say({
				"My garden is full of wild-growing plants and my back is aching like hell. Perhaps you are interested in cutting these pest plants...",
				"I'll give you 5 shiny pieces of gold for this {job}. Is this a deal?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 10)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 10 then
			npcHandler:say({
				"Excellent. You will have to rattle at the garden gate a bit to get it open, it's quite old, you know. Tell me about the garden when you are finished.",
			}, npc, creature)
			player:setStorageValue(K.GardenAccepted, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
