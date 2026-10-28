local internalNpcName = "Sorcerer Estrella"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 20000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 149,
	lookHead = 59,
	lookBody = 132,
	lookLegs = 94,
	lookFeet = 114,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "It is not my style to yell around here. We can have a private conversation if you are interested in the sorcerer vocation." },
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

-- Audit (Worker A, IoD anchor batch): dialogue from the s2ward wiki
-- transcript (research-inputs/s2ward-tibia/data/npcs/text/Isle_of_Destiny/),
-- wired as flat root keywords in the file's existing StdModule.say idiom.
-- Multi-part responses keep the transcript's trailing " ..." on non-final
-- parts and are delivered by the engine's delayed multi-say.
-- Deliberately NOT wired (OPEN, see npc-leak-program/specs/s2ward/):
-- the information-lecture state machine (short/detailed stepping, yes/no
-- prompts, quizzes) and the vocation-grant confirmations (they change
-- vocation, teach spells and grant cellar access -- mechanics owned by the
-- Oracle-flow batch, not this anchor batch); already-vocation and
-- festival-gate greet variants (state-gated); (vanish) stage lines.
keywordHandler:addKeyword({ "magic level" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "With each spell you cast, you will slowly get better at using magic. Those 'magic levels' are similar to character levels. With each new level you reach, you will deal more damage with your spells." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My name is Estrella d'Amina, a name which was passed down by generations of wizards and sorcerers." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your pronunciation of my name is not exactly the best." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you serious? I'm a sorcerer, of course. And beside of that, I'm also a tutor for sorcery." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Could be better, but thanks." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Didn't see THAT one coming. You're welcome." })
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A little on the rough side." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I visit his shop each day to buy mana potions. Well... twice a day. Or... more." })
keywordHandler:addKeyword({ "shrines" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"From every main city, special portals close to the local depot lead to elemental shrines. Common gems can be used on these shrines to enchant them with elemental powers. ...",
		"These enchanted gems can be used on melee weapons to temporarily grant knights the power of the elements.",
	},
})
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A depot is basically some sort of a locker room - each large city has at least one. You can store your belongings there safely." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"This determines how many resources and other things you can carry. Each item has a certain weight. ...",
		"You will be able to carry a little bit more with each character level, but as a sorcerer, you'll always remain rather weak compared to a knight.",
	},
})
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many cities worthwhile staying in. The captain can tell you more." })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll find him just to the north, up the hill and on the ship docking there." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's docked north of here. Once you decided which city you want to move to from here, he'll bring you there." })
keywordHandler:addKeyword({ "druids" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. The healing and nature-loving side of magic. Talk to Yandur if you want to know more." })
keywordHandler:addKeyword({ "knights" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. They just bash on everything unlucky enough to cross their path. Talk to Hykrion if you want to know more." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. Hit-and-runners, and always trying to meddle in magic affairs. Talk to Narai if you want to know more." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's probably commendable to think so much of others as he does, but without some healthy egoism you won't get far in life." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That knight... there's something about him which annoys me, but I can't quite grasp it." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes I wish life was as easy and fun as she makes it seem." })
keywordHandler:addKeyword({ "sorcerers" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Sorcerers are truly the cream of the crop. As powerful elemental magicians we mastered fire, energy and death magic. We can dish out some earth and ice magic too and we heal ourselves quite well. ...",
		"Since our real strengths are our mind and skill, you will not find us carrying tons of resources. We also cannot use shielding against strong attacks. ...",
		"We don't have so much life energy as we have magic energy - mana -, thus you have to be careful and avoid getting hit by stronger monsters. ...",
		"Experienced sorcerers are very good at shooting their enemies from a distance while using haste spells to outrun their attacks and are also always a valuable addition to a party as one of the main damage dealers. ...",
		"Last but not least, they can create runes storing magic power and enchant gems at elemental shrines to be used in weapons. ...",
		"Once a sorcerer reaches character level 20, he or she can receive a vocation promotion and become a master sorcerer. That's it! If you need other information, let me know.",
	},
})
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Magic is the fuel of our world. What do you want to know? I can tell you about elements, spells or runes." })
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are six elements in Tibia: fire, energy, ice, earth, holy and death. Each element has its counterpart against which it is especially effective." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fire spells are especially good against earth-type monsters such as rotworms or spiders. Some spells will even leave your enemy burning for a while." })
keywordHandler:addKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Energy spells are a great weapon against water or ice creatures like winter wolves. Just electrocute that beast while it's still wet. Muahaha." })
keywordHandler:addKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Druids are best at using those spells, but we have some basic ice magic, too, and we can use most ice runes. Ice is great against fire-type monsters such as fire elementals." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A speciality of druids, but we have some basic earth magic, too, and we can use most earth runes. Some spells leave the enemy poisoned. Works great against energy monsters!" })
keywordHandler:addKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only paladins use holy magic. Undead creatures fear it." })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Death magic means business, and we are dealing in it. Death is good against many beast-like or humanoid creatures, give it a try." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"We know a range of instant spells such as the 'Flame Strike' with which we can deal direct damage. We can also cast magic onto blank runes, which will then turn into magic runes to be used whenever we wish to. ...",
		"Your magic will do more damage the higher your magic level is. Our most devastating spells are called 'Hell's Core' and 'Rage of the Skies'. ...",
		"Only really experienced sorcerers can unleash their power. You can buy new spells in each city, just look for a sorcerer trainer.",
	},
})
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can cast magic onto blank runes, which will then turn into magic runes to be used whenever we wish to. Popular examples are the 'Sudden Death' rune or the 'Heavy Magic Missile' rune." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is our magic energy. Each spell costs mana and will decrease your energy, but your mana storage slowly refills itself as long as you eat. You can also use potions to fill up your mana instantly." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"For sorcerers, only mana potions are actually interesting. We usually don't need health potions since we have healing spells. ...",
		"Mana potions can be bought in different sizes and in each large city from the magic shop. They will come in handy once you run out of mana. ...",
		"Simply use one on yourself to drink it and refill your magical energy. They don't come cheap, though, so you might want to save your money until it's really worth it.",
	},
})
keywordHandler:addKeyword({ "wand" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Sorcerers can wield wands which shoot magic flames, energy or deadly blasts. Simply equip one and aim at a monster to shoot. Mana will be consumed with each shot. ...",
		"Each new sorcerer can receive the first wand in the cellar of this building. Currently, there are five different wands. The higher your level, the more powerful is the wand that you can use.",
	},
})
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You should choose your vocation well and according to your personal taste. A natural born druid won't be happy as knight, and a paladin can't be a sorcerer." })
keywordHandler:addKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm not what you'd call a weapon specialist. Knights or paladins are better weapon users." })
keywordHandler:addKeyword({ "armors" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we can wear most heavy armors, it's better for us to wear light gear such as robes and save our capacity to carry resources." })
keywordHandler:addKeyword({ "robes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "New sorcerers will find a basic light robe in the cellar of this building." })

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! Your presence here must mean that you are interested in the sorcerer vocation, right?")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the elements fill your soul and enrich it.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the elements fill your soul and enrich it.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
