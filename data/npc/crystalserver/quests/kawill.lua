local internalNpcName = "Kawill"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 66,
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

-- Kawill Blessing
local blessKeyword = keywordHandler:addKeyword({ "spark of the phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {Spark of the Phoenix} is given by me and by the great {pyromancer} in the nearby {fire} temple. Do you wish to receive my part of the {Spark of the Phoenix}?" }, function(player)
	return player:getStorageValue(Storage.KawillBlessing) ~= 1
end)
blessKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "So receive the blessing of the {life}-giving {earth}, pilgrim.", reset = true }, nil, function(player)
	player:setStorageValue(Storage.KawillBlessing, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
end)
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok. If you don't want it...", reset = true })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addAliasKeyword({ "phoenix" })
-- Pilgrimage of Ashes (8.50): mission path, free earth part while on
-- pilgrimage. Transcript: TibiaWiki Pilgrimage of Ashes Quest/Spoiler
-- (read 2026-11-12). Offer fires only while on pilgrimage (storage
-- 42511 == 1), with the fire of the suns already received and without
-- the earth part; the yes-child sets KawillBlessing and marks the fire
-- temple on the player's map. (The plain "spark of the phoenix" keyword
-- above keeps its ungated behaviour; only the mission path is gated.)
local pilgrimageKeyword = keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "The {Spark of the Phoenix} is given by me and by the great {pyromancer} in the nearby {fire} temple. Do you wish to receive my part of the {Spark of the Phoenix}?" }, function(player)
	return player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 and player:hasBlessing(4) and player:getStorageValue(Storage.KawillBlessing) ~= 1
end)
pilgrimageKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "So receive the blessing of the {life}-giving {earth}, pilgrim.", reset = true }, nil, function(player)
	player:setStorageValue(Storage.KawillBlessing, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:addMapMark(Position(32650, 31894, 11), MAPMARK_STAR, "Fire Temple")
end)
pilgrimageKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Ok. If you don't want it...", reset = true })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You have already received my part of the {Spark of the Phoenix}." }, function(player)
	return player:getStorageValue(Storage.KawillBlessing) == 1
end)
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "If you are on the pilgrimage of ashes, you must first receive the {fire} of the suns from the mystic Edala in the suntower near Ab'Dendriel. Otherwise speak with a city guide to begin the pilgrimage." })

-- Basic
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, text = "The {gods} are treacherous and vain. They want to use us like they did in the past. Only the elements can be trusted, because all they want is for nature to run its set course." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the great {geomancer} of dwarvenkind." })
keywordHandler:addKeyword({ "geomancer" }, StdModule.say, { npcHandler = npcHandler, text = "We investigate the will of the {earth}. It is our duty to make sure things to work in their natural way." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "{Life} is born by {earth} and fed by {earth}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Kawill Marbleeye, Son of {Earth}, from the Molten Rock." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "There's nothing I need, better ask others." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Nice world in {general}. It's a shame there is so much water ruining the {general} impression." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} is not of importance." })
keywordHandler:addKeyword({ "monsters" }, StdModule.say, { npcHandler = npcHandler, text = "May the {earth} swallow them all!" })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, a weapon to be feared by man, beast and {god} alike, jawoll. He who wields it will be both blessed and cursed at the same {time}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "The day will come when he finally bites the dust." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "By using the powers of {fire} and {earth} we forced the river that once wound its way through {the big old one} in other directions, and created our home." })
keywordHandler:addKeyword({ "bezil" }, StdModule.say, { npcHandler = npcHandler, text = "{Bezil} and {Nezil} have pawn and equpiment shop with an amazing stock." })
keywordHandler:addKeyword({ "nezil" }, StdModule.say, { npcHandler = npcHandler, text = "{Bezil} and {Nezil} have pawn and equpiment shop with an amazing stock." })
keywordHandler:addKeyword({ "duria" }, StdModule.say, { npcHandler = npcHandler, text = "The first knight of dwarvenkind is a fine woman." })
keywordHandler:addKeyword({ "etzel" }, StdModule.say, { npcHandler = npcHandler, text = "I fear the sorcerers focus on the destructive forces of {fire}. They forget about the protection {earth} could provide." })
keywordHandler:addKeyword({ "jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "He is a jolly fellow and one of the oldest dwarves alive." })
keywordHandler:addKeyword({ "kroox" }, StdModule.say, { npcHandler = npcHandler, text = "He is a fine smith and his armour may save your neck one day." })
keywordHandler:addKeyword({ "maryza" }, StdModule.say, { npcHandler = npcHandler, text = "She is a fine cook, jawoll." })
keywordHandler:addKeyword({ "uzgod" }, StdModule.say, { npcHandler = npcHandler, text = "{Uzgod} is a blacksmith and understands the ways of his element well." })
keywordHandler:addKeyword({ "kruzak" }, StdModule.say, { npcHandler = npcHandler, text = "The {emperor} has rarely visited the temple district in the last years. He should care more about spirituality then about politics. Jawoll." })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, text = "The {emperor} has rarely visited the temple district in the last years. He should care more about spirituality then about politics. Jawoll." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, text = "The celestial paladin, the protector of our race. The only divine being we care for and the only one who still cares for dwarfs." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "Where {earth} is giving, {fire} is taking. That is the way of the elements." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, text = "The lifegiving {earth} protects us, feeds us and takes us home after death." })
keywordHandler:addKeyword({ "the big old one" }, StdModule.say, { npcHandler = npcHandler, text = "The mountain we live in is called {the big old one}. It's the mountain of mountains, and it isand like a friend and protector to our race." })
-- Ported 2026-10-23 (TibiaLegacy cross-check): standalone legacy lore dialogue only.
-- No faction/blessing state, storage or sale logic is touched by these lines.
keywordHandler:addKeyword({ "old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The mountain we live in is called {the big old one}. It's the mountain of mountains, and it isand like a friend and protector to our race." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Who cares for that silly people." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are allied with this young race, though they seldom have the wisdom to listen to us." })
keywordHandler:addKeyword({ "orc" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Stupid beasts. Their savagery is only rivalled by their smell." })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They lost their way long ago. Now they are lost and doomed. It should be a warning to all of us." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Plants} are minor messengers of {earth}. If you understand the soil you understand the {plants}." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Many people are living in the embracement of {earth} in {Kazordoon}." })
keywordHandler:addKeyword({ "motos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The scars in this dwarf's face tell the tale of many a great battle." })
keywordHandler:addKeyword({ "pyromancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are the followers of the great flame." })
keywordHandler:addKeyword({ "technomancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "FOOLS! FOOLS! ALL OF THEM! MAY {EARTH} SWALLOW THEM ALL!" })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He finally made his peace with his own heart." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our fortresses are strong and easy to defend. Any aggressor will be smashed by our armies. Most intruders will not get manage to pass the {colossus}." })
keywordHandler:addKeyword({ "colossus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The big fortress that guards our realm is shaped like a dwarf." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There will be nothing {new}, but every pain and every pleasure will return to you, and all in the same order. The eternal hour glass of existence will be turned again and again, and you will be turned with it, little speck of dust." })
keywordHandler:addKeyword({ "nietzsche" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In his mind he might have been a giant, but in his heart he was a dwarf." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "May the {earth} swallow them all!" })
keywordHandler:addKeyword({ "stone golem" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "These beings are filled with the power of {earth}. Therefore they, too, are sacred in a way." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a mere diviner of {earth}'s will and not allowed to {help} you." })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There's nothing I need, better ask others." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{gold} is one of {earth}'s treasures. To have {gold} is to be blessed by {earth}. To be rich is to be favoured by {earth}." })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{gold} is one of {earth}'s treasures. To have {gold} is to be blessed by {earth}. To be rich is to be favoured by {earth}." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can buy equiment in {Bezil}'s and {Nezil}'s little shop." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Never forget your defence when fighting." })
keywordHandler:addKeyword({ "what" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There's nothing I need, better ask others." })


-- Ported from the legacy script: he heals the badly wounded, on greeting and on 'heal'.
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getHealth() <= 39 then

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "big old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The mountain we live in is called {the big old one}. It's the mountain of mountains, and it isand like a friend and protector to our race." })
keywordHandler:addKeyword({ "fire suns" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You can get the blessing of the two suns in the suntower near Ab'Dendriel." })
keywordHandler:addKeyword({ "humans" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are allied with this young race, though they seldom have the wisdom to listen to us." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They lost their way long ago. Now they are lost and doomed. It should be a warning to all of us." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There will be nothing {new}, but every pain and every pleasure will return to you, and all in the same order. The eternal hour glass of existence will be turned again and again, and you will be turned with it, little speck of dust." })
keywordHandler:addKeyword({ "orcs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Stupid beasts. Their savagery is only rivalled by their smell." })
keywordHandler:addKeyword({ "what do" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There's nothing I need, better ask others." })
		npcHandler:setMessage(MESSAGE_GREET, "You are looking really bad, " .. player:getName() .. ". Let me heal your wounds.")
		player:addHealth(40 - player:getHealth())
		player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome " .. player:getName() .. "! May {earth} protect you!")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "heal") then
		if player:getHealth() <= 64 then
			npcHandler:say("You are looking really bad. Let me heal your wounds.", npc, creature)
			player:addHealth(65 - player:getHealth())
			player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
		else
			npcHandler:say("You aren't looking really bad. Sorry, I can't {help} you.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|! May {earth} protect you!")
npcHandler:setMessage(MESSAGE_FAREWELL, "{Earth} under your feet, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "{Earth} under your feet, pilgrim. {What} brings you here?")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
