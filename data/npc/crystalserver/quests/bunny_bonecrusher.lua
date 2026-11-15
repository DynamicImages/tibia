local internalNpcName = "Bunny Bonecrusher"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 139,
	lookHead = 96,
	lookBody = 0,
	lookLegs = 79,
	lookFeet = 115,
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

-- General behaviour (ported from the legacy script): insult/corruption fire (1 tick).
local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(1, 2000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	-- Check if NPC can interact with the creature
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	-- General behaviour (ported from the legacy script): forms of address, the corruption test, the insult reaction.
	if MsgContains(message, "hi") or MsgContains(message, "hello") then
		npcHandler:say("Address me properly " .. player:getName() .. "!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "hail") or MsgContains(message, "salutations") then
		npcHandler:say("Address me with my title, commoner " .. player:getName() .. "!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "sell") then
		npcHandler:say("Are you suggesting I am corruptible?", npc, creature)
		npcHandler:setTopic(playerId, 10)
	elseif npcHandler:getTopic(playerId) == 10 then
		if MsgContains(message, "yes") then
			npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
			player:addCondition(condition)
			npcHandler:say("Take this!", npc, creature)
		else
			npcHandler:say("You should be careful with your words!", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic", "retard", "sucker", "shut up", "ugly", "smell", "blow", "cock", "dick", "pussy", "vagina", "bitch", "nigger" }, message) then
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addCondition(condition)
		npcHandler:say("Take this!", npc, creature)
	end

	-- Check if the message contains "mission"
	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) < 1 then
			npcHandler:say({
				"Normally we don't assign missions to civilians - and particularly to MALE civilians - but in this case I think we can make an exception. ...",
				"I need a courier to deliver a parcel to the watchtower in Femor Hills. You think you can handle that??",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) == 4 then
			npcHandler:say("Alright, you delivered the parcel. So what is the password Thanita told you?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "yes") then
		npcHandler:say("I am not sure if I should be glad now or not but anyway ... you will get a password so I will know if you just threw it away or actually delivered it. Here is the parcel. See you ....or not.", npc, creature)
		player:addItem(140, 1)
		player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 1)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 and MsgContains(message, "password*") then
		npcHandler:say("That's right. Here is your reward some elementary arrows. You did pretty well on your mission!", npc, creature)
		player:addItem(762, 50)
		player:addItem(774, 50)
		player:addItem(763, 50)
		player:addItem(761, 50)
		player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 5)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

local function generalGreetCallback(npc, creature, message)
	return true
end

keywordHandler:addCustomGreetKeyword({ "hail general", "salutations general" }, generalGreetCallback, { npcHandler = npcHandler })
keywordHandler:addKeyword({ "how", "are", "you" }, StdModule.say, { npcHandler = npcHandler, text = "We are in constant training and in perfect health." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the general of the {queen}'s {army}. I don't have time to explain this concept to you." })
keywordHandler:addKeyword({ "bonecrusher" }, StdModule.say, { npcHandler = npcHandler, text = "Our {family} has been serving the Carlin {army} since countless generations!" })
keywordHandler:addKeyword({ "sister" }, StdModule.say, { npcHandler = npcHandler, text = "Our {family} has been serving the Carlin {army} since countless generations!" })
keywordHandler:addKeyword({ "family" }, StdModule.say, { npcHandler = npcHandler, text = "She is one of my beloved {sisters} and serves Carlin as a town {guard}." })
keywordHandler:addKeyword({ "queen" }, StdModule.say, { npcHandler = npcHandler, text = "HAIL TO {QUEEN} ELOISE, OUR NOBLE {LEADER}!" })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, text = "{Queen} Eloise is a fine {leader} for our fair town, indeed!" })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, text = "The {army} protects the defenceless males of our {city}. Our elite forces are the {Green Ferrets}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "Our {city} blends in with the nature surrounding it. Our {druids} take care of that." })
keywordHandler:addKeyword({ "druids" }, StdModule.say, { npcHandler = npcHandler, text = "They are our main magic support and play a major role in our battle {tactics}." })
keywordHandler:addKeyword({ "tactics" }, StdModule.say, { npcHandler = npcHandler, text = "Our tactic is to {kiss}." })
keywordHandler:addKeyword({ "kiss" }, StdModule.say, { npcHandler = npcHandler, text = "K.I.S.S.! Keep It Simple, Stupid! Complicated {tactics} are too easy to be crushed by a twist of fate." })
keywordHandler:addKeyword({ "green ferrets" }, StdModule.say, { npcHandler = npcHandler, text = "Our elite forces are trained by rangers and {druids}. In the woods they come a close second to elves." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, text = "{Join} what?" })
keywordHandler:addKeyword({ "join army" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, we don't recruit foreigners. Maybe you can {join} if you prove yourself in a mission for the {queen}." })


-- Ported from the legacy (Jiddo 7.7) script: legacy-only dialogue keywords
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Cornelia} forges the {armor} necessary for our troops." })
keywordHandler:addKeyword({ "bambi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of my beloved {sisters} and serves Carlin as a town {guard}." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the idol for all fighting women and a reminder of what a man could become, if he could jump over his own shadow!" })
keywordHandler:addKeyword({ "barbara" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of our {Green Ferrets} and one of the {queen}'s bodyguards." })
keywordHandler:addKeyword({ "bloodblade" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Old man. I can't tell what's worse for the shape of {Thais}' {army}." })
keywordHandler:addKeyword({ "blossom" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of my beloved {sisters} and serves Carlin as a town {guard}." })
keywordHandler:addKeyword({ "busty" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of my beloved {sisters} and serves Carlin as a town {guard}." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {castle} is not meant for defence but as a residence for the royal {family}." })
keywordHandler:addKeyword({ "cemetary" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah! Just men's tales! Who believes in such bullshit? Perhaps we should put some men there over night and see what happens. Hehehe!" })
keywordHandler:addKeyword({ "cornelia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Cornelia} forges the {armor} necessary for our troops." })
keywordHandler:addKeyword({ "crypt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah! Just men's tales! Who believes in such bullshit? Perhaps we should put some men there over night and see what happens. Hehehe!" })
keywordHandler:addKeyword({ "dogs of war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are a men's club, mainly concerned about bragging and drinking alcohol." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are our main magic support and play a major role in our battletactics." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am sure only a woman could muster the courage and strength to wield this {weapon} of myth." })
keywordHandler:addKeyword({ "fenbala" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is one of our {Green Ferrets} and one of the {queen}'s bodyguards." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Believe it or not. I killed him two times with my own bow, but some unholy forces rise him again and again." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I whorship {Banor}, the first warrior!" })
keywordHandler:addKeyword({ "graveyard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah! Just men's tales! Who believes in such bullshit? Perhaps we should put some men there over night and see what happens. Hehehe!" })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {army} protects the defenceless males of our {city}. Our elite forces are the {Green Ferrets}." })
keywordHandler:addKeyword({ "knights of noodles" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are rumoured to be skilled fighters. Then again, in the land of the blind..." })
keywordHandler:addKeyword({ "legola" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a distant cousin of mine and my {sisters}." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We cleared the woods around Carlin from most of them. But lately more and more showed up again." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {reports} are only for internal use." })
keywordHandler:addKeyword({ "report" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {reports} are only for internal use." })
keywordHandler:addKeyword({ "rowenna" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Rowenna} is responsible for our troops' supply with {weapons}." })
keywordHandler:addKeyword({ "subject" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our citizens have the luck to live under the wise rule of our beloved {queen}!" })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's just a rotten hideout for drunks and men too lazy to do some serious work." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Rowenna} is responsible for our troops' supply with {weapons}." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't mention the dark one in the {city} of life!" })
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Address me properly |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "LONG LIVE THE {QUEEN}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE {QUEEN}!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
