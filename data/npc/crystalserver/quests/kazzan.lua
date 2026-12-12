local internalNpcName = "Kazzan"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 95,
	lookBody = 13,
	lookLegs = 14,
	lookFeet = 76,
	lookAddons = 0,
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

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 35 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.ScaredKazzan) ~= 1 and player:getOutfit().lookType == 65 then
		player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.ScaredKazzan, 1)
		npcHandler:say("WAAAAAHHH!!!", npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Feel welcome in the lands of the children of the enlightened {Daraman}, |PLAYERNAME|.", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

-- Guard behaviour (ported from the legacy script): insult reaction.
local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(10, 3000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic", "retard", "sucker", "shut up", "ugly", "smell", "blow", "cock", "dick", "pussy", "vagina", "bitch", "nigger" }, message) then
		npcHandler:say("Take this!", npc, creature)
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addCondition(condition)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
		return true
	end

	if MsgContains(message, "mission") and player:getStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest) < 1 then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.MaridDoor) < 1 and player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.EfreetDoor) < 1 then
			npcHandler:say("Do you know the location of the djinn fortresses in the mountains south of here?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "yes") then
		npcHandler:say({
			"Alright. The problem is that I want to know at least one of them on my side. You never know. I don't mind if it's the evil Efreet or the Marid. ...",
			"Your {mission} will be to visit one kind of the djinns and bring them a peace-offering. Are you interested in that {mission}?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 and MsgContains(message, "yes") then
		npcHandler:say({
			"Very good. I hope you are able to convince one of the fractions to stand on our side. If you haven't done yet, you should first go and look for old Melchior in Ankrahmun. ...",
			"He knows many things about the djinn race and he may have some hints for you.",
		}, npc, creature)
		if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart) <= 0 then
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart, 1)
		end
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest, 1)
		-- Entregando
	elseif player:getStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest) == 3 then
		npcHandler:say("Well, I don't blame you for that. I am sure you did your best. Now we can just hope that peace remains. Here, take this small gratification for your effort to help and {Daraman} may bless you!", npc, creature)
		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest, player:getStorageValue(Storage.Quest.U8_1.TibiaTales.ToAppeaseTheMightyQuest) + 1)
		player:addItem(3035, 20)
	elseif MsgContains(message, "mission") then
		-- Fallback formerly a keyword; keyword shadowed the quest branch above.
		npcHandler:say("I will not entrust foreigners with any {quest}. Live amongst us for some years and listen to {Daraman}'s teachings and we will see.", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)
npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Feel welcome in the lands of the children of the enlightened {Daraman}, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May your soul flourish, |PLAYERNAME|. May your soul flourish.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May your soul flourish")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "Our people are well prepared to fight for their land and their souls." })
keywordHandler:addKeyword({ "brotherhood" }, StdModule.say, { npcHandler = npcHandler, text = "The {Brotherhood} of Bones came here fleeing some war on the continent. They corrupted the settlers of the Thaian colony with ease." })
keywordHandler:addKeyword({ "caliph" }, StdModule.say, { npcHandler = npcHandler, text = "A {caliph} is a leader of his people, just like a {king}." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "We keep in touch with the queen but did not take sides in the conflict of {Carlin} and {Thais} ... yet." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, text = "{Daraman} led our ancestors to the continent Darashia to live a life of simplicity and meditation." })
keywordHandler:addKeyword({ "drefia" }, StdModule.say, { npcHandler = npcHandler, text = "When the djinns destroyed the better part of the unholy town in their wrath, the {brotherhood} hid like worms in the sand." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, text = "We have lost contact with the {dwarf} people of {Kazordoon}." })
keywordHandler:addKeyword({ "enem" }, StdModule.say, { npcHandler = npcHandler, text = "The necromancers of {Drefia} fell under the wrath of the djinns once. If they challenge us again they might lose more than a city." })
keywordHandler:addKeyword({ "enemies" }, StdModule.say, { npcHandler = npcHandler, text = "The necromancers of {Drefia} fell under the wrath of the djinns once. If they challenge us again they might lose more than a city." })
keywordHandler:addKeyword({ "enemy" }, StdModule.say, { npcHandler = npcHandler, text = "The necromancers of {Drefia} fell under the wrath of the djinns once. If they challenge us again they might lose more than a city." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Once a djinn claimed to have seen it in a dream. I guess it's just that, some dream of a supernatural creature." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The {gods} are powerful but it's ultimately up to us to work on our souls' ascension." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "Our people are well prepared to fight for their land and their souls." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "I am fine, thank you." })
keywordHandler:addKeyword({ "hpw are you" }, StdModule.say, { npcHandler = npcHandler, text = "I am fine, thank you." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the {caliph} of the children of {Daraman}." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "We have lost contact with the {dwarf} people of {Kazordoon}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "{Tibianus} is the shepherd of the lost souls of the so called Thaian empire." })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, text = "The {minotaurs} are another test we have to endure. They inhabit the pyramid which is {taboo} for our people, as {Daraman} taught us." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Kazzan Ibn Gadral, {caliph} of Darama." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "I don't give much attention to rumours." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "I don't give much attention to rumours." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "I will not entrust foreigners with any {quest}. Live amongst us for some years and listen to {Daraman}'s teachings and we will see." })
keywordHandler:addKeyword({ "taboo" }, StdModule.say, { npcHandler = npcHandler, text = "{Daraman} knew our souls might get corupted by the things hidden there." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "{Tibianus} is the shepherd of the lost souls of the so called Thaian empire." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, text = "{Tibianus} is the shepherd of the lost souls of the so called Thaian empire." })
npcType:register(npcConfig)
