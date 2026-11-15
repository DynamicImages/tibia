local internalNpcName = "Guard Inurta"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 1199,
	lookHead = 114,
	lookBody = 29,
	lookLegs = 68,
	lookFeet = 78,
	lookAddons = 2,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "{Suon}'s and {Bastesh}'s blessings! Welcome to {Issavi}, traveller.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May {Suon} and {Bastesh} {guard} your ways!")
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, text = "I am always ready to protect the Golden {City}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Inurta." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a member of the {Sapphire Blade} and thus a protector of the people of {Kilmaresh}." })
keywordHandler:addKeyword({ "lion" }, StdModule.say, { npcHandler = npcHandler, text = "This is my loyal companion." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, text = "This information is confidential." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, text = "Go to the market place in the middle of the {city}." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, text = "Go to the market place in the middle of the {city}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "The {Fafnar} cultists cause a lot of trouble these days." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The {Fafnar} cultists live and act in secret but they try to exert their influence wherever possible. This can happen by violence or by intrigue. ...",
		"Sometimes they raid the {city} and surrounding villages, sometimes they try to influence powerful people here in {Issavi}. The {cult} consists of two major groups: the Burning {Gladiators} and the Priestesses of the Wild Sun.",
	},
})
keywordHandler:addKeyword({ "suon" }, StdModule.say, { npcHandler = npcHandler, text = "He is the Sun God, we also call him the Benevolent Sun." })
keywordHandler:addKeyword({ "fafnar" }, StdModule.say, { npcHandler = npcHandler, text = "I really don't think I should talk about the Feared One." })
keywordHandler:addKeyword({ "bastesh" }, StdModule.say, { npcHandler = npcHandler, text = "She is the Goddess of the Sea, we also call her the Keeper of Wisdom." })
keywordHandler:addKeyword({ "empress" }, StdModule.say, { npcHandler = npcHandler, text = "The Sphinx {Empress} is ruling {Kilmaresh} wisely and benevolently. She resides in the palace of {Issavi}." })
keywordHandler:addKeyword({ "thief" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"I don't want to blame someone without evidence. But this ape, {Moe}, seems to be quite suspicious. {Ramina} told me that he steals food. Well, according to {Kilmaresh}'s laws that's not considered a crime. ...",
		"Yet, I can't help but wonder: If he steals food at the tavern, what else might he steal?",
	},
})
keywordHandler:addKeyword({ "moe" }, StdModule.say, { npcHandler = npcHandler, text = "He's a sibang who often visits our local tavern. {Ramina} doesn't seem to be happy about him." })
keywordHandler:addKeyword({ "ramina" }, StdModule.say, { npcHandler = npcHandler, text = "She's running {Issavi}'s tavern. I encourage you to go for a meal there. {Ramina} serves delicious menus." })
keywordHandler:addKeyword({ "neferi" }, StdModule.say, { npcHandler = npcHandler, text = "She works as a scribe in the library, but we have good reason to believe that she is secretly working as a spy for the {Fafnar} cultists." })
keywordHandler:addKeyword({ "hetai" }, StdModule.say, { npcHandler = npcHandler, text = "This woman is a known {Priestess} of the Wild Sun. She is really dangerous! Should you ever find her and be strong enough, bring her here dead or alive!" })
keywordHandler:addKeyword({ "priestess" }, StdModule.say, { npcHandler = npcHandler, text = "Those priestesses serve {Fafnar} with great devotion. Other than the Burning {Gladiators} they seek to restore {Fafnar}'s worship by intrigues and scheming rather than brute force." })
keywordHandler:addKeyword({ "gladiators" }, StdModule.say, { npcHandler = npcHandler, text = "The Burning {Gladiators} are fierce warriors who seek to enforce {Fafnar}'s will with a vengeance. If necessary they also protect the Priestesses of the Wild Sun on their rather subtle missions." })
keywordHandler:addKeyword({ "issavi" }, StdModule.say, { npcHandler = npcHandler, text = "{Issavi} is the capital of {Kilmaresh}, also called the Golden {City}. This {city} has a motto: An open gate for those of peace. This means, anyone is welcome here as long as they respect our laws, be it humans, elves, minotaurs or even a medusa." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "{Issavi} is the capital of {Kilmaresh}, also called the Golden {City}. This {city} has a motto: An open gate for those of peace. This means, anyone is welcome here as long as they respect our laws, be it humans, elves, minotaurs or even a medusa." })
keywordHandler:addKeyword({ "kilmaresh" }, StdModule.say, { npcHandler = npcHandler, text = "This is the continent you are currently visiting. You will find vast, dry steppes here as well as high mountains, the river Nykri and the big {city} {Issavi}." })
keywordHandler:addKeyword({ "sapphire blade" }, StdModule.say, { npcHandler = npcHandler, text = "We are a group of elite warriors. All of us carry blades made of a blue metal called {tagralt}. It is our holy duty to protect the {city} {Issavi} and all of {Kilmaresh}." })
keywordHandler:addKeyword({ "tagralt" }, StdModule.say, { npcHandler = npcHandler, text = "In the steppes of {Kilmaresh}, there are many rock formations, interveined with blue ore. This ore can be magically crafted into a rare and precious metal. The members of my order, the {Sapphire Blade}, use this metal for their swords." })
keywordHandler:addKeyword({ "sheep" }, StdModule.say, { npcHandler = npcHandler, text = "{Sheep} are very important for the Kilmareshian people as they provide meat, milk and wool. It is forbidden to kill a {sheep} and the penalty for doing so is a considerable fine. The same applies to hunting dogs and hunting birds." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
