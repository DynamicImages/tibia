local internalNpcName = "Faluae"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 62,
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

local node1 = keywordHandler:addKeyword({ "great light" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to learn {great light} magic {spell} for 500 gold?" })
node1:addChildKeyword({ "yes" }, StdModule.learnSpell, { npcHandler = npcHandler, premium = false, spellName = "great light", vocation = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }, price = 500, level = 13 })
node1:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Dark places can be treacherous without proper {light}.", reset = true })

local node2 = keywordHandler:addKeyword({ "find fiend" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to learn {find fiend} magic {spell} for 1000 gold?" })
node2:addChildKeyword({ "yes" }, StdModule.learnSpell, { npcHandler = npcHandler, premium = false, spellName = "find fiend", vocation = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }, price = 1000, level = 25 })
node2:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Demons and other fiends are best hunted with this {spell}.", reset = true })

local node3 = keywordHandler:addKeyword({ "find person" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to learn {find person} magic {spell} for 80 gold?" })
node3:addChildKeyword({ "yes" }, StdModule.learnSpell, { npcHandler = npcHandler, premium = false, spellName = "find person", vocation = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }, price = 80, level = 8 })
node3:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Finding friends or enemies can be useful.", reset = true })

local node4 = keywordHandler:addKeyword({ "food" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to learn {food} magic {spell} for 300 gold?" })
node4:addChildKeyword({ "yes" }, StdModule.learnSpell, { npcHandler = npcHandler, premium = false, spellName = "food", vocation = { 2, 6 }, price = 300, level = 14 })
node4:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Create nourishment from nature.", reset = true })

local node5 = keywordHandler:addKeyword({ "light" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Would you like to learn {light} magic {spell} for free?" })
node5:addChildKeyword({ "yes" }, StdModule.learnSpell, { npcHandler = npcHandler, premium = false, spellName = "light", vocation = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }, price = 0, level = 8 })
node5:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You will need {light} to explore dark places.", reset = true })

keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I can teach you {support} {spells}. What kind of {spell} do you wish to learn? I can also tell you which {spells} are available at your {level}.",
})

keywordHandler:addKeyword({ "support" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = "My {support} {spells} are: {Find Fiend}, {Find Person}, {Food}, {Great Light} and {Light}.",
})

local nodeLevels = keywordHandler:addKeyword({ "level" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = "I have {spells} for {level} {8}, {13}, {14} and {25}.",
})

nodeLevels:addChildKeyword({ "25" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "For {level} 25 I have {Find Fiend} for 1000 gold." })
nodeLevels:addChildKeyword({ "14" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "For {level} 14 I have {Food} for 300 gold." })
nodeLevels:addChildKeyword({ "13" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "For {level} 13 I have {Great Light} for 500 gold." })
nodeLevels:addChildKeyword({ "8" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "For {level} 8 I have {Find Person} for 80 gold and {Light} for free." })

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am the spokesperson of the {Deraisim} caste." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am known as Faluae Ethrathil." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I don't know." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "For a {human} city {Carlin} is not that bad. Its still a scar in the natural enviroment of course." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Thais} is fa away and that is a good thing." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't appreciate that my people buy that much {human} wares but there is little I can do about it." })
keywordHandler:addKeyword({ "roderick" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the thaian ambassador." })
keywordHandler:addKeyword({ "olrik" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the assistant of the thaian ambassador." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know nothing about {kings}." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {elves} are split in three castes: the {Deraisim}, the {Kuridai}, and the {Cenath}." })
keywordHandler:addKeyword({ "dwarf" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Funny little people sometimes. But their tunnels are harmful to the enviroment." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't like their stone cities and their stench." })
keywordHandler:addKeyword({ "troll" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I still can't stand the thought of the {Kuridai} keeping these disgusting creatures in our settlement." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't understand what you mean." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They think they are so wise but they lost the ability to adore the simple things." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are paranoid, what makes them so aggressive." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We only stay here to keep our people together. We hunt for them, provide them with {food}, and scout the area." })
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our lost brothers and sisters. Oh, we miss them so much." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can only hope they will return one day." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hope this fallen servant of evil will never find us." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I praise the Great Tree and Mother Earth, who gave birth to all life, and {Nera}, the celestial paladin." })
keywordHandler:addKeyword({ "nera" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The lady of spring, helper of {Crunor} and Earth itself." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What is that?" })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, the only {news} I have concern the growth of plants and the coming and going of animal herds." })
keywordHandler:addKeyword({ "wand" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm sorry, I don't have any left. but think the magic shop got some." })
-- First-rod present (leak faluae.npc, GT verbatim): grant snakebite rod
-- (3066) when the player carries none; otherwise keep the old refusal.
local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "rod") then
		local player = Player(creature)
		if player:getItemCount(3066) == 0 then
			player:addItem(3066, 1)
			npcHandler:say("Oh, you did not purchase your first magical rod yet? Please take this little present from me as your magic teacher!", npc, creature)
		else
			npcHandler:say("I'm sorry, I don't have any left. but think the magic shop got some.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Druids} are very close to {Crunor}." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are so ... destructive." })
keywordHandler:addKeyword({ "spellbook" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorry, I have none on me." })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I could teach you the {spells} of '{Light}', '{Great Light}', 'Create {Food}', and '{Find Person}'." })

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Goodbye, |PLAYERNAME|." })

npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
