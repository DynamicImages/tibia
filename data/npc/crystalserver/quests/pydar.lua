local internalNpcName = "Pydar"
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
	lookHead = 95,
	lookBody = 94,
	lookLegs = 132,
	lookFeet = 118,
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

-- Spark of the Phoenix
local blessKeyword = keywordHandler:addKeyword({ "spark of the phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {Spark of the Phoenix} is given by me and by the great {geomancer} of the local earth temple. Do you wish to receive my part of the {Spark of the Phoenix} for |BLESSCOST| {gold}?" })
blessKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = "So receive the {spark of the phoenix}, pilgrim.", cost = "|BLESSCOST|", bless = 3 })
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Maybe another {time}.", reset = true })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addAliasKeyword({ "phoenix" })
-- Pilgrimage of Ashes (8.50): mission path, 1000 gp while on pilgrimage.
-- Transcript: TibiaWiki Pilgrimage of Ashes Quest/Spoiler (read 2026-11-12).
-- Offer fires only while on pilgrimage (storage 42511 == 1), with the
-- earth part already received and without the spark; the yes-child
-- grants via StdModule.bless at the flat pilgrimage price (its own
-- KawillBlessing gate still applies) and marks the isle of Cormaya on
-- the player's map.
local pilgrimageKeyword = keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Blessed pilgrim seeking the {spark of the phoenix}, would you like to receive my part of the {blessing} for 1000 {gold} coins?" }, function(player)
	return player:getStorageValue(Storage.Quest.U8_5.PilgrimageOfAshes.Questline) == 1 and player:getStorageValue(Storage.KawillBlessing) == 1 and not player:hasBlessing(3)
end)
pilgrimageKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = { "So receive the mark of the {flame} and be blessed by the {phoenix}, pilgrim. This is the fourth of five available {blessings}. Let me tell you where you will find the last sacred place: ...", "Travel to Edron, and from there use the ship to the island of Cormaya. Ask the ferryman Pemaret for a passage to the island of the hermit Eremo. I place a mark on your map. Safe travels!" }, cost = 1000, bless = 3, mark = { position = Position(33322, 31883, 7), id = MAPMARK_STAR, description = "Isle of Cormaya" } })
pilgrimageKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Maybe another {time}.", reset = true })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You have already received the {spark of the phoenix}." }, function(player)
	return player:hasBlessing(3)
end)
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "If you are on the {pilgrimage} of ashes, you must first receive the {blessing} of the {life}-giving earth from the {geomancer} Kawill in the earth temple. Otherwise speak with a city guide to begin the {pilgrimage}." })

-- Basic
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, text = "The ways of the {gods} are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the head {pyromancer} of {Kazordoon}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Pydar Firefist, Son of {Fire}, from the Savage Axes." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Ask around. There's a lot to do, jawoll." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "That is our world." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's the fourth age of the yellow {flame}." })
keywordHandler:addKeyword({ "monsters" }, StdModule.say, { npcHandler = npcHandler, text = "May the great {flame} devour them all!" })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, text = "{Life} feeds on {fire} and ultimately {fire} will feed on {life}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "A weapon too powerful to be wielded by mortals. It has to be returned to the {fire} which gave birth to it." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "If he ever dares enter {Kazordoon} I will gladly dump him into the lava. Tthe sacred {flame} shall bring justice upon him." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "Our city was founded in ancient {times}. Abandoned by the {gods} we once fought for, we created a secure haven for our people." })
keywordHandler:addKeyword({ "the big old one" }, StdModule.say, { npcHandler = npcHandler, text = "This mountain is said to be the oldest in the world. It is the place where {fire} and earth meet and separate at the same {time}." })
keywordHandler:addKeyword({ "bezil" }, StdModule.say, { npcHandler = npcHandler, text = "{Bezil} and {Nezil} are buying and selling {equipment} of all kinds." })
keywordHandler:addKeyword({ "nezil" }, StdModule.say, { npcHandler = npcHandler, text = "{Bezil} and {Nezil} are buying and selling {equipment} of all kinds." })
keywordHandler:addKeyword({ "duria" }, StdModule.say, { npcHandler = npcHandler, text = "She is the first knight of {Kazordoon}. She is responsible for teaching our young warriors how to handle an axe." })
keywordHandler:addKeyword({ "etzel" }, StdModule.say, { npcHandler = npcHandler, text = "{Etzel} is a true master of the elements. He is a role-model for our youngsters, jawoll." })
keywordHandler:addKeyword({ "jimbin" }, StdModule.say, { npcHandler = npcHandler, text = "He and his wife are running the Jolly Axeman tavern." })
keywordHandler:addKeyword({ "kroox" }, StdModule.say, { npcHandler = npcHandler, text = "He is a smith. If you are looking for exquisite weapons and armour just talk to him." })
keywordHandler:addKeyword({ "maryza" }, StdModule.say, { npcHandler = npcHandler, text = "She and her husband are running the Jolly Axeman tavern." })
keywordHandler:addKeyword({ "uzgod" }, StdModule.say, { npcHandler = npcHandler, text = "{Uzgod} is a weaponsmith just like those in the {old} legends." })
keywordHandler:addKeyword({ "durin" }, StdModule.say, { npcHandler = npcHandler, text = "Though we are through with the so-called {gods}, {Durin}, the first dwarf to aquire divine powers of his own, is considered a protector of our race." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "Unlike the {gods}, the elements don't use mortals as toys, A skilled mind can understand and even control them to some extent." })
keywordHandler:addKeyword({ "keeper" }, StdModule.say, { npcHandler = npcHandler, text = "The ways of the {gods} are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "You can receive the {Spiritual} Shielding in the Whiteflower Temple south of Thais." })
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "Ask for the {Fire} of the {Suns} in the Suntower near Ab'Dendriel." })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "The druids north of Carlin can provide you with the {Embrace} of {Tibia}." })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to the hermit Eremo on the isle of Cormaya about this {blessing}." })
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = text }, function(player)
	return player:getCondition(CONDITION_FIRE) ~= nil
end)
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the head {pyromancer} of {Kazordoon}. I guess you are here for healing or looking for a {blessing}." })
keywordHandler:addKeyword({ "pilgrimage" }, StdModule.say, { npcHandler = npcHandler, text = "You aren't looking that bad. Sorry, I can't {help} you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes." })
keywordHandler:addKeyword({ "blessing" }, StdModule.say, { npcHandler = npcHandler, text = "There are five different {blessings} available in five sacred places. These {blessings} are: the {spiritual} shielding, the {spark} of the {phoenix}, the {embrace} of {Tibia}, the {fire} of the {suns} and the wisdom of {solitude}." })
keywordHandler:addKeyword({ "pyromancer" }, StdModule.say, { npcHandler = npcHandler, text = "We are the {keepers} and {shepherds} of the elemental force of {fire}." })
-- Ported 2026-10-23 (TibiaLegacy cross-check): standalone legacy lore dialogue only.
-- No faction/blessing state, storage or sale logic is touched by these lines.
keywordHandler:addKeyword({ "old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This mountain is said to be the oldest in the world. It is the place where {fire} and earth meet and separate at the same {time}." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Stupid race. They have no understanding of the ways of the world." })
keywordHandler:addKeyword({ "human" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They took the place dwarves once held in the world. They don't see that they are destined to fall just like we did." })
keywordHandler:addKeyword({ "orc" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The arch enemy. We could have destroyed them long ago, but this would have meant doing a favour to the {gods} which betrayed us." })
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another pawn the {gods} do not care for any longer. A discarded toy like all of the elder races." })
keywordHandler:addKeyword({ "pyromanacer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We are the {keepers} and {shepherds} of the elemental force of {fire}." })
keywordHandler:addKeyword({ "god" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The ways of the {gods} are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." })
keywordHandler:addKeyword({ "flame" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Unlike the {gods}, the elements don't use mortals as toys, A skilled mind can understand and even control them to some extent." })
keywordHandler:addKeyword({ "plant" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care much about {plants}." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Many brave people are {citizens} of our town." })
keywordHandler:addKeyword({ "gregor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The leader of the Thaian Knights' guild is a man of few words." })
keywordHandler:addKeyword({ "emperor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {emperor} has his halls in the upper caves." })
keywordHandler:addKeyword({ "kruzak" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our {emperor} has his halls in the upper caves." })
keywordHandler:addKeyword({ "geomancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are followers of the path of earth." })
keywordHandler:addKeyword({ "technomancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Those heretics believe they have discovered a new elemental force they can control easily. These fools, they'll bring doom on us all!" })
keywordHandler:addKeyword({ "motos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the fiercest axefighter of our {times} and a fine strategist." })
keywordHandler:addKeyword({ "general" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He is the fiercest axefighter of our {times} and a fine strategist." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our armies can defend {Kazordoon} against any threat by means of its strong  fortifications." })
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a busy man. I have no {time} for idle chitchat." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "May the great {flame} devour them all!" })
keywordHandler:addKeyword({ "devil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They mock the great {flame} by their existence. BLAST THEM ALL! Jawoll!" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I an not here to {help}; you have to {help} yourself." })
keywordHandler:addKeyword({ "gold" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Gold} has been given birth to by the great {flame}. So it is wise to give some back to the {fire} now and then." })
keywordHandler:addKeyword({ "money" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Gold} has been given birth to by the great {flame}. So it is wise to give some back to the {fire} now and then." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bezil} and {Nezil} are runing a shop where you can buy all the stuff you need." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You should {fight} like {fire}, fearless and without mercy." })



-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "big old" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This mountain is said to be the oldest in the world. It is the place where {fire} and earth meet and separate at the same {time}." })
keywordHandler:addKeyword({ "fire devil" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They mock the great {flame} by their existence. BLAST THEM ALL! Jawoll!" })
keywordHandler:addKeyword({ "humans" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They took the place dwarves once held in the world. They don't see that they are destined to fall just like we did." })
keywordHandler:addKeyword({ "minotaurs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Another pawn the {gods} do not care for any longer. A discarded toy like all of the elder races." })
keywordHandler:addKeyword({ "orcs" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The arch enemy. We could have destroyed them long ago, but this would have meant doing a favour to the {gods} which betrayed us." })
keywordHandler:addKeyword({ "shepherd" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The ways of the {gods} are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask around. There's a lot to do, jawoll." })
keywordHandler:addKeyword({ "what do" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask around. There's a lot to do, jawoll." })
npcHandler:setMessage(MESSAGE_GREET, "Be greeted |PLAYERNAME|! I can smell the scent of a {phoenix} on you!")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the {fire} in your heart never die, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the {fire} in your heart never die.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
