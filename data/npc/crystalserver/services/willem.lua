-- Willem -- s2ward transcript port (Isle_of_Destiny/Willem.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- 'apple' text is wired as dialogue; the apple-giving exchange (yes flow, item) is NOT wired: context-gated AND an item action (OPEN). Flat 'yes'/'no' are not wired (multiple conflicting yes/no texts). See npc-leak-program/specs/s2ward/willem.md.
local internalNpcName = "Willem"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Be the hunter! Be a {paladin}!" },
	{ text = "{Paladins} do it with their eyes closed!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am {Willem}, prentice {paladin} to the honourable {Narai}." })
keywordHandler:addKeyword({ "willem" }, StdModule.say, { npcHandler = npcHandler, text = "Yes? You have something to tell me? Or an {apple}?" })
keywordHandler:addKeyword({ "apple" }, StdModule.say, { npcHandler = npcHandler, text = {
		"I love {apples}! An {apple} a day keeps the doctor away. ...",
		"Of course, a {bow} and some arrows will keep him at a safe distance as well. Ahem. ...",
		"Do you have an {apple} with you?",
	} })
keywordHandler:addKeyword({ "bow" }, StdModule.say, { npcHandler = npcHandler, text = {
		"My favourite weapon. Unsurpassed in grace and beauty! ...",
		"Spears and throwing stars are quite practical for hunting too, though. If you want to learn how to fight like a {paladin}, visit {Shanoya}. Second tent to the right, you can't miss it.",
	} })
keywordHandler:addKeyword({ "shanoya" }, StdModule.say, { npcHandler = npcHandler, text = "She is top of our class and our combat trainer. Formidable with the spear! You should see her. A true huntress." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, text = {
		"She is the {paladin} vocation trainer on the Island of Destiny. ...",
		"Talk to her after the festival if you want to become a {paladin}, too!",
	} })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "The noblest of vocations. Roam the forests as a {ranger}! Hunt with the {hunters}! Slay {unholy} beasts!" })
keywordHandler:addKeyword({ "ranger" }, StdModule.say, { npcHandler = npcHandler, text = "A {paladin} rank. Sneak gracefully through the forests of Tibia and shoot clumsy monsters with your {bow} from afar!" })
keywordHandler:addKeyword({ "hunters" }, StdModule.say, { npcHandler = npcHandler, text = "A {paladin} rank. Sneak gracefully through the forests of Tibia and shoot clumsy monsters with your {bow} from afar!" })
keywordHandler:addKeyword({ "unholy" }, StdModule.say, { npcHandler = npcHandler, text = "Undead creatures like mummies, ghouls or vampires. We {paladins} slay them with our unique gift of holy {magic}. But our primary weapon to hunt monsters is the {bow} or spear." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, text = "We {paladins} exclusively use holy {magic}, to slay undead and {unholy} creatures. Sorcerers and druids use the other forms of {magic}." })

npcHandler:setMessage(MESSAGE_GREET, "Hi there! You don't have an {apple}, by any chance?")

npcHandler:setMessage(MESSAGE_FAREWELL, "Godspeed, and may we meet again as fellow {rangers}!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
