local internalNpcName = "Knight Hykrion"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 20000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 95,
	lookBody = 78,
	lookLegs = 78,
	lookFeet = 95,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "All young aspiring adventurers interested in knighthood come here!" },
	{ text = "Keep your armor shiny and your blade clean!" },
	{ text = "CHAAARGE! HA!" },
	{ text = "Strength and courage!" },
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
keywordHandler:addKeyword({ "promotion" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you are a level 20 knight, it is possible for you to buy a vocation promotion and become an elite knight. Elite knights have a better regeneration and several other advantages. ...",
		"This promotion is granted for a fee of 20.000 gold pieces by a Tibian royalty, such as King Tibianus in Thais or Queen Eloise in Carlin. ...",
		"This may seem expensive to you now, but it's worth every single gold piece.",
	},
})
keywordHandler:addKeyword({ "elite knight" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you are a level 20 knight, it is possible for you to buy a vocation promotion and become an elite knight. Elite knights have a better regeneration and several other advantages. ...",
		"This promotion is granted for a fee of 20.000 gold pieces by a Tibian royalty, such as King Tibianus in Thais or Queen Eloise in Carlin. ...",
		"This may seem expensive to you now, but it's worth every single gold piece.",
	},
})
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To be honest, I have a sore arm. I think I trained my sword fighting too much last night." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, you're very welcome! And how polite of you, I wish you a great day!" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the world we live in." })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just go up the hill north from here to find the captain's ship. Once you have picked your vocation, he will bring you to a city of your choice." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just go up the hill north from here to find the captain's ship. Once you have picked your vocation, he will bring you to a city of your choice." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Each item has a certain weight. Capacity determines how much resources and other things you can carry around with you. With each character level, you can carry a little bite more. Experienced knights can carry A LOT." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hm, my favourite city must be Liberty Bay. I like to train and hunt in the nearby dungeons. You have to avoid the slums, though." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think the captain sails there and might be able to tell you a bit more about this wonderful city." })
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A fine man, a fine man." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think one of these days, he will trip over his own greediness." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, that's my name. But that's another story and shall be told another time." })
keywordHandler:addKeyword({ "story" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm not good at telling stories. In my opinion, the sword is stronger than the word." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That girl is almost too cute." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I personally like hunting together with paladins. They kill everything which runs out of my reach, while I keep monsters off their backs. Good symbiosis, I'd say!" })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Serious guy, but always there when you need him." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A druid is a knight's best friend when it comes to healing. With their spells they can save me a whole lot of potions, so I gladly share my experience in exchange." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a bit snobbish, but don't let that scare you off." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sorcerers can be a valuable addition to a party if they can handle their spells well. If not, they might just end up electrocuting their party members." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a knight, you will courageously confront your enemies face to face. We are true masters of the sword, the axe and the club - whether we wield two-handers seemingly effortlessly or protect ourselves with shields. ...",
		"You will need a lot of combat training since your weapon skill has direct influence on the damage you deal with that type of weapon. ...",
		"Also, as knights are not what you would call a talented magician, we heavily rely on healing potions or have a druid friend heal us whenever we fight strong monsters. ...",
		"Otherwise, our fighting style is quite uncomplicated. When facing enemies which are not that strong, your sword will feel like a knife cutting through butter. ...",
		"You also won't need a large supply of different runes or ammunition like mages or paladins do. However, you will need to buy stronger weapons and protective equipment regularly. ...",
		"No good hunting party leaves without a knight! Always in the front row and close to action, I'm confident that you'll be able to protect your teammates well. ...",
		"Last but not least, a level 20 knight can receive a vocation promotion to become an elite knight. That's it! If you need other information, let me know.",
	},
})
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Choosing your vocation is a big step on your adventure, if not the biggest. It will change your life enormously, whether you become a knight, paladin, sorcerer or druid!" })
keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which information do you require? I can tell you about knights, spells, monsters, weapons, potions or equipment as well as about some other topics, just ask me." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Although we cannot cast devastating elemental spells, we are not totally excluded from using magic. Besides some minor healing and support spells, we also have some quite useful attack spells. ...",
		"Take the spell 'Whirlwind Throw' for example - by using it, you will hurl your weapon towards your enemy and deal damage according to your weapon skill and weapon attack value. ...",
		"Our most powerful attack is called 'Fierce Berserk', which deals a lot of damage to every creature standing right beside you. But don't bother about that one for now... you are still young and have a lot to learn before you can master this attack.",
	},
})
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you're really into using a lot of magic, rather talk to Estrella or Yandur. They know much more about magic than I do." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our magical energy. Even we knights need some of it." })
keywordHandler:addKeyword({ "runes" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Well, although we don't rely on them, some runes might be useful in certain situations. For example, a destroy field rune can remove magic fields which would otherwise hurt you when walking through them. ...",
		"Most runes can only be used by magicians, though, and are of no use to us. So be careful when shopping for them!",
	},
})
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Best talk to Estrella or Yandur if you want to know more about the elements. They can explain all that complicated magic stuff much better than a humble knight like me." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What do you want to know? I can tell you about weapons, armors and shields." })
keywordHandler:addKeyword({ "weapons" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There are three weapon types which are suited for a knight - swords, axes and clubs. Whenever you strike with a weapon, your skill in using that weapon will rise. ...",
		"As a knight, your sword fighting, axe fighting or club fighting skill will rise a lot faster than your distance fighting skill, for example. However, the choice of your weapon type doesn't really matter.",
	},
})
keywordHandler:addKeyword({ "swords" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a knight, you can choose a basic sword from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to get a serpent sword or a crimson blade. ...",
		"Willard in Edron sells crimson blades. For other weapons you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "axes" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a knight, you can choose a basic axe from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to get an orcish axe or a barbarian axe. ...",
		"Willard in Edron sells barbarian axes. For other weapons you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "clubs" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a knight, you can choose a basic club from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to upgrade to a morning star or clerical mace. ...",
		"Willard in Edron sells clerical maces. For other weapons you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "armors" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There is a brass armor for each new knight in the cellar of this basement. A good upgrade to this would be a scale armor or, even better, a plate armor. ...",
		"Fellow Tibians might have good offers for you on those armors, but you can also buy most of them in armor shops.",
	},
})
keywordHandler:addKeyword({ "shields" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you become a knight, you will find a basic steel shield in the cellar. This will offer enough protection for a while. ...",
		"Sooner or later, you might want to start looking for a better shield - perhaps a viking shield or dwarven shield.",
	},
})
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Graarr, these greedy potion brewers...! Well, we knights need potions to survive, unless you have a druid friend healing you. ...",
		"There are health potions in different sizes, but as a young knight you can only use the normal sized potion which heals about 150 of your hit points. ...",
		"You can buy them in each city for 45 gold, even Raffael has them in his small store. When you need healing, use the potion on yourself to drink it.",
	},
})
keywordHandler:addKeyword({ "monsters" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Our focus on melee fighting is an advantage as well as a disadvantage when killing monsters. We can't kill really strong monsters without using a lot of resources, but ...",
		"...on the other hand we can hunt quite effectively and at low cost when sticking to weaker monsters. It's a matter of personal taste and how much you are willing to invest, I guess.",
	},
})

npcHandler:setMessage(MESSAGE_GREET, "Honoured to meet you, |PLAYERNAME|! Are you interested in learning about the knight vocation?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell |PLAYERNAME|, and may your weapon and mind stay sharp!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell |PLAYERNAME|, and may your weapon and mind stay sharp!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
