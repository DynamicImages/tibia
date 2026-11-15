-- Shanoya -- s2ward transcript port (Isle_of_Destiny/Shanoya.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- Greet wired is the 'Hello again' repeat greet (hi #2); hi #1 (pre-Tylius state) and #3 (first-meeting intro ending 'Shall I go on? Yes?') are state-gated: OPEN.
-- 'again' is wired (self-contained tutorial repeat); flat 'yes'/'no' are NOT wired (context-gated after the hi #3 prompt: OPEN). See npc-leak-program/specs/s2ward/shanoya.md.
local internalNpcName = "Shanoya"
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
	{ text = "Master the bow to shoot an arrow in the knee!" },
	{ text = "Noble hunter, versatile adventurer - that's the {paladin}!" },
	{ text = "Want the best of all vocations? Become a {paladin}!" },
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name}? Shanoya Arktemis Pride McCoy. Shanoya for you." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Currently, teaching the basics of distance fighting to future {paladins} at this festival. Normally, I am a huntress and personal assistant to Lady {Narai}." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, text = "She is our benign mistress and the {paladin} vocation trainer on this island. A noble huntress of the wilds is Lady {Narai}, a trenchant ranger of the woods, an unrelenting destroyer of unholy creatures and the dreaded bane of the undead!" })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "True jacks of all trades, that's us! The happy medium between knight and mage, combining the best elements of all vocations, with better health and shielding than mages, and we can carry more. And we have holy magic to hunt down unholy creatures!" })
keywordHandler:addKeyword({ "again" }, StdModule.say, { npcHandler = npcHandler, text = {
		"You see, we {paladins} are the true distance fighter vocation. Nobody covers a long distance like we do! Spears, bow and arrow, throwing stars... you {name} it, we master it. ...",
		"See that chest there? Take some spears from it and aim at the party skeletons. If a spear breaks, you can get a new one from the chest every 60 seconds. ...",
		"Drag your spear to your weapon slot, right-click on a monster on the map or battle list, and choose 'attack'. If you mastered the principle, just go to the next tent while I - clean up the mess. <sigh>",
	} })

npcHandler:setMessage(MESSAGE_GREET, "Hello {again}. Spears are in the chest, you can open it every 60 seconds. Or do you want me to explain it all {again} to you?")

npcHandler:setMessage(MESSAGE_FAREWELL, "Good hunting!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
