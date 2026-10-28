local internalNpcName = "Druid Yandur"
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
	{ text = "Follow your instincts and let nature guide you." },
	{ text = "Are you injured? Come and get a free healing at my little hut." },
	{ text = "Sometimes it's not the loudest voice which has the most valuable information to give." },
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
keywordHandler:addKeyword({ "magic level" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "With each spell you cast, you will slowly get better at using magic. Those 'magic levels' are similar to character levels. With each new level, you will deal more damage with your spells." })
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I just ran out of mana - but simply use that rune on my table on yourself to get healed." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My name is Yandur Brighthand. I was told I had some elvish roots." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My name means 'servant of the holy' in an old language." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I teach new Tibians the basic knowledge about druids." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Knights are capable fighters and excellent blockers. Talk to Hykrion if you want to know more." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's never afraid to fight for his friends. He can have quite a bad temper, though, if you catch him on the wrong foot." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Paladins are very good distance fighters and even blessed with some magic skills. Talk to Narai if you want to know more." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One of the most warmhearted and gentle people I know." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorcerers are on the more destructive side of elemental magic, but otherwise very similar to us. Talk to Estrella if you want to know more." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I respect every being... even if it's as arrogant and self-centred as Estrella, haha. Just kidding, below the surface she is a decent person." })
keywordHandler:addKeyword({ "druids" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a druid, your spirit is close to nature and its powers. Your aim is also to protect your friends with powerful healing magic. Don't assume, though, that druids are weak and can't defend themselves. ...",
		"Our magic is as strong as that of sorcerers, just in a different way. Whereas sorcerers call forth hellfire and death itself, druids ask nature for assistance to conjure powerful ice storms and rock showers. ...",
		"Like all magicians, we do not have that much health and should be careful when fighting strong monsters, but we can easily keep distance and deal great damage anyway. ...",
		"That's why druids are welcome in parties not only as healers and supporters but also as fighters. ...",
		"Last but not least, we can create runes storing magic power and enchant gems at elemental shrines to be used in weapons. Once a druid reaches level 20, he or she can receive a vocation promotion and become an elder druid. ...",
		"That's it! If you need other information, let me know.",
	},
})
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I rather avoid his company. He's a little too rough for my taste." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't need to shop at his booth. Nature gives me everything that I need." })
keywordHandler:addKeyword({ "vocations" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This might be one of the biggest choices you have to make. All the vocations - druids, sorcerers, paladins and knights - have their good sides." })
keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which information do you require? I can tell you about druids, spells, monsters, rods, runes, potions, shrines or equipment as well as about some other topics, just ask me." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"We know a range of instant spells such as 'Ice Strike', for example, with which we can deal direct damage. We can also cast magic onto blank runes to turn them into magic runes to be used whenever we need them ...",
		"Your magic will do more damage the higher your magic level is. Our most devastating spells are called 'Wrath of Nature' and 'Eternal Winter'. ...",
		"Only really experienced druids can unleash their power, though. You can buy new spells in each city, just look for a druid trainer.",
	},
})
keywordHandler:addKeyword({ "monsters" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a young druid you won't be able to kill strong monsters all by yourself. For this reason you should rather team up with a friend or hunt easy monsters. ...",
		"Trolls or rotworms, for example, are good monsters for a start, or anything that is slow enough for you to hit it with your magic rod while outrunning it.",
	},
})
keywordHandler:addKeyword({ "rods" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Rods are very useful magical tools for druids. They are also really easy to use - simply equip one like you would a weapon and aim at a monster to unleash a magic attack which consumes mana. ...",
		"As a new druid, you can find your first rod in the cellar of this building. Currently, there are eight different rods. The higher your level, the more powerful is the rod that you can use.",
	},
})
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can cast magic onto blank runes to turn them into magic runes to be used whenever we need them. Popular rune spells are 'Stone Shower' or 'Stalagmite'." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"For us druids, only mana potions are actually interesting. We usually don't need health potions since we have healing spells. ...",
		"Mana potions can be bought in different sizes and in each large city from the magic shop. They will come in handy once you run out of mana. ...",
		"Simply use one on yourself to drink it and refill your magical energy. They aren't cheap, though, so you might want to save your money until it's really worth it.",
	},
})
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our magic energy. Each spell costs mana and will decrease your magical energy, but your mana storage slowly refills itself as long as you regularly eat something. You can also use potions to fill up your mana instantly." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We don't really rely on protective equipment because we actually try to avoid close contact. It's better for us to wear light gear such as robes so that we can save our capacity for resources like runes." })
keywordHandler:addKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we can wear most heavy armors, it's preferable for us to wear light gear such as robes and save our capacity for resources." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Each item has a certain weight. Capacity determines how much resources and other things you can carry around with you. With each character level, you can carry a little bite more. However, druids will never be able to carry as much as a knight." })
keywordHandler:addKeyword({ "robes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I keep comfortable robes for new druids in the cellar of this building." })
keywordHandler:addKeyword({ "shrines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "From every main city, special portals close to the local depot lead to elemental shrines. Common gems can be used on these shrines to enchant them with elemental powers which then can be used on knight weapons." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A depot is basically some sort of a locker room - each large city has at least one. You can store your belongings there safely." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many cities worthwhile staying in. The captain can tell you more. My personal favourite? The elvish city." })
keywordHandler:addKeyword({ "elvish" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The most popular elvish city is Ab'Dendriel. It's almost completely made of plants and trees, you should visit it!" })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll find him just to the north, up the hill and on the ship docking there." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's docked north of here. Once you decided which city you want to move to from here, he'll bring you there." })
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I know a lot about magic, what's of interest to you? I can tell you about elements, spells or runes." })
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are six elements in Tibia: fire, energy, ice, earth, holy and death. Each element has its counterpart against which it is especially effective." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorcerers are best at using fire magic, but we also have some basic fire magic at our disposal. I recommend using it against earth creatures such as spiders." })
keywordHandler:addKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Energy is one of the main strengths that sorcerers have. The basic spells which druids can use work well against ice or water creatures such as polar bears." })
keywordHandler:addKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "One of the great forces of nature. We can call powerful ice storms to fight fire monsters such as fire elementals." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Earth itself will come to our help when we ask for it. Our earth spells are very good against energy creatures and spirit beings. Some even poison the enemy." })
keywordHandler:addKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Holy magic has been researched by paladins. It's especially feared by undead monsters like skeletons." })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Death defies life. Go away with that!" })

npcHandler:setMessage(MESSAGE_GREET, "Welcome to my humble hut, |PLAYERNAME|! Are you interested in learning something about the druid vocation?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell |PLAYERNAME|, may you always have friends in your company.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell |PLAYERNAME|, may you always have friends in your company.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
