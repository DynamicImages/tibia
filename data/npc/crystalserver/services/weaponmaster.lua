-- Weaponmaster -- s2ward transcript port (Isle_of_Destiny/Weaponmaster.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- NO transcript greet wired: hi #1 is pre-weapon state, hi #2 is post-weapon state (engine default greet applies; OPEN). Weapon descriptions are dialogue text, wired flat.
-- The 'yes' weapon grant is NOT wired: context-gated AND an item grant (no items from transcripts; OPEN). Transcript speaker typo 'Weaponmasterr:' on the yes line is recorded in the spec, not wired. See npc-leak-program/specs/s2ward/weaponmaster.md.
local internalNpcName = "Weaponmaster"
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

keywordHandler:addKeyword({ "choice" }, StdModule.say, { npcHandler = npcHandler, text = "You can choose a {daramian mace}, a {steel axe} or a {jagged sword}!" })
keywordHandler:addKeyword({ "daramian mace" }, StdModule.say, { npcHandler = npcHandler, text = {
		"The first rule of club fighting is: you do not talk about club fighting! But let us ignore this rule for a moment. ...",
		"The {daramian mace} is obviously used in the mace fighting style. Maces tend to be a bit more defensive then other weapon category. ...",
		"This becomes especially interesting when using two handed weapons without the protection of a shield. So shall the {daramian mace} become your weapon of {choice}?",
	} })
keywordHandler:addKeyword({ "steel axe" }, StdModule.say, { npcHandler = npcHandler, text = "The {steel axe} suits the style of axe fighters well. Axes tend to be better for attacking then for defense, which becomes most important while using two handed weapons. Do you really want to choose the {steel axe} as your weapon?" })
keywordHandler:addKeyword({ "jagged sword" }, StdModule.say, { npcHandler = npcHandler, text = {
		"Sword fighting is a balanced style, not giving up attack power for defense or the other way round. Swords are not as damaging as comparable axes or defensive as comparable maces but does neither share their weaknesses. ...",
		"Do you want to take the {jagged sword} as your first weapon?",
	} })

npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell then, adventurer!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I have already heard about you! As our newest member you are eligible to be granted a weapon of your {choice}!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
