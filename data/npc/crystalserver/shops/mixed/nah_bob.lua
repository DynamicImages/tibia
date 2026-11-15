local internalNpcName = "Nah'Bob"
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

	--Checks if the player has completed the quest
	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03) ~= 3 then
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
	end

	npcHandler:say("<Sighs> Another {customer}! I've only just sat down! What is it, |PLAYERNAME|?", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookie") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 31 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Djinn) ~= 1 then
			npcHandler:say("You brought cookies! How nice of you! Can I have one?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeItem(130, 1) then
				npcHandler:say("You have no cookie that I'd like.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Djinn, 1)
			if player:getCookiesDelivered() == 10 then
				player:addAchievement("Allow Cookies?")
			end

			npc:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			npcHandler:say("You see, {good} deeds like this will ... YOU ... YOU SPAWN OF EVIL! I WILL MAKE SURE THE MASTER LEARNS ABOUT THIS!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(creature)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("I see.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

local function onTradeRequest(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03) ~= 3 then
		npcHandler:say("I'm sorry, {human}. But you need {Gabel}'s {permission} to {trade} with me.", npc, creature)
		return false
	end

	return true
end

-- Lore dialogue ported from leak nahbob.npc (FULL BEHAVIOUR Wave 3, djinn family):
-- the serving file answered only the cookie quest; wording is the leak's own.
-- The leak's per-item trade topic trees are NOT ported: 8.6 trades through the
-- shop window (coverage checked against npcConfig.shop below, full match).
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, my {name} is Nah'{bob}, but I don't like it. Just call me {Bob}." })
keywordHandler:addKeyword({ "bob" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yep, that's me." })
keywordHandler:addKeyword({ "nah'bob" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't like that {name}. Call me {Bob}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I'm a trader, mate. You know... selling stuff, buying stuff... that kind of thing. Quite a hassle, actually. ...",
	"If you have the {permission} to {trade} with us, check out my latest {offers}.",
} }, function(player)
	return player:getSex() == PLAYERSEX_MALE
end)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I'm a trader, lady. You know... selling stuff, buying stuff... that kind of thing. Quite a hassle, actually. ...",
	"If you have the {permission} to {trade} with us, check out my latest {offers}.",
} }, function(player)
	return player:getSex() == PLAYERSEX_FEMALE
end)
keywordHandler:addKeyword({ "permission" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not allowed to {trade} with you unless {Gabel} gave you the {permission} to {trade} with us." })
keywordHandler:addKeyword({ "gabel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's the boss around here. You know - the big {djinn}. He's all right." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{King}? We do not have {kings}. Not anymore." })
keywordHandler:addKeyword({ "djinn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, I am a {djinn}. How long did it take you to notice?" })
keywordHandler:addKeyword({ "efreet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {Efreet} are a bunch of freaked out loonies, believe me. Nothing but 'war!' and 'domination!' and 'world rule!' all day long. Those people shoud chill out a bit." })
keywordHandler:addKeyword({ "marid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I guess I am one. I don't know why because I'm not really into all that {Daraman} stuff about ascetism, you know. ...",
	"But then, I don't like the {Efreets}' gibberish about war and world domination, either. ...",
	"In the end I chose the side which seemed more tolerant towards attitudes that are a bit... different. And that was clearly the {Marid}. ...",
	"Besides, Bo'ques chose to side with {Gabel}. And I would have hated never to eat his cooking again. Did you ever try his Chat d'Aramignon?",
} })
keywordHandler:addKeyword({ "malor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Now THAT djnn really means stress. Too bad that doofus of an orc {king} freed him from his prison in the lamp. {Gabel} should have gotten rid of {Malor} for {good} when had the chance to do so." })
keywordHandler:addKeyword({ "mal'ouquah" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Mal'ouquah the {Efreet}'s fortress. I have never seen it, and I don't feel any particular desire to do so." })
keywordHandler:addKeyword({ "ashta'daramai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ashta'daramai is the {name} of this place - '{Daraman}'s gift'. It's actually a bit misleading, because it was not {Daraman} who built it. The {name} refer's to {Daraman}'s teachings, you know." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I have nothing against {humans}. ...",
	"Sure, there are always those who want to steal from you. ...",
	"Or blackmail you. ...",
	"Or torture you. ...",
	"Or just kill you for no reason. ...",
	"But all in all I think {humans} are amusing little people.",
} })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They say {Zathroth} created us because he wanted us to be mindless, greedy killing machines. Well, I'm not so sure about some of the {Efreet}, but as for me I think he's done a lousy {job}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's a mad, mad world." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah yes. {Daraman}. The old prophet. Well - he was all right, I guess. But I am not sure I agree with him on all matters. I mean - that thing about asceticism... I think he was a bit extreme there." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They say {Darashia} is full of relaxed people. To me that sounds like a {good} place to be." })
keywordHandler:addKeyword({ "scarab" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yuk! I wouldn't eat that!" })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are talking about some {human} place, aren't you?" })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know {Ankrahmun} - I've been there before. Lots of pyramids and stuff. Wicked." })
keywordHandler:addKeyword({ "pharaoh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {pharaoh}? I have heard about that guy. That man is as mad as a march hare." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {palace} in {Ankrahmun} used to be a place of orgies and of all kinds of debauchery. Aah - those were the days...!" })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yeah right. I don't know what it is about you {humans}. I have rarely met a {human} who did not have his head filled with some crazy religious idea." })
keywordHandler:addKeyword({ "kha'zeel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I like the Kha'zeel mountains. It is true they are boring as hell, but personally I don't mind boredom. I hate excitement. Whenever somebody said 'Oh-that's-gonna-be-so-exciting' some really, really bad thing happened." })
keywordHandler:addKeyword({ "kha'labal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Did you know that desert used to be fertile land? You should have seen it. It was all lush and verdant - a veritable paradise. ...",
	"There were flowers and birds everywhere, and more delicious food anybody could ever eat. ...",
	"But then that blockhead Baa'leal decided it was a {good} idea to burn it all down. Damn those stupid {Efreet}!",
} })
local melchiorKeyword = keywordHandler:addKeyword({ "melchior" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Of course I remember old {Melchior}. He used to come up here regularly. Is he dead?" })
melchiorKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Oh. Well, I suppose that is bad. For him, anyway.", reset = true })
melchiorKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "So the old skinflint is still alive? Amazing! I could have sworn the {Efreet} knocked the stuffing out of him. No {human} can fool a {djinn} for long, you know.", reset = true })
keywordHandler:addKeyword({ "alesar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"I know {Alesar}. Ran off to the {Efreet}, didn't he? Weird story. Always used to be such fanatic followers of {Daraman}, he and his {brother}. ...",
	"I guess that happens when you get all freaky about some silly idea. I'm sure that wouldn't have happened if he had taken a more relaxed approach to things. ...",
	"I remember how I always told him to chill out. But he was stubborn as a headstrong donkey. Just like his {brother}.",
} })
keywordHandler:addKeyword({ "brother" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Haroun} is {Alesar}'s {brother}. Don't talk to him about it, though. {Haroun} may be a zealous fool, but he's all right. He has suffered enough." })
keywordHandler:addKeyword({ "fa'hradin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think Fa'hradin has stopped taking things too seriously long time ago. You just got to love the old cynic." })
keywordHandler:addKeyword({ "bo'ques" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Honestly, if I did not have any other reason for hanging out here Bo'ques's cooking would make me stay." })
keywordHandler:addKeyword({ "djem" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The little girl {djema} is bored out of her mind here so she often comes round. We've always had a barrel of laughs together, she and me - playing chess, telling stories, playing tricks on {Haroun}. ...",
	"I really like her. I will miss her lots when she's gone. <clears his throat> Hey! Don't tell her I have said that, ok?",
} })
keywordHandler:addKeyword({ "djema" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"The little girl {djema} is bored out of her mind here so she often comes round. We've always had a barrel of laughs together, she and me - playing chess, telling stories, playing tricks on {Haroun}. ...",
	"I really like her. I will miss her lots when she's gone. <clears his throat> Hey! Don't tell her I have said that, ok?",
} })
keywordHandler:addKeyword({ "haroun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Ah yes - {Haroun}. My esteemed fellow trader. Stiff like a butler and boring like a tax collector. He is a devout follower of {Daraman}, but I think he seriously misunderstood his teachings. ...",
	"I don't think it was the old prophet's intention to rid this world of laughter and of smiles.",
} })
keywordHandler:addKeyword({ "baa'leal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = {
	"Baa'leal? Of course I remember old bulldog face. I wasn't surprised at all when I heard that he sided with {Malor}. Wasn't a great loss anyway. ...",
	"He may be one mean {djinn}, but he is thicker than a senile ox. To think {Malor} made him his lieutenant <laughs>!",
} })
keywordHandler:addKeyword({ "wares" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "goods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "do you sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "do you have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm selling and buying spike swords, war hammers and obsidian lances. Furthermore I would buy fire swords, ice rapiers, dragon lances, fire axes and broadswords from you, if you have any." })
keywordHandler:addKeyword({ "shield" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm just selling beholder {shields}. But I'm buying guardian {shields}, dragon {shields}, beholder {shields}, crown {shields} and phoenix {shields}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm selling and buying noble {armors}. Furthermore I'm buying crown {armors} and blue robes." })
keywordHandler:addKeyword({ "helmet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm not selling any {helmets}. I'm only buying crown {helmets}, crusader {helmets} and royal {helmets}." })
keywordHandler:addKeyword({ "trousers" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm only buying crown {legs}. Oh, and I'm also looking for boots of haste!" })
keywordHandler:addKeyword({ "legs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "At this time I'm only buying crown {legs}. Oh, and I'm also looking for boots of haste!" })

-- Greeting
keywordHandler:addCustomGreetKeyword({ "djanni'hah" }, greetCallback, { npcHandler = npcHandler })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "good" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "have" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {job} around here is to buy and {sell} {weapons}, {armors}, {helmets}, {legs}, and {shields}." })
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye now, Neutrala |PLAYERNAME|. Visit old {Bob} again one day!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye then.")
npcHandler:setMessage(MESSAGE_SENDTRADE, "At your service, just browse through my {wares}.")

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "angelic axe", clientId = 7436, sell = 5000 },
	{ itemName = "blue robe", clientId = 3567, sell = 10000 },
	{ itemName = "bonelord shield", clientId = 3418, buy = 7000, sell = 1200 },
	{ itemName = "boots of haste", clientId = 3079, sell = 30000 },
	{ itemName = "broadsword", clientId = 3301, sell = 500 },
	{ itemName = "butcher's axe", clientId = 7412, sell = 18000 },
	{ itemName = "crown armor", clientId = 3381, sell = 12000 },
	{ itemName = "crown helmet", clientId = 3385, sell = 2500 },
	{ itemName = "crown legs", clientId = 3382, sell = 12000 },
	{ itemName = "crown shield", clientId = 3419, sell = 8000 },
	{ itemName = "crusader helmet", clientId = 3391, sell = 6000 },
	{ itemName = "dragon lance", clientId = 3302, sell = 9000 },
	{ itemName = "dragon shield", clientId = 3416, sell = 4000 },
	{ itemName = "fire axe", clientId = 3320, sell = 8000 },
	{ itemName = "fire sword", clientId = 3280, sell = 4000 },
	{ itemName = "glorious axe", clientId = 7454, sell = 3000 },
	{ itemName = "guardian shield", clientId = 3415, sell = 2000 },
	{ itemName = "ice rapier", clientId = 3284, sell = 1000 },
	{ itemName = "noble armor", clientId = 3380, buy = 8000, sell = 900 },
	{ itemName = "obsidian lance", clientId = 3313, buy = 3000, sell = 500 },
	{ itemName = "phoenix shield", clientId = 3439, sell = 16000 },
	{ itemName = "queen's sceptre", clientId = 7410, sell = 20000 },
	{ itemName = "royal helmet", clientId = 3392, sell = 30000 },
	{ itemName = "shadow sceptre", clientId = 7451, sell = 10000 },
	{ itemName = "spike sword", clientId = 3271, buy = 8000, sell = 1000 },
	{ itemName = "thaian sword", clientId = 7391, sell = 16000 },
	{ itemName = "war hammer", clientId = 3279, buy = 10000, sell = 1200 },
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
