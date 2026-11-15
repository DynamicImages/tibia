-- STAGED REPLACEMENT for data/npc/crystalserver/services/jimmy.lua
-- (Top of the City Quest, 8.40, Yalahar Trade Quarter SE docks).
-- DO NOT load both files: both register npc type "Jimmy".
-- What is new here vs the served file (see NOTES.md for provenance):
--   * Stateful greet (CALLBACK_GREET): first greet summons 3 Assassins
--     and says "Get him!!"; while any summoned assassin lives, greet
--     repeats "Get him!!"; once all three are dead, greet is "Not bad,
--     not bad....why did you {follow} me?"; after the mission is
--     accepted, greet is the served generic "Hello my friend. What's
--     up?" (which matches the wiki Mission Two transcript).
--   * "iriana" (after the fight) -> the wiki sighs / bad-conscience /
--     trade-baron / food-idea text; "yes" accepts the food-crate
--     mission (storage 2).
--   * "quest" (mission accepted): with a food crate (8772, 100 oz) in
--     inventory, exchanges it for Iriana's chest (8773, 120 oz) and
--     says the wiki "Good job my friend..." line (storage 3); without
--     the crate, repeats the GT mission-reminder line.
--   * "quest" (after the exchange): the served post-deal line
--     ("We had a deal and I kept my word..."), kept as served-lineage.
-- Generic keywords (job/name/ninja/yalahar/dwarf/beregar/quarters...)
-- are unchanged from the served file.
-- HELD (not in this file): the "follow" response (the transcript marks
-- {follow} as a keyword but no response line is recorded -- the player
-- answers with "iriana" instead); the rooftop chase, flashing door,
-- and Jimmy's spawn itself (no Jimmy spawn exists in world-spawn.xml
-- -- map work owed, see NOTES.md); the sewer pick-hole / tunnel /
-- crate-take chain (no food crate tile exists in the map -- see
-- NOTES.md). The crate->chest exchange above is still provable via a
-- granted food crate.
-- Storage: Storage.Quest.U8_4.TopOfTheCity.JimmyMission (41913; see
-- NOTES.md patch). 0 = unmet, 1 = assassins summoned (fight pending /
-- fought), 2 = food mission accepted, 3 = chest given.
-- Iriana's own storage (600271) is untouched by this file, so her
-- finish check (== 1 + chest) still works through the Jimmy chain.

local internalNpcName = "Jimmy"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 152,
	lookHead = 0,
	lookBody = 19,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 3,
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

local JimmyMission = Storage.Quest.U8_4.TopOfTheCity.JimmyMission

-- Summoned assassins, keyed by player guid: { monster ids }. Wild
-- assassins in the quarter must not count, so only these ids are
-- checked for the "fight done" transition.
local summonedAssassins = {}

local function summonedAlive(playerGuid)
	local cids = summonedAssassins[playerGuid]
	if not cids then
		return false
	end
	for _, cid in ipairs(cids) do
		local monster = Monster(cid)
		if monster and monster:getHealth() > 0 then
			return true
		end
	end
	return false
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	local state = player:getStorageValue(JimmyMission)
	if state < 1 then
		local pos = npc:getPosition()
		local cids = {}
		for _, off in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 } }) do
			local monster = Game.createMonster("Assassin", Position(pos.x + off[1], pos.y + off[2], pos.z))
			if monster then
				table.insert(cids, monster:getId())
			end
		end
		summonedAssassins[player:getGuid()] = cids
		player:setStorageValue(JimmyMission, 1)
		npcHandler:setMessage(MESSAGE_GREET, "Get him!!")
		return true
	end
	if state == 1 then
		if summonedAlive(player:getGuid()) then
			npcHandler:setMessage(MESSAGE_GREET, "Get him!!")
		else
			npcHandler:setMessage(MESSAGE_GREET, "Not bad, not bad....why did you {follow} me?")
		end
		return true
	end
	npcHandler:setMessage(MESSAGE_GREET, "Hello my friend. What's up?")
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local state = player:getStorageValue(JimmyMission)

	if MsgContains(message, "iriana") then
		if state == 1 and not summonedAlive(player:getGuid()) then
			npcHandler:say({
				"<sighs> I had no other choice. I already have a bad conscience about this. You must know I only do this as I don't see any other options for me and my people to survive. ...",
				"The Yalahari don't care about the inhabitants of the city and the trade baron... he's not really bad but he can't feed everybody here in this quarter. ...",
				"Hey! I've got an idea. If you help me gather some food, you get... err... a part of Iriana's gold back. Word?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif state == 1 then
			npcHandler:say("Get him!!", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"As you are allowed to enter the inner circle, an idea came to my mind. Do you know the tavern near the harbour? Its owner surely has some really delicious things in his cellar. ...",
				"It might be a bit difficult to get in there, but I'm sure you'll find a way. Get me a crate of food out of his stock and bring it to me. Ask me about the {quest} when you have it.",
			}, npc, creature)
			player:setStorageValue(JimmyMission, 2)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "quest") then
		if state == 2 then
			if player:removeItem(8772, 1) then
				player:addItem(8773, 1)
				player:setStorageValue(JimmyMission, 3)
				npcHandler:say("Good {job} my friend, and thank you for your help. Here, take Iriana's chest. Maybe we'll meet again |PLAYERNAME|. Good bye.", npc, creature)
			else
				npcHandler:say("Get me a crate of food out of his stock and bring it to me. Ask me about the {quest} when you have it.", npc, creature)
			end
		elseif state == 3 then
			npcHandler:say("We had a deal and I kept my word, so what do you want? You'd better leave now.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye bye.")

-- Generic lines, unchanged from the served file.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Guess what? I'm a thief!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "People call me Jimmy Swiftfinger." })
keywordHandler:addKeyword({ "ninja" }, StdModule.say, { npcHandler = npcHandler, text = "What's that? Never heard of it." })
keywordHandler:addKeyword({ "yalahar" }, StdModule.say, { npcHandler = npcHandler, text = "This city is a huge jail with its keepers in the middle. I've never seen its former brilliance so I rather see it in a negative light." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "Some {dwarfs} live in {Yalahar} but they are not very talkative. I have no clue where they came from." })
keywordHandler:addKeyword({ "beregar" }, StdModule.say, { npcHandler = npcHandler, text = "Never heard of that." })
keywordHandler:addKeyword({ "mistrock" }, StdModule.say, { npcHandler = npcHandler, text = "This island is weird. It's definitely no ordinary mist that covers the island most of the days. To me it looks more like....steam from a chimney." })
keywordHandler:addKeyword({ "fenrock" }, StdModule.say, { npcHandler = npcHandler, text = "I've never been there because there is no reason to go. It is cold and the island is small and meagre." })
keywordHandler:addKeyword({ "assassin" }, StdModule.say, { npcHandler = npcHandler, text = "I don't kill people." })
keywordHandler:addKeyword({ "alchemist quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I was a little boy when the quarter blew up. It was a huge explosion and the stench was evil. No one made it out there alive. Every living being mutated into some monster." })
keywordHandler:addKeyword({ "factory quarter" }, StdModule.say, { npcHandler = npcHandler, text = "What are they producing there anyway? Tell me if you find out." })
keywordHandler:addKeyword({ "magic quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I sneaked in once. You have to know that it is not allowed for 'normal' citizens like me to enter. They carry out dark experiments there, that's for sure." })
keywordHandler:addKeyword({ "cemetery quarter" }, StdModule.say, { npcHandler = npcHandler, text = "No one knows what really happened there. The whole quarter is overrun with undead and demonic creatures. It's the work of the mages if you ask me." })
keywordHandler:addKeyword({ "sunken quarter" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"A smart person like you has surely seen that most of the city has grown larger than the island it was built on. The Yalahari built metal construction to enlarge the city. ...",
		"Well, in the case of the {sunken quarter}, it didn't work out. The whole quarter broke away and sunk into the sea.",
	},
})
keywordHandler:addKeyword({ "foreigner quarter" }, StdModule.say, { npcHandler = npcHandler, text = "The {foreigner quarter} is almost as shabby as the trade quarter. Be careful there or you might get in trouble." })
keywordHandler:addKeyword({ "arena quarter" }, StdModule.say, { npcHandler = npcHandler, text = "I like the zoo quarter. I often go there and watch the animals. One advice, though: Stay away from the arena! The gladiators there are always up for a fight and there are rumours about some very strong undead gladiators deep down under the arena." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
