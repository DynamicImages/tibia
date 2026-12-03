local internalNpcName = "Norf"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 57,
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

-- Spiritual Shielding
local blessKeyword = keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "Here in the whiteflower temple you may receive the blessing of {spiritual} shielding. But we must ask of you to sacrifice |BLESSCOST| gold. Are you still interested?" })
blessKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = "So receive the shielding of your spirit, pilgrim.", cost = "|BLESSCOST|", bless = 5 })
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok. Suits me.", reset = true })
-- Pilgrimage of Ashes (8.50): mission path, 1000 gp while on pilgrimage.
-- Transcript: TibiaWiki Pilgrimage of Ashes Quest/Spoiler (read 2026-11-12).
-- Offer fires only while on pilgrimage (storage 42511 == 1) and without
-- the blessing; the yes-child grants via StdModule.bless at the flat
-- pilgrimage price and marks the next sacred place on the player's map.
local pilgrimageKeyword = keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "So you were sent on the {pilgrimage} of ashes... I see. Here in the whiteflower temple you may receive the blessing of {spiritual} shielding. But I still must ask of you to sacrifice 1000 gold. Are you still interested?" }, function(player)
	return player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 and not player:hasBlessing(5)
end)
pilgrimageKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = { "So receive the shielding of your spirit, pilgrim. This is the first of five available {blessings}. Let me tell you where you will find the second sacred place: ...", "North of Carlin lies a great stone circle. To the right of that, the druid Humphrey will provide you with the {embrace} of Tibia. I also mark the spot on your map. Good luck on your {pilgrimage}." }, cost = 1000, bless = 5, mark = { position = Position(32358, 31687, 6), id = MAPMARK_STAR, description = "Stone Circle" } })
pilgrimageKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok. Suits me.", reset = true })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You have already received the blessing of {spiritual} shielding." }, function(player)
	return player:hasBlessing(5)
end)
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Speak with a city guide to begin the {pilgrimage} of ashes." })
keywordHandler:addAliasKeyword({ "shield" })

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
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." })

-- Basic
keywordHandler:addKeyword({ "pilgrimage" }, StdModule.say, { npcHandler = npcHandler, text = "Whenever you receive a lethal wound, your vital force is damaged and there is a chance that you lose some of your equipment. With every single of the five {blessings} you have, this damage and chance of loss will be reduced." })
keywordHandler:addKeyword({ "blessings" }, StdModule.say, { npcHandler = npcHandler, text = "There are five {blessings} available in five sacred places: the {spiritual} shielding, the {spark} of the {phoenix}, the {embrace} of Tibia, the {fire} of the {suns} and the {wisdom} of {solitude}. Additionally, you can receive the {twist of fate} here." })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the druids north of Carlin have provided you with the {Embrace} of Tibia." }, function(player)
	return player:hasBlessing(6)
end)
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "I can see you received the blessing of the two {suns} in the suntower near Ab'Dendriel." }, function(player)
	return player:hasBlessing(4)
end)
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the {spark} of the {phoenix} already was given to you by the dwarven priests of earth and {fire} in Kazordoon." }, function(player)
	return player:hasBlessing(3)
end)
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense you already talked to the hermit Eremo on the isle of Cormaya and received this blessing." }, function(player)
	return player:hasBlessing(2)
end)
keywordHandler:addAliasKeyword({ "wisdom" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "The druids north of Carlin will provide you with the {embrace} of Tibia." })
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of the two {suns} in the suntower near Ab'Dendriel." })
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {spark} of the {phoenix} is given by the dwarven priests of earth and {fire} in Kazordoon." })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." })
keywordHandler:addAliasKeyword({ "wisdom" })


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am here to provide one of the five {blessings}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Norf." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "Now, it is |{TIME}|. Ask Gorn for a watch, if you need one." })
npcHandler:setMessage(MESSAGE_GREET, "Welcome, pilgrim. How may I {help} you? Are you in need of {healing}?")

npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Remember: If you are heavily wounded or poisoned, I will {heal} you.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
