local internalNpcName = "Paladin Narai"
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
	{ text = "Oh, come in here! You really should!" },
	{ text = "I love the song of a bowstring... twang!" },
	{ text = "Come on, let's hunt together!" },
	{ text = "I can tell you everything about paladins!" },
	{ text = "Hey there, come play?" },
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
keywordHandler:addKeyword({ "crossbow" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A crossbow is used like a bow, but it has a slightly shorter range." })
keywordHandler:addKeyword({ "promotion" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Oh yes, that's the best part! As a level 20 paladin, you can buy a vocation promotion and become a royal paladin. ...",
		"Go to a royalty such as Queen Eloise in Carlin or King Tibianus in Thais and donate 20.000 gold pieces to become promoted. Not only will you have a fancy new title, but also better regeneration and other advantages!",
	},
})
keywordHandler:addKeyword({ "royal paladin" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Oh yes, that's the best part! As a level 20 paladin, you can buy a vocation promotion and become a royal paladin. ...",
		"Go to a royalty such as Queen Eloise in Carlin or King Tibianus in Thais and donate 20.000 gold pieces to become promoted. Not only will you have a fancy new title, but also better regeneration and other advantages!",
	},
})
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Why thanks, that's so nice of you to ask! I'm in a great mood as always!" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just Narai for you." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Um. <blushes> What about me?" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I'm a paladin trainer. Duh!" })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, no need to thank me! It's always nice to talk to new people like you!" })
keywordHandler:addKeyword({ "paladins" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Being a paladin means to be always on the run. Not like running cowardly, of course, but we paladins like to keep our distance. Because - distance fighting is what we're best at! ...",
		"We can handle all sorts of bows and throwing weapons instinctively well. Paladins can even use some magic, including the class-exclusive holy spells! Undead creatures will fear you, nyahahaha! ...",
		"We also aren't as wimpy as those mages but have enough health to take a hit or two. Actually we can be quite good blockers with a shield. But as I said, it's all about being on the move! Run run run like the wind! Yay! ...",
		"Uhm, what else to tell you... well, one thing you might need patience for is training. You will not hit anything well unless you invest some time in improving your distance skills. ...",
		"Bleh, that can be boring! And well, you have to buy ammunition and carry all that stuff around with you. But that's really the only thing which I can think of that's not pure fun! You'll like being a paladin! ...",
		"You can even get a vocation promotion and become a royal paladin once you've reached level 20! Doesn't that simply sound... royal? Teehee! If you need other information, let me know.",
	},
})
keywordHandler:addKeyword({ "knights" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I like strong guys. Particularly those who carry my ammunition for me! Ask Hykrion if you're interested in that vocation." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They always take everything soooo serious and burn your butt with their fireballs! Ask Estrella if you're interested in that vocation." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Aww, druids are sweet. I know some really nice druids who always give me free heals. Ask Yandur if you're interested in that vocation." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "All that talk about honour and stuff can be a bit cheesy, but I like the feeling of being protected!" })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She seems kinda arrogant, but she has a good heart. Really!" })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's the kind of guy that always has a warm place for you. He's like a big brother to me!" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I love the world of Tibia, especially the buzz in the cities!" })
keywordHandler:addKeyword({ "cities" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well I'm personally a fan of Carlin, but that's just me. The captain can give you more information about the Tibian cities." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hooray for Carlin! A city ruled by girls! Tell me, what could go wrong??" })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's always nice to me. He even calls me his 'little lady'. I like him, even though he's old!" })
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He's always nice to me. He even calls me his 'little lady'. I like him, even though he's old!" })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't like the way he looks at me. It's so... greedy. And he seems to be happy when my spears break! Hmpf!" })
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Choosing your vocation is a big step on your adventure, if not the biggest. It will change your life enormously, whether you become a knight, paladin, sorcerer or druid!" })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Spells, woah, that's a broad topic. Well, our most powerful spells are our holy spells which are especially effective against undead creatures. ...",
		"We have also our own divine healing spell which is really useful once your level is high enough. We can also use some runes made by sorcerers and druids. Particularly area damage runes can save your butt in tight locations. ...",
		"Then, we have ammunition creation spells. You can create your own arrows or bolts by using some of your mana. ...",
		"This comes in handy when you're on a hunt and need something to spend your mana on... just create ammunition or food! ...",
		"You can buy new spells in each city, just look for a paladin trainer.",
	},
})
keywordHandler:addKeyword({ "healing" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Paladins can use some healing magic as well as health potions." })
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Some runes can be quite interesting for us, although we can't make them ourselves and they are not that strong in our hands. In particularly, area damage runes, such as the great fireball, can save your life in tight locations." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Paladins can use both mana and health potions. You can buy them at the magic shop in each large city. Simply use the potion on yourself to either refill your hit points or your magical energy. I love mana potions, they taste like gummi bear juice!" })
keywordHandler:addKeyword({ "mana" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"That's how your magical energy is called. With each spell you cast, mana is used up. It will slowly refill itself when you keep eating food. ...",
		"Of course, you can also use a potion for an instant refill, but that can be really expensive for a young paladin.",
	},
})
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oooh, I love magic! Unfortunately, I'm not as good at it as sorcerers, but hey, I'm trying. Fancy elemental stuff!" })
keywordHandler:addKeyword({ "elemental" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Okay wait, let me get this right. There's holy magic of course.. then death... fire... earth... ice... aaaaaand energy! Yes! That's it!" })
keywordHandler:addKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Holy magic is one of our strengths. Using it, we can easily hunt anything that is undead, like skeletons or mummies. I love those shiny spells!" })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I... don't like death magic. Sorcerers are into it... but I prefer my holy spells." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fire spells or fire arrows are good against earth creatures. Everything that crawls and stinks, like spiders or worms!" })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Earth spells or earth arrows are used against energy creatures. You can't always easily recognise those... but it's the spirit and wind type of monsters." })
keywordHandler:addKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ice spells or ice arrows are awesome for freezing fire monsters. Put out those flames!" })
keywordHandler:addKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Use energy spells or energy arrows against ice and water monsters. Fried fish for dinner!" })
keywordHandler:addKeyword({ "shrines" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Estrella talks much about them ... I forgot what they are, to be honest." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"We have many options concerning equipment. You could for example hunt with spears and a shield, which will enable you to block attacks quite okay. If you do this, wearing strong armor will also be helpful. ...",
		"However, if you do it the real paladin style and keep your distance using a bow or crossbow, you won't really need heavy armor and can save your capacity for ammunition.",
	},
})
keywordHandler:addKeyword({ "armor" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There's a ranger's cloak in the cellar of this building, which is a good start for a young paladin. ...",
		"Later you should try to get your hands on a plate armor! You can either buy them in shops or from other players, just ask them nicely!",
	},
})
keywordHandler:addKeyword({ "armour" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There's a ranger's cloak in the cellar of this building, which is a good start for a young paladin. ...",
		"Later you should try to get your hands on a plate armor! You can either buy them in shops or from other players, just ask them nicely!",
	},
})
keywordHandler:addKeyword({ "shield" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bows and crossbows are two-handed, you know? That means you cannot carry a shield as well while you have them equipped. However, when you use spears or other throwing weapons, I recommend wearing a shield. That way you take less damage!" })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Every thingy has its weight. Capacity determines how much weight you can carry. You can carry more stuff with each character level you earn." })
keywordHandler:addKeyword({ "throwing" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Throwing weapons is fun! The only bad thing about them is that they tend to break. You can't throw everything, though - you need special weapons like spears." })
keywordHandler:addKeyword({ "spears" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A spear is a basic throwing weapon. Just carry it in your hand and aim at a monster to throw it! There is a slight chance though that it breaks when you throw it, but don't worry, spears are easy to get!" })
keywordHandler:addKeyword({ "ammunition" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just put all your ammunition in that fancy slot in the lower right of your inventory. When it's empty, your bow or crossbow won't fire." })
keywordHandler:addKeyword({ "bow" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"To use the bow you'll find in the cellar once you are a paladin, you also need arrows in your ammunition slot - that's the lower right slot of your inventory. ...",
		"Then simply target an enemy in the battle list. Don't be disappointed if you miss most of the time. Learning to shoot an arrow or bolt accurately requires a lot of distance training, but you will be relieved to hear that each shot already trains you.",
	},
})
keywordHandler:addKeyword({ "arrows" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are some arrows for new paladins in the basement. Simply place them in your ammunition slot. Later, you will also be able to use other arrows such as elemental arrows." })
keywordHandler:addKeyword({ "bolts" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Bolts are basically a stronger version of arrows used together with crossbows." })
keywordHandler:addKeyword({ "distance" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Distance fighting is the main paladin skill. All of our distance weapons have a good range so you can avoid getting hit by monsters... in theory, that is. Hehehe!" })
keywordHandler:addKeyword({ "monster" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"The good thing about being a paladin is - when you are well-trained, you'll advance in level pretty quickly. That's because you can deal nice damage with a crossbow and bolts even when your level is not that high. ...",
		"However, for the start I'd recommend trolls or rotworms until you get used to the whole hit-and-run thing.",
	},
})
keywordHandler:addKeyword({ "wand" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Wands are toys for sorcerers." })
keywordHandler:addKeyword({ "rod" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Rods are little thingies used by druids." })

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! Wanna have some fun and listen to paladin stories?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Seeeeee you |PLAYERNAME| and take care!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Seeeeee you |PLAYERNAME| and take care!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
