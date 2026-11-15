local internalNpcName = "Lorbas"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 1000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 57,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
	-- Ported from the legacy script: every other think, banish strong monsters lurking nearby.
	if math.random(1, 2) == 1 then
		local spectators = Game.getSpectators(npc:getPosition(), false, false, 5, 5, 5, 5)
		for _, spectator in ipairs(spectators) do
			if spectator:isMonster() and spectator:getMaxHealth() >= 401 then
				spectator:remove()
				npc:say("Get lost your beast!", TALKTYPE_MONSTER_SAY)
			end
		end
	end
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

	if MsgContains(message, "vanity") then
		npcHandler:say({
			"In our vanity we thought that we could impress the {gods} with our money and show piety by building them a monument. ...",
			"We were wrong and the {gods} punished us by sending the worst {earthquake} that mankind has seen. ...",
			"Its ground motions could still be felt in {Thais} and as the dust settled, little had remained of that what we had built. ...",
			"Most members of our {order} were dead, others turned mad or lost faith. We are all that is left from our glorious {order}.",
		}, npc, creature)
	elseif MsgContains(message, "cathedral") then
		npcHandler:say({
			"What was once planned as the most impressive cathedral of all {times}, lies now in ruins. ...",
			"All what the {earthquake} has left over is a heap of rubble. The ruins are cursed and everybody who dares to go there will draw the ire of heaven on himself. ...",
			"All those that travel there are infested with bad luck. But only few have returned from this treacherous ground. Noxious fumes are killing intruders almost unnoticed. ...",
			"Crumbling structures might kill you instantly. ...",
			"Those who survive the dangers of nature will face the soul-eating ghosts of those who have died in the catastrophe. ...",
			"It's not worth to go there, there are no richnesses or treasures left in the ruins, the gold of our {order} melted away in funding the cathedral's construction. ...",
			"I urge you to stay away from the cursed ground and the ruins. For the safety of your body and your soul keep away from there.",
		}, npc, creature)
	elseif MsgContains(message, "assassin") or MsgContains(message, "dark monk") then
		npcHandler:say("I know nothing about that topic. If you would excuse me, I have things to attend.", npc, creature)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	elseif MsgContains(message, "cookie") then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) == 31 and player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Lorbas) ~= 1 then
			npcHandler:say("You want me to eat this cookie?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeItem(130, 1) then
				npcHandler:say("You have no cookie that I'd like.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CookieDelivery.Lorbas, 1)
			if player:getCookiesDelivered() == 10 then
				player:addAchievement("Allow Cookies?")
			end

			npc:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
			npcHandler:say("Well, you don't mind if I play around with this antidote rune a bit ... UHHH, YOU LOU ... uhm that was so ... funny, haha ... ha. Mhm, you better leave now.", npc, creature)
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

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am just a humble {monk} and responsible to maintain this little outpost that is leftover from our grand {order}." })
keywordHandler:addKeyword({ "monk" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We {monks} of the humble path feel that we are not worthy to spread the word of the {gods}. We live in humility and poverty to serve the {gods}. Most of us have vowed an oath of silence and I humbly took the burden to become the spokesperson." })
keywordHandler:addKeyword({ "order" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {order} was once the greatest and richest in the whole known world. {Kings}, traders and knights of various {orders} were our supporters and the {gods} smiled upon us ... or at least that's what we thought until the day of {doom}." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I own no watch and only a small number of other worldly possessions." })
keywordHandler:addKeyword({ "doom" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "On the day of {doom}, our dream of building the greatest and most opulent cathedral was {shattered}." })
keywordHandler:addKeyword({ "shattered" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The cathedral was already high and impressive, the {order} had started to move in although there was still much left to be done. Then the great {earthquake} came." })
keywordHandler:addKeyword({ "earthquake" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Some say it was just the unstable ground or volcanic activity, some even claim it was the work of demons, but we know it was the will of the {gods} to punish our vanity." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {king} is a worldly ruler, and we don't burden ourselves with worldly concerns anymore." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The gracious tradesmen from {Venore} send us provisions from {time} to {time}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is far and we have little contact with the kingdom's capital." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We have no relations with that town." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hope the knightly {order} there fares better than our own." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not worthy to speak about the {gods}." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The world is in the hand of the {gods}." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {dwarves} are far from being humble. At least this ancient folk knows that there is nothing to gain in the cathedral's ruins and their treasure hunters stay away from there." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {dwarves} are far from being humble. At least this ancient folk knows that there is nothing to gain in the cathedral's ruins and their treasure hunters stay away from there." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {dwarves} are far from being humble. At least this ancient folk knows that there is nothing to gain in the cathedral's ruins and their treasure hunters stay away from there." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They will have to learn on their own." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They will have to learn on their own." })
keywordHandler:addKeyword({ "elf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They will have to learn on their own." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another continent that has to be seen as a present of the {gods} to us." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I will not judge those people." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not the right person to discuss this subject." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He will discover where his path will lead him to. But no matter how ruthless he is, even he stays away from the ruins of the cathedral." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is rumoured to be hidden somewhere beneath {Edron}." })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "day doom" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "On the day of {doom}, our dream of building the greatest and most opulent cathedral was {shattered}." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {dwarves} are far from being humble. At least this ancient folk knows that there is nothing to gain in the cathedral's ruins and their treasure hunters stay away from there." })
keywordHandler:addKeyword({ "elfs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They will have to learn on their own." })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am not worthy to speak about the {gods}." })
npcHandler:setMessage(MESSAGE_GREET, "Be greeted, dear traveller.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Accept my sincere good wishes, |PLAYERNAME|.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_WALKAWAY, "Accept my sincere good wishes.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
