local internalNpcName = "Isimov"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 116,
	lookBody = 38,
	lookLegs = 19,
	lookFeet = 95,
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

-- Twist of Fate
local blessKeyword = keywordHandler:addKeyword({ "twist of fate" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"This is a special blessing I can bestow upon you once you have obtained at least one of the other {blessings} and which functions a bit differently. ...",
		"It only works when you're killed by other adventurers, which means that at least half of the damage leading to your death was caused by others, not by {monsters} or the environment. ...",
		"The {twist of fate} will not reduce the death penalty like the other {blessings}, but instead prevent you from losing your other {blessings} as well as the amulet of loss, should you wear one. It costs the same as the other {blessings}. ...",
		"Would you like to receive that protection for a sacrifice of |PVPBLESSCOST| {gold}, child?",
	},
})
blessKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = "So receive the protection of the {twist of fate}, pilgrim.", cost = "|PVPBLESSCOST|", bless = 1 })
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Fine. You are free to decline my offer.", reset = true })

-- Adventurer Stone
keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Keep your adventurer's stone well." }, function(player)
	return player:getItemById(16277, true)
end)

local stoneKeyword = keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, you want to replace your adventurer's stone for free?" }, function(player)
	return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Isimov) ~= 1
end)
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are. Take care.", reset = true }, nil, function(player)
	player:addItem(16277, 1)
	player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Isimov, 1)
end)
stoneKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "No problem.", reset = true })

local stoneKeyword = keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, you want to replace your adventurer's stone for 30 {gold}?" })
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are. Take care.", reset = true }, function(player)
	return player:getMoney() + player:getBankBalance() >= 30
end, function(player)
	if player:removeMoneyBank(30) then
		player:addItem(16277, 1)
	end
end)
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, you don't have enough {money}.", reset = true })
stoneKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "No problem.", reset = true })

-- Wooden Stake
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "I think you have forgotten to bring your {stake}, kid." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 5 and player:getItemCount(5941) == 0
end)

local stakeKeyword = keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I was informed {what} to do. Are you prepared to receive my line of the prayer?" }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 5
end)
stakeKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "So receive my prayer: 'Unclean spirits shall be repelled'. Now, bring your {stake} to Amanda in Edron for the next line of the prayer. I will inform her {what} to do.", reset = true }, nil, function(player)
	player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 6)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
end)
stakeKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "I will wait for you.", reset = true })

keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "You should visit Amanda in Edron now, kid." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 6
end)
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "You already received my line of the prayer." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 6
end)
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "A blessed {stake}? That's a strange request. Maybe Quentin knows more, he is one of the oldest monks after all." })

-- Healing
local function addHealKeyword(text, condition, effect)
	keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = text }, function(player)
		return player:getCondition(condition) ~= nil
	end, function(player)
		player:removeCondition(condition)
		player:getPosition():sendMagicEffect(effect)
	end)
end

addHealKeyword("You are burning. Let me quench those flames.", CONDITION_FIRE, CONST_ME_MAGIC_GREEN)
addHealKeyword("You are poisoned. Let me soothe your pain.", CONDITION_POISON, CONST_ME_MAGIC_RED)
addHealKeyword("You are electrified, my child. Let me help you to stop trembling.", CONDITION_ENERGY, CONST_ME_MAGIC_GREEN)

keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You are hurt, my child. I will {heal} your wounds." }, function(player)
	return player:getHealth() < 40
end, function(player)
	local health = player:getHealth()
	if health < 40 then
		player:addHealth(40 - health)
	end
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
end)
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You aren't looking that bad. Sorry, I can't {help} you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." })

-- Basic
keywordHandler:addKeyword({ "pilgrimage" }, StdModule.say, { npcHandler = npcHandler, text = "Whenever you receive a lethal wound, your vital force is damaged and there is a chance that you lose some of your {equipment}. With every single of the five {blessings} you have, this damage and chance of loss will be reduced." })
keywordHandler:addKeyword({ "blessings" }, StdModule.say, { npcHandler = npcHandler, text = "There are five {blessings} available in five sacred places: the {spiritual} shielding, the {spark} of the {phoenix}, the {embrace} of {Tibia}, the {fire} of the {suns} and the {wisdom} of {solitude}. Additionally, you can receive the {twist of fate} here." })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "I see you received the {spiritual} shielding in the whiteflower temple south of Thais." }, function(player)
	return player:hasBlessing(5)
end)
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the druids north of Carlin have provided you with the {Embrace} of {Tibia}." }, function(player)
	return player:hasBlessing(6)
end)
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "I can see you received the blessing of the two {suns} in the suntower near Ab'Dendriel." }, function(player)
	return player:hasBlessing(4)
end)
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the {spark} of the {phoenix} already was given to you by the dwarven priests of {earth} and {fire} in {Kazordoon}." }, function(player)
	return player:hasBlessing(3)
end)
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense you already talked to the hermit Eremo on the isle of Cormaya and received this blessing." }, function(player)
	return player:hasBlessing(2)
end)
keywordHandler:addAliasKeyword({ "wisdom" })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of {spiritual} shielding in the whiteflower temple south of Thais." })
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "The druids north of Carlin will provide you with the {embrace} of {Tibia}." })
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of the two {suns} in the suntower near Ab'Dendriel." })
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {spark} of the {phoenix} is given by the dwarven priests of {earth} and {fire} in {Kazordoon}." })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." })
keywordHandler:addAliasKeyword({ "wisdom" })


-- Ported from the legacy (Jiddo 7.7) script: legacy-only dialogue keywords
keywordHandler:addKeyword({ "ancients" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The burial chamber of our ancestors. All of the firstborn of our race are there .. all but {Durin}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "<sigh> A bunch of kids playing war. May the elements {help} us." })
keywordHandler:addKeyword({ "bezil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bezil} and {Nezil} are typical profiteers. Fine {new} breed of dwarfs we raised, pah." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can become {citizen} of {Kazordoon} by the power of our ancestors." })
keywordHandler:addKeyword({ "duria" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Could become a great warrior one day. Still needs to learn so much." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ah yes, the first born. He became a higher entity to protect us. His mortal remains were buried at a remote spot where only pilgrims disturb their peace now and then." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Gives us food and shelter, quite useful isn't it?" })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bah, squirrels, hedgehogs, rabbits, {elves} ... who cares." })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {emperor} resides far above us in the upper caves. Sometimes I wonder if it's good that the {emperor} is that much away from the temples." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Go and buy some." })
keywordHandler:addKeyword({ "etzel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Etzel}, good {old} {Etzel}. I was his tutor long ago. Now he's running a guild ... they grow so fast ... so fast, jawoll." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ahhh! Whan I was a little dwarf I was on a {quest} to find it. I was almost literally digging up the ghostlands for it and now only one thing is sure: It must be elsewere, jawoll." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I have seen many of his type coming and going. He will fall and anotherone will take his place." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {life} ot a dwarf is an eternal struggle. It hardens us and makes us the fine race we are, jawoll." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Must admit there were worse {generals} in the years before, jawoll." })
keywordHandler:addKeyword({ "geomancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They whorship the elemental forces of {earth}." })
keywordHandler:addKeyword({ "uzgod" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Has hardly a beard and already forgotten the traditions of his ancestors. Modern techniques ... almost like one of these {technomancers}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} abandoned us, we abandoned the {gods}. That's it, no big deal I tell ya, jawoll." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Greed for {gold} could blind your sight for the important." })
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Never heared that word. {What}'s a {gregor}?" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Can't you kids do anything on your own?" })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A young and greedy race, though more noble. They remind me of {orcs} sometimes." })
keywordHandler:addKeyword({ "jimbin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Isn't that the kid that took over the Jolly Axeman tavern? Far too young for such a {job}, but did anyone ask me? No!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the master of the hall of the {ancients}." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The last haven for dwarfenkind. Our last hope for our survival." })
keywordHandler:addKeyword({ "keeper" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} abandoned us, we abandoned the {gods}. That's it, no big deal I tell ya, jawoll." })
keywordHandler:addKeyword({ "kroox" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{What} a hasty fellow. Can't be healthy to live in such a hurry, jawoll." })
keywordHandler:addKeyword({ "kruzak" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {emperor} resides far above us in the upper caves. Sometimes I wonder if it's good that the {emperor} is that much away from the temples." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Life} is easy to understand, you have birth, you have death. Simple stuff, even {elves} could grasp the concept." })
keywordHandler:addKeyword({ "maryza" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "How could she marry this {Jimbin}? I mean, they are kids! Know nothing about {life} and stuff. Couldn't they wait at least hundred years or so?" })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They leave us alone, we leave them alone, that's the way of our people." })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Greed for {gold} could blind your sight for the important." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only another nuisance." })
keywordHandler:addKeyword({ "motos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Must admit there were worse {generals} in the years before, jawoll." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is Isimov Dustbearer, Son of {Fire} and {Earth}, from the Molten Rock." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{News}? I heard there's a {new} {human} settlement in the south, called Thai...something." })
keywordHandler:addKeyword({ "nezil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bezil} and {Nezil} are typical profiteers. Fine {new} breed of dwarfs we raised, pah." })
keywordHandler:addKeyword({ "old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This mountain is as {old} as the world. The first dwarfs were born here." })
keywordHandler:addKeyword({ "orc" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The greenskins are after all of us. Beware! Beware!" })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't know much about this stuff. Find them in a soup sometimes." })
keywordHandler:addKeyword({ "pyromancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They whorship the elemental forces of {fire}." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are too young for {quests}, jawoll." })
keywordHandler:addKeyword({ "shepherd" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} abandoned us, we abandoned the {gods}. That's it, no big deal I tell ya, jawoll." })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are too young for {quests}, jawoll." })
keywordHandler:addKeyword({ "technomancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Strange, are they still around? Well, give them one or two hundred years and they are gone again, jawoll." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A world of dangers, a world of wonders." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think it's the fourth age of the yellow flame, isn't it?" })
keywordHandler:addKeyword({ "what" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You are too young for {quests}, jawoll." })
npcHandler:setMessage(MESSAGE_GREET, "Welcome, young |PLAYERNAME|! If you are heavily wounded or poisoned, I can {heal} you for free.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Remember: If you are heavily wounded or poisoned, I can {heal} you for free.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the {gods} bless you, |PLAYERNAME|!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
