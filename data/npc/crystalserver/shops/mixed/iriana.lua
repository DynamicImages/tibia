-- STAGED REPLACEMENT for data/npc/crystalserver/shops/mixed/iriana.lua
-- (Top of the City Quest, 8.40, Yalahar Trade Quarter).
-- Two changes vs the served file, both evidenced (see NOTES.md):
--   1. Finish removes item 8773 ("Iriana's chest" in OUR items.xml),
--      NOT 9688 ("bundle of cursed straw" in OUR data; 9688 is
--      "Iriana's chest" only in orts2's differently-numbered items.xml).
--      As served, the finish could only trigger while carrying cursed
--      straw -- the quest could never complete via Jimmy's chest.
--   2. The quest-accept "yes" line is the wiki transcript verbatim;
--      the served line added roof directions the transcript does not
--      contain and dropped the transcript's second sentence.
-- Everything else (start story, finish text, done-state shop line,
-- shop inventory, greet/farewell, thief/chest/jimmy keywords) is
-- unchanged from the served file.
-- HELD (not in this file): the lose-track greet
-- ("What happened?! Did you lose track of him?...") -- its trigger is
-- the rooftop chase mechanism, which is held (see NOTES.md). Adding
-- the line to the plain storage==1 greet would fire it on every greet
-- during mission one, including fresh starts, which is wrong.
-- Storage: Storage.Quest.U8_54.TheTopOfTheCity (600271), unchanged:
-- 1 = mission one accepted, 2 = finished.

local internalNpcName = "Iriana"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 264,
	lookHead = 78,
	lookBody = 116,
	lookLegs = 95,
	lookFeet = 121,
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

-- The Top of the City Quest: a masked thief stole Iriana's daily earnings.
-- Jimmy (southeastern docks) holds Iriana's chest (item 8773) once the player
-- completes his food-crate errand; the player brings the chest back to Iriana.
local TopOfTheCity = Storage.Quest.U8_54.TheTopOfTheCity

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "quest") or MsgContains(message, "mission") then
		if player:getStorageValue(TopOfTheCity) < 1 then
			npcHandler:say({
				"I went inside my house just for a second. When I came back, I saw that masked guy jumping on the wagon over there, and from there up on the roof with my {chest} under his arm. All my earnings are in there. ...",
				"Please help me to get it back! Will you?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(TopOfTheCity) == 1 then
			if player:removeItem(8773, 1) then
				npcHandler:say("You're my hero! I don't know how to thank you. I don't own much, but take this as a small sign of my gratitude. May the gods always be on your side.", npc, creature)
				player:addItem(5921, 10)
				player:setStorageValue(TopOfTheCity, 2)
			else
				npcHandler:say("Come back and tell me about your quest when you know something about the whereabouts of this {thief}, or even better when you got my {chest} back.", npc, creature)
			end
		else
			npcHandler:say("Hello there. Wanna buy some fishing equipment? Just ask me for a {trade}.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("All right, hopefully you get this mean guy. Come back and tell me about your quest when you know something about the whereabouts of this {thief}, or even better when you got my {chest} back.", npc, creature)
			player:setStorageValue(TopOfTheCity, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

-- Basic
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Iriana. I sell equipment here in the {trade} quarter of Yalahar." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I run an equipment shop here in the {trade} quarter. Wanna buy some fishing equipment? Just ask me for a {trade}." })
keywordHandler:addKeyword({ "thief" }, StdModule.say, { npcHandler = npcHandler, text = "A masked guy has stolen my complete daily earnings and fled over the roofs! Ask me for a {quest} if you are willing to help me." })
keywordHandler:addKeyword({ "chest" }, StdModule.say, { npcHandler = npcHandler, text = "The {thief} ran off with my {chest}. All my earnings are in there! Ask me for a {quest} if you are willing to help me get it back." })
keywordHandler:addKeyword({ "jimmy" }, StdModule.say, { npcHandler = npcHandler, text = "{Jimmy}? I don't know any {Jimmy}. Just find the masked {thief} on the rooftops and bring me back my {chest}!" })

npcHandler:setMessage(MESSAGE_GREET, "Are you here to help me? That masked guy has stolen my complete daily earnings! Ask me for a {quest} if you are willing to help me.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye bye |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye bye.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "backpack", clientId = 2854, buy = 10 },
	{ itemName = "bag", clientId = 2853, buy = 5 },
	{ itemName = "fishing rod", clientId = 3483, buy = 150 },
	{ itemName = "worm", clientId = 3492, buy = 1 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
