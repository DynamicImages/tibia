local internalNpcName = "Lugri"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 145,
	lookHead = 132,
	lookBody = 114,
	lookLegs = 0,
	lookFeet = 38,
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

-- Ported from the legacy script: the crystal trap's fire (25 ticks of -25).
local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(25, 3000, -25)

-- NOTE (2026-10-25, mechanics lane): the fork's condition-tick path deals
-- ZERO damage for CONDITION_FIRE in clean prover windows (trap AND a fresh
-- /testcondition, god AND normal player, up to a full 80 s window), while
-- the condition itself applies and cures fine -- so the tick path is not
-- trusted for this trap. The condition is still applied below (icon +
-- Lynda cure intact), and the 25 x -25 fire ticks are dealt through the
-- combat path on the same 3000 ms schedule, via the same
-- doTargetCombatHealth(0, ...) form demon_oak.lua already uses. Each tick
-- stops early if the player logged out, was removed, died, or lost the
-- fire condition (Lynda's cure ends the burning). If the engine tick
-- path is ever fixed, this loop MUST be removed again, or the victim
-- takes double damage.
local function trapDamageTick(playerId, ticksLeft)
	if ticksLeft <= 0 then
		return
	end
	local player = Player(playerId)
	if not player or player:isRemoved() or player:getHealth() <= 0 then
		return
	end
	if not player:getCondition(CONDITION_FIRE) then
		return
	end
	doTargetCombatHealth(0, player, COMBAT_FIREDAMAGE, -25, -25, CONST_ME_HITBYFIRE)
	addEvent(trapDamageTick, 3000, playerId, ticksLeft - 1)
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "outfit") or MsgContains(message, "addon") then
		if player:getStorageValue(Storage.Quest.U7_8.WizardOutfits) < 1 then
			npcHandler:say("This skull shows that you are a true follower of Zathroth and the glorious gods of darkness. Are you willing to prove your loyalty?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "shield") or MsgContains(message, "medusa shield") then
		if player:getStorageValue(Storage.Quest.U7_8.WizardOutfits) == 1 then
			npcHandler:say("Is it your true wish to sacrifice a medusa shield to Zathroth?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "mail") or MsgContains(message, "dragon scale mail") then
		if player:getStorageValue(Storage.Quest.U7_8.WizardOutfits) == 2 then
			npcHandler:say("Is it your true wish to sacrifice a dragon scale mail to Zathroth?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "legs") or MsgContains(message, "crown legs") then
		if player:getStorageValue(Storage.Quest.U7_8.WizardOutfits) == 3 then
			npcHandler:say("Is it your true wish to sacrifice crown legs to Zathroth?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "ring") or MsgContains(message, "ring of the sky") then
		if player:getStorageValue(Storage.Quest.U7_8.WizardOutfits) == 4 then
			npcHandler:say("Is it your true wish to sacrifice a ring of the sky to Zathroth?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end

		------------Task Part-------------
	elseif MsgContains(message, "task") then
		if player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers) < 0 and player:getLevel() >= 60 then
			npcHandler:say({
				"What? Who are you to imply I need help from a worm like you? ...",
				"I don't need help. But if you desperately wish to do something to earn the favour of Zathroth, feel free. Don't expect any reward though. ...",
				"Do you want to help and serve Zathroth out of your own free will, without demanding payment or recognition?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers) == 0 then
			if player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount) >= 4000 then
				npcHandler:say({
					"You've slain a mere " .. player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount) .. " necromancers and priestesses. Still, you've shown some dedication. Maybe that means you can kill one of those so-called 'leaders' too. ...",
					"Deep under Drefia, a necromancer called Necropharus is hiding in the Halls of Sacrifice. I'll place a spell on you with which you will be able to pass his weak protective gate. ...",
					"Know that this will be your only chance to enter his room. If you leave it or die, you won't be able to return. We'll see if you really dare enter those halls.",
				}, npc, creature)
				player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 1)
				player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BossKillCount.NecropharusCount, 0)
			else
				npcHandler:say("Come back when you have slain 4000 necromancers and priestesses!", npc, creature)
			end
		elseif player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers) == 2 then
			npcHandler:say({
				"Hrm. So you had the guts to enter that room. Well, it's all fake magic anyway and no real threat. ...",
				"What are you looking at me for? Waiting for something? I told you that there was no reward. Despite being allowed to stand before me without being squashed like a bug. Get out of my sight!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 4)
		elseif player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers) == 3 then
			if player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount) >= 1000 then
				npcHandler:say("Good job!", npc, creature)
				player:addExperience(40000, true)
				player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 4)
			else
				npcHandler:say("Come back when you have slain 1000 necromancers and priestesses!", npc, creature)
			end
		elseif player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers) == 4 then
			npcHandler:say("You can't live without serving, can you? Although you are quite annoying, you're still somewhat useful. Continue killing Necromancers and Priestesses for me. 1000 are enough this time. What do you say?", npc, creature)
			npcHandler:setTopic(playerId, 8)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("It will be a hard task which requires many sacrifices. Do you still want to proceed?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Good decision, |PLAYERNAME|. Your first sacrifice will be a medusa shield. Bring it to me and do give it happily.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 1)
			player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1) --this for default start of Outfit and Addon Quests
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(3436, 1) then
				npcHandler:say("Good. I accept your sacrifice. The second sacrifice I require from you is a dragon scale mail. Bring it to me and do give it happily.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 2)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:removeItem(3386, 1) then
				npcHandler:say("Good. I accept your sacrifice. The third sacrifice I require from you are crown legs. Bring them to me and do give them happily.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 3)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:removeItem(3382, 1) then
				npcHandler:say("Good. I accept your sacrifice. The last sacrifice I require from you is a ring of the sky. Bring it to me and do give it happily.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 4)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 6 then
			if player:removeItem(3006, 1) then
				npcHandler:say("Good. I accept your sacrifice. You have proven that you are a true follower of Zathroth and do not hesitate to sacrifice worldly goods. Thus, I will reward you with this headgear. ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 5)
				player:addOutfitAddon(145, 2)
				player:addOutfitAddon(149, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 7 then
			npcHandler:say({
				"You do? I mean - wise decision. Let me explain. By now, Tibia has been overrun by numerous followers of different cults and beliefs. The true Necromancers died or left Tibia long ago, shortly after their battle was lost. ...",
				"What is left are mainly pseudo-dark pretenders, the old wisdom and power being far beyond their grasp. They think they have the right to tap that dark power, but they don't. ...",
				"I want you to eliminate them. As many as you can. All of the upstart necromancer orders, and those priestesses. And as I said, don't expect a reward - this is what has to be done to cleanse Tibia of its false dark prophets.",
			}, npc, creature)
			player:setStorageValue(JOIN_STOR, 1)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.NecromancerCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PriestessCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.BloodPriestCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.BloodHandCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.ShadowPupilCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 0)
		elseif npcHandler:getTopic(playerId) == 8 then
			npcHandler:say("Good. Then go.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.NecromancerCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.NecromancerCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PriestessCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.BloodPriestCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.BloodHandCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.ShadowPupilCount, 0)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.LugriNecromancers, 3)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) > 1 then
			npcHandler:say("Then no.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	-- The Gamel errand trap (ported from the legacy script).
	if MsgContains(message, "death to noodles") then
		npcHandler:say("So, I guess you bring me a magic crystal?", npc, creature)
		npcHandler:setTopic(playerId, 20)
	elseif npcHandler:getTopic(playerId) == 20 and MsgContains(message, "yes") then
		player:removeItem(2177, 1)
		npcHandler:say("Fine. Now you get what you deserve, you fool! DIE IN AGONY!", npc, creature)
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addCondition(condition)
		addEvent(trapDamageTick, 3000, player:getId(), 25)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

-- Lore dialogue ported from the leak (lugri.npc): the serving file answered
-- only its quest topics. The 30-gold donation topic tree is a 7.x mechanic
-- and is not ported (no shop-window equivalent); "god" keeps its base text.
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a priest of Zathroth, the bringer of dark secrets." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My name is Lugri." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "You will soon see the 'news' with your own eyes. <chuckle>" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "The world of Tibia is to be taken by the strongest." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "I feel the power of evil rising and enjoy that." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "I am in the death business. You wouldn't like what I have to offer." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The gods of darkness give us the chance to reach our whole potentials, the gods of good want to capture us in eternal stasis!" })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, text = "The gods of darkness give us the chance to reach our whole potentials, the gods of good want to capture us in eternal stasis!" })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "Life is war. It's about survival of the fittest." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, text = "The people of Tibia are sheep, so be smart and strong enough to become their wolf." })
keywordHandler:addKeyword({ "people" }, StdModule.say, { npcHandler = npcHandler, text = "The people of Tibia are sheep, so be smart and strong enough to become their wolf." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "This puny king is no threat for our master's plans." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, text = "They are a challenge to sift the chaff from the wheat." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Aren't we all on a quest for survival and supremacy?" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Aren't we all on a quest for survival and supremacy?" })
keywordHandler:addKeyword({ "survival" }, StdModule.say, { npcHandler = npcHandler, text = "Aren't we all on a quest for survival and supremacy?" })
keywordHandler:addKeyword({ "supremacy" }, StdModule.say, { npcHandler = npcHandler, text = "Aren't we all on a quest for survival and supremacy?" })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, text = "Life is an eternal fight!" })
keywordHandler:addKeyword({ "slay" }, StdModule.say, { npcHandler = npcHandler, text = "The weak have to be slain by the strong!" })
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "Your wounds are your problem, not mine." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "If you cant help yourself you are not worth of my assistance." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "He is one of Zathroth's strongest followers and wields special powers, given to him by the dark one." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Who cares?" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "It's existence is just a lie to inspire hope and bravery in the hearts of the followers of good." })
keywordHandler:addKeyword({ "fardos" }, StdModule.say, { npcHandler = npcHandler, text = "Fardos is the creator. He is a helpless watcher whose 'creation' is far more then he bargained for." })
keywordHandler:addKeyword({ "uman" }, StdModule.say, { npcHandler = npcHandler, text = "Uman is a jealous keeper of magic. He gives only little knowledge to the mortals." })
keywordHandler:addKeyword({ "suon" }, StdModule.say, { npcHandler = npcHandler, text = "Suon is one of the suns of our world. He gives his light mindlessly to the weak and the strong alike." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "Crunor is a plantgod ... and plants exist to be stomped over." })
keywordHandler:addKeyword({ "nornur" }, StdModule.say, { npcHandler = npcHandler, text = "Nornur fancies himself as god of fate without even understanding the ways of fate at all." })
keywordHandler:addKeyword({ "bastesh" }, StdModule.say, { npcHandler = npcHandler, text = "Bastesh is so afraid that she hides in the depth of the seas." })
keywordHandler:addKeyword({ "kirok" }, StdModule.say, { npcHandler = npcHandler, text = "Kirok, the mad one, is the patron of scientists and jesters, more a nuisance than a god." })
keywordHandler:addKeyword({ "toth" }, StdModule.say, { npcHandler = npcHandler, text = "Toth is just the undertaker for the other 'gods of good'." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, text = "Banor isn't a god at all, but one of their tools. It is stupidity to worship a tool, isn't it?" })
keywordHandler:addKeyword({ "tibiasula" }, StdModule.say, { npcHandler = npcHandler, text = "Zathroth took her life, recoginzig it was necessary for the process of creation." })
keywordHandler:addKeyword({ "sula" }, StdModule.say, { npcHandler = npcHandler, text = "Sula is just the mindless elemental power of water." })
keywordHandler:addKeyword({ "air" }, StdModule.say, { npcHandler = npcHandler, text = "Air is is just a mindless elemental force." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "Fire is is just a mindless elemental force." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, text = "Zathroth represents the true and unbound power of magic. He is the keeper of great secrets." })
keywordHandler:addKeyword({ "fafnar" }, StdModule.say, { npcHandler = npcHandler, text = "Fafnar is the power of the sun. She burns the weak to ashes." })
keywordHandler:addKeyword({ "brog" }, StdModule.say, { npcHandler = npcHandler, text = "Brog, the raging one, the great destroyer, the berserk of darkness ... call him how you like, but fear his awesome power." })
keywordHandler:addKeyword({ "urgith" }, StdModule.say, { npcHandler = npcHandler, text = "Urgith is the master of the undead. The bonemaster also takes care of the damned souls." })
keywordHandler:addKeyword({ "archdemons" }, StdModule.say, { npcHandler = npcHandler, text = "The demons are powerful followers of Zathroth. Their leaders are known as the ruthless seven." })
keywordHandler:addKeyword({ "ruthless seven" }, StdModule.say, { npcHandler = npcHandler, text = "Infernatil, Pumin, Verminor, Tafariel, Apocalypse, Bazir and Ashfalor." })
keywordHandler:addKeyword({ "tafariel" }, StdModule.say, { npcHandler = npcHandler, text = "She is the mistress of the damned! Rewarding or torturing, it is the same for her victims!" })
keywordHandler:addKeyword({ "apocalypse" }, StdModule.say, { npcHandler = npcHandler, text = "It is said even speaking its TRUE name will bring total destruction to you!" })
keywordHandler:addKeyword({ "pumin" }, StdModule.say, { npcHandler = npcHandler, text = "He is the lord of despair." })
keywordHandler:addKeyword({ "infernatil" }, StdModule.say, { npcHandler = npcHandler, text = "The incendiary of hell." })
keywordHandler:addKeyword({ "bazir" }, StdModule.say, { npcHandler = npcHandler, text = "He is the great deciver, the lord of lies." })
keywordHandler:addKeyword({ "verminor" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, the plaguelord." })
keywordHandler:addKeyword({ "ashfalor" }, StdModule.say, { npcHandler = npcHandler, text = "The right hand of Urgith. The general of the undead hordes." })
keywordHandler:addKeyword({ "pits of inferno" }, StdModule.say, { npcHandler = npcHandler, text = "After the ruthless seven conquered it, it's again a holy place for the followers of the dark path." })
keywordHandler:addKeyword({ "goshnar" }, StdModule.say, { npcHandler = npcHandler, text = "The necromant king was only defeated by the nightmare knights due to a bad twist of fate." })

npcHandler:setMessage(MESSAGE_GREET, "What is it that you {want}, |PLAYERNAME|?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Bye.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
