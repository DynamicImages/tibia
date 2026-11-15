local internalNpcName = "Wyda"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 54,
	lookHead = 0,
	lookBody = 119,
	lookLegs = 119,
	lookFeet = 126,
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

local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(60, 2000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookie") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 31 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Wyda) ~= 1 then
			npcHandler:say("You brought me a cookie?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "mission") or MsgContains(message, "quest") then
		-- Blood Herb quest accept (2026-11-10 fix): nothing in Canary or
		-- this tree ever set BloodHerbQuest to 1, so the "blood herb"
		-- branch's == 1 turn-in gate was unreachable and the quest was
		-- unwinnable. The mission ask IS the accept: set 1 (never reset
		-- a completed 2).
		if player:getStorageValue(Storage.BloodHerbQuest) < 1 then
			player:setStorageValue(Storage.BloodHerbQuest, 1)
		end
		npcHandler:say({
			"A quest? Well, if you're so keen on doing me a favour... Why don't you try to find a {blood herb}?",
			"To be honest, I'm drowning in blood {herbs} by now.",
		}, npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "bloodherb") or MsgContains(message, "blood herb") then
		if player:getStorageValue(Storage.BloodHerbQuest) == 1 then
			npcHandler:say("Arrr... here we go again.... do you have a #$*§# blood herb for me?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		else
			npcHandler:say({
				"The blood herb is very rare. This {plant} would be very useful for me, but I don't know any accessible places to find it.",
				"To be honest, I'm drowning in blood {herbs} by now. But if it {helps} you, well yes.. I guess I could use another blood herb...",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeItem(130, 1) then
				npcHandler:say("You have no cookie that I'd like.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Wyda, 1)
			player:addCondition(condition)
			if player:getCookiesDelivered() == 10 then
				player:addAchievement("Allow Cookies?")
			end

			npc:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			npcHandler:say("Well, it's a welcome change from all that gingerbread ... AHHH HOW DARE YOU??? FEEL MY WRATH!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
			npcHandler:resetNpc(creature)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeItem(3734, 1) then
				player:setStorageValue(Storage.BloodHerbQuest, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
				-- 2026-11-11 fix: 8.6 reward is the witch's broom ONLY.
				-- The 70/30 torn-teddy lottery was modern (9.40 Bored Mini
				-- World Change, TibiaWiki Updates/9.40); item 12617 is
				-- absent from the 8.6 items.xml AND items.otb (max server
				-- id 11703), and the 8.6-era pack (angelion Wyda.lua)
				-- grants the broom with no lottery. addItem(12617)
				-- failed silently (no reward on the 30% branch).
				player:addItem(3454, 1) -- witchesbroom
				npcHandler:say("Thank you -SOOO- much! No, I really mean it! Really! Here, let me give you a reward...", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("No, you don't have any...", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 or npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("I see.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

-- Lore keywords (ported from classic Wyda.lua: all 56 entries + classic
-- aliases; longer phrases registered before their prefixes, e.g.
-- 'fly broom' before 'broom' and 'power wand' before 'wand')
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {witch}. Didn't you notice?" })
keywordHandler:addKeyword({ "my name is" }, StdModule.say, { npcHandler = npcHandler, text = "Nice to meet you." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "{My name is} Wyda, and {what}'s yours?" })
keywordHandler:addKeyword({ "sister" }, StdModule.say, { npcHandler = npcHandler, text = "Some {sisters} of mine are having a meeting nearby. Don't disturb them, or they will get angry and attack you." })
keywordHandler:addAliasKeyword({ "witches" })
keywordHandler:addKeyword({ "witch" }, StdModule.say, { npcHandler = npcHandler, text = "Aye, I'm a {witch}." })
keywordHandler:addKeyword({ "mother" }, StdModule.say, { npcHandler = npcHandler, text = "Of course my {mother} was also a {witch}!" })
keywordHandler:addKeyword({ "i live in" }, StdModule.say, { npcHandler = npcHandler, text = "That's nice." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "I've heard {stories} about that city. It's nowhere near here, that's all I can tell you about it." })
keywordHandler:addKeyword({ "stories" }, StdModule.say, { npcHandler = npcHandler, text = "{Thais} is an overcrowded place inhabited by brutal murderers. At least, that's {what} I've been told." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "Isn't that the {name} of the {little bearded fellows'} town?" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "{Carlin} is a beautiful town, but far from here. Do you {live} there?" })
keywordHandler:addKeyword({ "plains of havoc" }, StdModule.say, { npcHandler = npcHandler, text = "Many tales exist about the so-called {Plains of Havoc}. It seems to be a dangerous place." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "{Tibia} is the {name} of our continent." })
keywordHandler:addKeyword({ "hunter" }, StdModule.say, { npcHandler = npcHandler, text = "To the east, there is a {little} settlement of {hunters}. They are cruel humans who attack everything they see." })
keywordHandler:addKeyword({ "giant spider" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, there is such a thing in the east, on a small island. It's very powerful." })
keywordHandler:addKeyword({ "beholder" }, StdModule.say, { npcHandler = npcHandler, text = "{Beholders}? Strange {creatures} that have mysterious magical abilities." })
keywordHandler:addKeyword({ "slime" }, StdModule.say, { npcHandler = npcHandler, text = "There's lots of {slime} around. It is said that they {live} from the {swamp} water." })
keywordHandler:addKeyword({ "black knight" }, StdModule.say, { npcHandler = npcHandler, text = "A {black knight}? Black is the colour of {witches}, why would a {knight} wear black?" })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "{Sorcerers} have forgotten about the root of all beings: {nature}." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "{Paladins} can use bows, but no brains." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "{Knights} succumb to the blindness of rage and the desire for violence and blood." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "{Druids} are mostly fine people. I'm always happy when I meet one. After all, they are often a bit less prejudiced against my profession." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, that's a stupid {name}. Who's that?" })
keywordHandler:addAliasKeyword({ "ferumbras" })
keywordHandler:addKeyword({ "bridge" }, StdModule.say, { npcHandler = npcHandler, text = "There's a {bridge} to the west, but it's guarded by {dwarfs}." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "The {little} bearded fellows have a town somewhere to the north-west" })
keywordHandler:addAliasKeyword({ "dwarves" })
keywordHandler:addAliasKeyword({ "little fellows" })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, text = "Eloise is the {queen} of {Carlin}. I don't care much about royals as long as they don't try to tax me." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "There are too many royals on this continent if you ask me..." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "I think it is the fourth year after {Queen} Eloise's crowning, but I cannot tell you date or {time}." })
keywordHandler:addKeyword({ "evil" }, StdModule.say, { npcHandler = npcHandler, text = "Evilness doesn't scare me" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "I can only {help} with knowledge. About {what} do you want me to tell you something?" })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "I'm currently not selling anything." })
keywordHandler:addAliasKeyword({ "offer" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "There's nothing I need right now, thanks." })
keywordHandler:addKeyword({ "key" }, StdModule.say, { npcHandler = npcHandler, text = "I keep my {keys} where they belong - in my pocket." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "Many {creatures} {live} in, around and beneath the {swamp}. Be careful!" })
keywordHandler:addAliasKeyword({ "creature" })
keywordHandler:addKeyword({ "swamp" }, StdModule.say, { npcHandler = npcHandler, text = "Be careful of the {swamp} water, it's poisonous!" })
keywordHandler:addKeyword({ "herbs" }, StdModule.say, { npcHandler = npcHandler, text = "The {swamp} is home to a wide variety of {herbs}, but the most famous is the {blood herb}." })
keywordHandler:addKeyword({ "nature" }, StdModule.say, { npcHandler = npcHandler, text = "There are many {swamp} {plant}s, {mushroom}s and {herb}s around here." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, text = "There are many kind of {swamp} {plants}, some can be used for {potion}s, some not." })
keywordHandler:addKeyword({ "potion" }, StdModule.say, { npcHandler = npcHandler, text = "The {recipe} of the {potions} is one of the {witches}' {secrets}!" })
keywordHandler:addAliasKeyword({ "secret" })
keywordHandler:addAliasKeyword({ "recipe" })
keywordHandler:addKeyword({ "mushroom" }, StdModule.say, { npcHandler = npcHandler, text = "{Mushrooms} taste good and are useful for {potion}s." })
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "I don't have any healing {potions} available right now." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "I believe that {nature} itself is {God}." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "The {magic} of the {witches} is one of our {secrets}!" })
keywordHandler:addAliasKeyword({ "spell" })
keywordHandler:addKeyword({ "granny weatherwax" }, StdModule.say, { npcHandler = npcHandler, text = "I think I've heard that {name} before..." })
keywordHandler:addAliasKeyword({ "nanny ogg" })
keywordHandler:addKeyword({ "voodoo" }, StdModule.say, { npcHandler = npcHandler, text = "I don't practice such nonsense, that's just a rumour." })
keywordHandler:addKeyword({ "coffin" }, StdModule.say, { npcHandler = npcHandler, text = "That's none of your business." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, text = "Money means nothing to me." })
keywordHandler:addAliasKeyword({ "platinum" })
keywordHandler:addKeyword({ "orange" }, StdModule.say, { npcHandler = npcHandler, text = "I love exotic fruits. I import {oranges} from the south sometimes, but that's very expensive." })
keywordHandler:addKeyword({ "fly broom" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, no... where did you get that idea? I use it to sweep my {platform}." })
keywordHandler:addKeyword({ "broom" }, StdModule.say, { npcHandler = npcHandler, text = "{What} about it?" })
keywordHandler:addKeyword({ "platform" }, StdModule.say, { npcHandler = npcHandler, text = "This {platform} and house were built by my {mother}, long ago." })
keywordHandler:addKeyword({ "crystal ball" }, StdModule.say, { npcHandler = npcHandler, text = "It's a magical item that only {witches} can use." })
keywordHandler:addKeyword({ "earthquake" }, StdModule.say, { npcHandler = npcHandler, text = "The earth in this region shakes now and then. Foolish people think that this is because the {god}s are angry." })
keywordHandler:addKeyword({ "man" }, StdModule.say, { npcHandler = npcHandler, text = "There are only female {witches}." })
keywordHandler:addKeyword({ "power wand" }, StdModule.say, { npcHandler = npcHandler, text = "The {power} of the {wand} can only be used by {witches}." })
keywordHandler:addKeyword({ "wand" }, StdModule.say, { npcHandler = npcHandler, text = "I use a wooden {wand}. Why are you asking?" })

-- Ported from the legacy script: her greeting depends on the visitor's vocation (and a druid's wand).
local function greetCallback(npc, creature)
	local player = Player(creature)
	local vocation = player:getVocation():getId()
	if vocation == 2 or vocation == 6 then
		if player:getItemCount(2182) >= 1 or player:getItemCount(2186) >= 1 or player:getItemCount(2185) >= 1 or player:getItemCount(2181) >= 1 or player:getItemCount(2183) >= 1 then

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "aureus" }, StdModule.say, { npcHandler = npcHandler, text = "{Aureus} is a good friend who spends much {time} in this area!" })
keywordHandler:addKeyword({ "broom fly" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, no... where did you get that idea? I use it to sweep my {platform}." })
keywordHandler:addKeyword({ "creature" }, StdModule.say, { npcHandler = npcHandler, text = "Many {creatures} {live} in, around, and beneath the {swamp}. Be careful!" })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "The {little} bearded fellows have a town somewhere in the northwest." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, that's a stupid {name}. Who's that?" })
keywordHandler:addKeyword({ "fly" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, no... where did you get that idea? I use it to sweep my {platform}." })
keywordHandler:addKeyword({ "havoc" }, StdModule.say, { npcHandler = npcHandler, text = "Many tales exist about some so-called {Plains of Havoc}. It seems to be a dangerous place." })
keywordHandler:addKeyword({ "i live" }, StdModule.say, { npcHandler = npcHandler, text = "That's nice." })
keywordHandler:addKeyword({ "little" }, StdModule.say, { npcHandler = npcHandler, text = "The {little} bearded fellows have a town somewhere in the northwest." })
keywordHandler:addKeyword({ "little fellows" }, StdModule.say, { npcHandler = npcHandler, text = "The {little} bearded fellows have a town somewhere in the northwest." })
keywordHandler:addKeyword({ "live" }, StdModule.say, { npcHandler = npcHandler, text = "That's nice." })
keywordHandler:addKeyword({ "men" }, StdModule.say, { npcHandler = npcHandler, text = "There are only female {witches}." })
keywordHandler:addKeyword({ "my name" }, StdModule.say, { npcHandler = npcHandler, text = "Nice to meet you." })
keywordHandler:addKeyword({ "offer" }, StdModule.say, { npcHandler = npcHandler, text = "I'm currently not selling anything." })
keywordHandler:addKeyword({ "ogg" }, StdModule.say, { npcHandler = npcHandler, text = "I think I've heard that {name} before..." })
keywordHandler:addKeyword({ "plains" }, StdModule.say, { npcHandler = npcHandler, text = "Many tales exist about some so-called {Plains of Havoc}. It seems to be a dangerous place." })
keywordHandler:addKeyword({ "platin" }, StdModule.say, { npcHandler = npcHandler, text = "Money means nothing to me." })
keywordHandler:addKeyword({ "power" }, StdModule.say, { npcHandler = npcHandler, text = "The {power} of the {wand} can only be used by {witches}." })
keywordHandler:addKeyword({ "recipe" }, StdModule.say, { npcHandler = npcHandler, text = "The {recipe} of the {potions} is one of the {witches}' {secrets}!" })
keywordHandler:addKeyword({ "ride" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, no... where did you get that idea? I use it to sweep my {platform}." })
keywordHandler:addKeyword({ "ride broom" }, StdModule.say, { npcHandler = npcHandler, text = "Haha, no... where did you get that idea? I use it to sweep my {platform}." })
keywordHandler:addKeyword({ "secret" }, StdModule.say, { npcHandler = npcHandler, text = "The {recipe} of the {potions} is one of the {witches}' {secrets}!" })
keywordHandler:addKeyword({ "see you" }, StdModule.say, { npcHandler = npcHandler, text = "Good luck on your journeys." })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, text = "The {magic} of the {witches} is one of our {secrets}!" })
keywordHandler:addKeyword({ "spellwand" }, StdModule.say, { npcHandler = npcHandler, text = "I use a wooden {spellwand}. Why are you asking?" })
keywordHandler:addKeyword({ "use wand" }, StdModule.say, { npcHandler = npcHandler, text = "The {power} of the {wand} can only be used by {witches}." })
keywordHandler:addKeyword({ "weatherwax" }, StdModule.say, { npcHandler = npcHandler, text = "I think I've heard that {name} before..." })
keywordHandler:addKeyword({ "what" }, StdModule.say, { npcHandler = npcHandler, text = "The {power} of the {wand} can only be used by {witches}." })
keywordHandler:addKeyword({ "what do wand" }, StdModule.say, { npcHandler = npcHandler, text = "The {power} of the {wand} can only be used by {witches}." })
keywordHandler:addKeyword({ "witches" }, StdModule.say, { npcHandler = npcHandler, text = "Some {sisters} of mine are having a meeting nearby. Don't disturb them, or they will get angry and attack you." })
			npcHandler:setMessage(MESSAGE_GREET, "Welcome back, " .. player:getName() .. ". Hey, nice {wand} you have there!")
		else
			npcHandler:setMessage(MESSAGE_GREET, "Welcome to my hut, " .. player:getName() .. "! It's always nice to see a {druid} here.")
		end
	elseif vocation == 1 or vocation == 5 then
		npcHandler:setMessage(MESSAGE_GREET, "{What} do you want, " .. player:getName() .. "?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Good day, " .. player:getName() .. ".")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setMessage(MESSAGE_GREET, "{What}? A mundane talking to me? Amusing.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
