local internalNpcName = "Harkath Bloodblade"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 76,
	lookBody = 38,
	lookLegs = 38,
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

-- Basic
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No {news} are good {news}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "HAIL TO {KING} TIBIANUS, OUR WISE {LEADER}!" })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{King} Tibianus III is our wise and just {leader}." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am in perfect condition, commoner." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It is my duty to lead the armed forces of our beloved {city} into battle against our {enemies}." })
keywordHandler:addKeyword({ "enemies" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Evil has many faces. The servants of evil cannot always be recognized as easily as {Ferumbras}, for instance." })
keywordHandler:addKeyword({ "enemy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Evil has many faces. The servants of evil cannot always be recognized as easily as {Ferumbras}, for instance." })
keywordHandler:addKeyword({ "battlegroup" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {battlegroups} are the '{dogs of war}', the 'red {guards}', and the 'silver {guards}'." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {castle} is prepared to withstand any direct assault." })
keywordHandler:addKeyword({ "subject" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We all live under the rule of our beloved {king}." })
keywordHandler:addKeyword({ "dogs of war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are our main {army}." })
keywordHandler:addKeyword({ "red guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are our special forces. Some serve as {city} {guards}, others as {secret police}." })
keywordHandler:addKeyword({ "secret police" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The branch of the {red guard} that serves as {secret police} is known as the {TBI}." })
keywordHandler:addKeyword({ "tbi" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The Tibian Bureau of Investigation. Kind of {secret police}. I don't bother much about such things, I prefer my fights eye to eye." })
keywordHandler:addKeyword({ "chester" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't know much about him. He is a very secretive person." })
keywordHandler:addKeyword({ "silver guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The best sorcerers, paladins, knights, and druids of our forces are chosen to serve as silver {guards}. They are the bodyguards of the {king}." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {army} protects our {city}. I divided it into three {battlegroups}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The rapid growth of the {city} makes it hard to patrol and vulnerable to attacks." })
keywordHandler:addKeyword({ "scum" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We will eliminate all resistance against law and order!" })
keywordHandler:addKeyword({ "stutch" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is one of our best men and serves in the {silver guard}." })
keywordHandler:addKeyword({ "harsky" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is one of our best men and serves in the {silver guard}." })
keywordHandler:addKeyword({ "bozo" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hardly know him." })
keywordHandler:addKeyword({ "sam" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sam} is responsible to supply our troops with {weapons} and {armor}." })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sam} is responsible to supply our troops with {weapons} and {armor}." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sam} is responsible to supply our troops with {weapons} and {armor}." })
keywordHandler:addKeyword({ "elane" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "AH! WHAT A WOMAN!" })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He was an adventurer once. He was a fine fighter but lacked the discipline to serve in our {army}." })
keywordHandler:addKeyword({ "benjamin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He was the {king}'s {general} before I was promoted. Poor guy, lost his mind in a battle against the evil {Ferumbras}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is allied with evil itself! Each time we kill him he returns to take revenge." })
keywordHandler:addKeyword({ "join army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, we don't recruit today. Perhaps you can {join} by doing a {quest} for the {king}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {army} protects our {city}. I divided it into three {battlegroups}." })
keywordHandler:addKeyword({ "join" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Join} what?" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the {king} calls for heroes. Keep eyes and ears open! I also heared Baxter has some work for young adventurers." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes the {king} calls for heroes. Keep eyes and ears open! I also heared Baxter has some work for young adventurers." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I whorship {Banor}, the first warrior!" })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the idol of all knights and paladins." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't mention the dark one!" })
keywordHandler:addKeyword({ "brog" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The orcs, trolls, and cyclopses sacrificed more than one of my men to {Brog}, the raging one." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They seldom dare to attack the {city} itself." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In the legends it is told, that this {weapon} made its wielder able to fight the mightiest demons hand to hand." })
keywordHandler:addKeyword({ "rebellion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask {Chester} of the T.B.I. about that." })

-- General behaviour (ported from the legacy script): insult/corruption fire (1 tick).
local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(1, 2000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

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
	elseif MsgContains(message, "job") then
		if player:getSex() == PLAYERSEX_MALE then
			npcHandler:say("I am the {general} of the {king}'s {army}.", npc, creature)
		else
			npcHandler:say("My Lady, I am the {general} of the {king}'s {army}.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "sell") then
		npcHandler:say("Are you suggesting I am corruptible?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 then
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
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

local function generalGreetCallback(npc, creature, message)
	return true
end

keywordHandler:addCustomGreetKeyword({ "hail general", "salutations general" }, generalGreetCallback, { npcHandler = npcHandler })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE {KING}!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
