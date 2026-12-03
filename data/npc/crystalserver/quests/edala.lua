local internalNpcName = "Edala"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 63,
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

local config = {
	[1] = "Ashari, |PLAYERNAME|. How... nice to see a human taking interest in a beautiful art such as music.",
	[2] = "Ashari, |PLAYERNAME|... that sound was.. interesting.",
	[3] = "Ashari, |PLAYERNAME|. You've made some... progress playing the lyre, haven't you..? I want to believe you have.",
	[4] = "|PLAYERNAME|. My regular visitor. I certainly... appreciate your efforts to entertain me, but let me assure you, I'm quite comfortable up here by myself. Alone. In silence.",
	[5] = "Ashari, |PLAYERNAME|. I'm starting to feel a little sorry... for your lyre. Being forced to produce such noise must be a tragic fate.",
	[6] = "|PLAYERNAME|! You're driving me insane! I beg you, take your lyre away from this sacred and peaceful place.",
	[7] = "|PLAYERNAME|! My ears! I'd prefer listening to drunken dwarves rambling all day to the sound of your lyre! Please, at least get it tuned. Here, you can have this elvish diapason.",
}

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	local lyreProgress = player:getStorageValue(Storage.Diapason.Lyre)
	local greetMessage = config[lyreProgress]
	if greetMessage and player:getStorageValue(Storage.Diapason.Edala) == 1 and player:getStorageValue(Storage.Diapason.EdalaTimer) < os.time() then
		player:setStorageValue(Storage.Diapason.Edala, 0)
		player:setStorageValue(Storage.Diapason.EdalaTimer, os.time() + 86400)
		if lyreProgress == 7 then
			player:setStorageValue(Storage.Diapason.Lyre, 8)
			player:addItem(12547, 1)
		end

		npcHandler:setMessage(MESSAGE_GREET, greetMessage)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Ashari, |PLAYERNAME|.")
	end
	return true
end

-- Fire of the Suns
local blessKeyword = keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "Would you like to receive that protection for a sacrifice of |BLESSCOST| gold, child?" })
blessKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = "So receive the {fire} of the {suns}, pilgrim.", cost = "|BLESSCOST|", bless = 4 })
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Fine. You are free to decline my offer.", reset = true })
-- Pilgrimage of Ashes (8.50): mission path, 1000 gp while on pilgrimage.
-- Transcript: TibiaWiki Pilgrimage of Ashes Quest/Spoiler (read 2026-11-12).
-- Offer fires only while on pilgrimage (storage 42511 == 1), with the
-- embrace already received and without the fire of the suns; the
-- yes-child grants via StdModule.bless at the flat pilgrimage price and
-- marks both Kazordoon temples on the player's map.
local pilgrimageKeyword = keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "By the {name} of {Priyla}, daughter of the stars, would you like to receive the {fire} of the {suns} for 1000 gold coins?" }, function(player)
	return player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 and player:hasBlessing(6) and not player:hasBlessing(4)
end)
pilgrimageKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = { "So kneel down and receive the warmth of sunfire, pilgrim. This is the third of five available {blessings}. Let me tell you where you will find the fourth sacred place: ...", "Travel to Kazordoon and find the dwarven temples of earth and {fire}, tended by the priests Pydar and Kawill. Both are needed to cast the {spark} of the {phoenix} on you, first earth, then {fire}. I mark both locations on your map. Safe {pilgrimage}!" }, cost = 1000, bless = 4, mark = { { position = Position(32643, 31969, 12), id = MAPMARK_STAR, description = "Earth Temple" }, { position = Position(32650, 31894, 11), id = MAPMARK_STAR, description = "Fire Temple" } } })
pilgrimageKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Fine. You are free to decline my offer.", reset = true })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You have already received the {fire} of the {suns}." }, function(player)
	return player:hasBlessing(4)
end)
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "If you are on the {pilgrimage} of ashes, you must first receive the {embrace} of Tibia from the druid Humphrey north of Carlin. Otherwise speak with a city guide to begin the {pilgrimage}." })
keywordHandler:addAliasKeyword({ "fire" })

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
keywordHandler:addKeyword({ "blessings" }, StdModule.say, { npcHandler = npcHandler, text = "There are five {blessings} available in five {sacred places}: the {spiritual} shielding, the {spark} of the {phoenix}, the {embrace} of Tibia, the {fire} of the {suns} and the {wisdom} of {solitude}. Additionally, you can receive the {twist of fate} here." })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "I see you received the {spiritual} shielding in the whiteflower temple south of Thais." }, function(player)
	return player:hasBlessing(5)
end)
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the druids north of Carlin have provided you with the {Embrace} of Tibia." }, function(player)
	return player:hasBlessing(6)
end)
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the {spark} of the {phoenix} already was given to you by the dwarven priests of earth and {fire} in Kazordoon." }, function(player)
	return player:hasBlessing(3)
end)
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense you already talked to the hermit Eremo on the isle of Cormaya and received this blessing." }, function(player)
	return player:hasBlessing(2)
end)
keywordHandler:addAliasKeyword({ "wisdom" })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of {spiritual} shielding in the whiteflower temple south of Thais." })
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "The druids north of Carlin will provide you with the {embrace} of Tibia." })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {spark} of the {phoenix} is given by the dwarven priests of earth and {fire} in Kazordoon." })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." })
keywordHandler:addAliasKeyword({ "wisdom" })

-- Lore lines moved out of greetCallback (they were re-registered on every
-- greet from inside the function body; now top-level, registered once).
keywordHandler:addKeyword({ "abdaisim" }, StdModule.say, { npcHandler = npcHandler, text = "I don't consider me a member of any caste, and I don't want to talk about this matter." })
keywordHandler:addKeyword({ "asha thrazi" }, StdModule.say, { npcHandler = npcHandler, text = "{Asha Thrazi}, traveller." })
keywordHandler:addKeyword({ "cenath" }, StdModule.say, { npcHandler = npcHandler, text = "I don't consider me a member of any caste, and I don't want to talk about this matter." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, text = "{Crunor} is great in his beauty." })
keywordHandler:addKeyword({ "deraisim" }, StdModule.say, { npcHandler = npcHandler, text = "I don't consider me a member of any caste, and I don't want to talk about this matter." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "It is true that this weapon brings great power. But you should not look for power. It is {wisdom} you really need." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a {mystic} of the {suns}. I provide protective {blessings} for those in need." })
keywordHandler:addKeyword({ "kuridai" }, StdModule.say, { npcHandler = npcHandler, text = "I don't consider me a member of any caste, and I don't want to talk about this matter." })
keywordHandler:addKeyword({ "mystic" }, StdModule.say, { npcHandler = npcHandler, text = "We {mystics} are philosophers and healers." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Edala, pilgrim." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, text = "{News}? I don't care about {news}." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, text = "{News}? I don't care about {news}." })
keywordHandler:addKeyword({ "priyla" }, StdModule.say, { npcHandler = npcHandler, text = "The daughter of the stars is my patron." })
keywordHandler:addKeyword({ "teshial" }, StdModule.say, { npcHandler = npcHandler, text = "I don't consider me a member of any caste, and I don't want to talk about this matter." })
keywordHandler:addKeyword({ "sacred places" }, StdModule.say, { npcHandler = npcHandler, text = "Just ask my about the blessing you are interested in." })

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "{Asha Thrazi}, |PLAYERNAME|." })

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setMessage(MESSAGE_WALKAWAY, "{Asha Thrazi}, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Asha Thrazi}, |PLAYERNAME|!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
