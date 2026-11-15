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
	{ text = "All young aspiring adventurers interested in {knighthood} come here!" },
	{ text = "Keep your {armor} shiny and your blade clean!" },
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
-- Isle-of-Destiny trainer chain (Oracle-flag follow-up, 2026-10-28): the
-- lecture (choice -> information -> short/detailed, yes/no stepping), quiz
-- and grant-question state machines below are wired as child keywords of
-- the same KeywordHandler tree (the_destiny_seer.lua question-tree
-- pattern). Bye/walkaway reset is engine behaviour (npchandler
-- unGreet/onWalkAway call resetNpc -> keywordHandler:reset), so quitting
-- mid-chain restarts at the lecture entry, never mid-chain.
-- DESIGNED grant (parent decision 2026-10-28, Jared: "reason and choose"):
-- the transcript records the grant question and the knighthood
-- confirmation but no acceptance + grant turn, and no knight spell words.
-- The DESIGNED section below the quiz wires acceptance branches on ALL
-- offer nodes (direct confirmation + both quiz-final nodes), mirroring
-- the proven Estrella grant shape (proud-announcement ask -> yes ->
-- SO BE IT + vocation + cellar-door storage). Only the acceptance
-- wording itself is invented, and every designed line is marked DESIGNED
-- (non-transcript) below. Still HELD, NOT invented: starter spells (no
-- source names any) and cellar gear (lore-only, no item ids or chest
-- binding). The festival-gate greet is NOT wired (festival is 9.8, out of
-- era scope, spec §6.3).
-- Cellar door (map-verified, branch World.otbm): z8 quest door
-- (32085,31988,8), action id 4534 -- its storage IS set by the DESIGNED
-- grant below (mirroring the mage doors 4531/4532); no storages.lua entry
-- is needed, the door's action id IS the storage key by engine design.
keywordHandler:addKeyword({ "promotion" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you are a level 20 {knight}, it is possible for you to buy a {vocation} {promotion} and become an {elite knight}. Elite {knights} have a better regeneration and several other advantages. ...",
		"This {promotion} is granted for a fee of 20.000 gold pieces by a Tibian royalty, such as King Tibianus in Thais or Queen Eloise in Carlin. ...",
		"This may seem expensive to you now, but it's worth every single gold piece.",
	},
})
keywordHandler:addKeyword({ "elite knight" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you are a level 20 {knight}, it is possible for you to buy a {vocation} {promotion} and become an {elite knight}. Elite {knights} have a better regeneration and several other advantages. ...",
		"This {promotion} is granted for a fee of 20.000 gold pieces by a Tibian royalty, such as King Tibianus in Thais or Queen Eloise in Carlin. ...",
		"This may seem expensive to you now, but it's worth every single gold piece.",
	},
})
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To be honest, I have a sore arm. I think I trained my {sword} fighting too much last night." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, you're very welcome! And how polite of you, I wish you a great day!" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is the world we live in." })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just go up the hill north from here to find the {captain}'s {ship}. Once you have picked your {vocation}, he will bring you to a {city} of your choice." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Just go up the hill north from here to find the {captain}'s {ship}. Once you have picked your {vocation}, he will bring you to a {city} of your choice." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Each item has a certain weight. {Capacity} determines how much resources and other things you can carry around with you. With each character level, you can carry a little bite more. Experienced {knights} can carry A LOT." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hm, my favourite {city} must be {Liberty Bay}. I like to train and hunt in the nearby dungeons. You have to avoid the slums, though." })
keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think the {captain} sails there and might be able to tell you a bit more about this wonderful {city}." })
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A fine man, a fine man." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I think one of these days, he will trip over his own greediness." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, that's my name. But that's another {story} and shall be told another time." })
keywordHandler:addKeyword({ "story" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm not good at telling stories. In my opinion, the {sword} is stronger than the word." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That girl is almost too cute." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I personally like hunting together with {paladins}. They kill everything which runs out of my reach, while I keep {monsters} off their backs. Good symbiosis, I'd say!" })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Serious guy, but always there when you need him." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A {druid} is a {knight}'s best friend when it comes to healing. With their {spells} they can save me a whole lot of {potions}, so I gladly share my experience in exchange." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "She is a bit snobbish, but don't let that scare you off." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sorcerers} can be a valuable addition to a party if they can handle their {spells} well. If not, they might just end up electrocuting their party members." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"As a {knight}, you will courageously confront your enemies face to face. We are true masters of the {sword}, the {axe} and the club - whether we wield two-handers seemingly effortlessly or protect ourselves with {shields}. ...",
		"You will need a lot of combat training since your weapon skill has direct influence on the damage you deal with that type of weapon. ...",
		"Also, as {knights} are not what you would call a talented magician, we heavily rely on healing {potions} or have a {druid} friend heal us whenever we fight strong {monsters}. ...",
		"Otherwise, our fighting style is quite uncomplicated. When facing enemies which are not that strong, your {sword} will feel like a knife cutting through butter. ...",
		"You also won't need a large supply of different {runes} or ammunition like mages or {paladins} do. However, you will need to buy stronger {weapons} and protective {equipment} regularly. ...",
		"No good hunting party leaves without a {knight}! Always in the front row and {close} to action, I'm confident that you'll be able to protect your teammates well. ...",
		"Last but not least, a level 20 {knight} can receive a {vocation} {promotion} to become an {elite knight}. That's it! If you need other {information}, let me know.",
	},
})
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Choosing your {vocation} is a big step on your adventure, if not the biggest. It will change your life enormously, whether you become a {knight}, {paladin}, {sorcerer} or {druid}!" })
local informationKeyword = keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which {information} do you require? I can tell you about {knights}, {spells}, {monsters}, {weapons}, {potions} or {equipment} as well as about some other topics, just ask me." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Although we cannot cast devastating elemental {spells}, we are not totally excluded from using {magic}. Besides some minor healing and support {spells}, we also have some quite useful attack {spells}. ...",
		"Take the spell 'Whirlwind Throw' for example - by using it, you will hurl your weapon towards your enemy and deal damage according to your weapon skill and weapon attack value. ...",
		"Our most powerful attack is called 'Fierce Berserk', which deals a lot of damage to every creature standing right beside you. But don't bother about that one for now... you are still young and have a lot to learn before you can master this attack.",
	},
})
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If you're really into using a lot of {magic}, rather talk to {Estrella} or {Yandur}. They know much more about {magic} than I do." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Our magical energy. Even we {knights} need some of it." })
keywordHandler:addKeyword({ "runes" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Well, although we don't rely on them, some {runes} might be useful in certain situations. For example, a destroy field rune can remove {magic} fields which would otherwise hurt you when walking through them. ...",
		"Most {runes} can only be used by magicians, though, and are of no use to us. So be careful when shopping for them!",
	},
})
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Best talk to {Estrella} or {Yandur} if you want to know more about the {elements}. They can explain all that complicated {magic} stuff much better than a humble {knight} like me." })
keywordHandler:addKeyword({ "equipment" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "What do you want to know? I can tell you about {weapons}, {armors} and {shields}." })
keywordHandler:addKeyword({ "weapons" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There are three weapon types which are suited for a {knight} - {swords}, {axes} and {clubs}. Whenever you strike with a weapon, your skill in using that weapon will rise. ...",
		"As a {knight}, your {sword} fighting, {axe} fighting or club fighting skill will rise a lot faster than your {distance} fighting skill, for example. However, the choice of your weapon type doesn't really matter.",
	},
})
keywordHandler:addKeyword({ "swords" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a {knight}, you can choose a basic {sword} from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to get a serpent {sword} or a crimson blade. ...",
		"Willard in Edron sells crimson blades. For other {weapons} you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "axes" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a {knight}, you can choose a basic {axe} from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to get an orcish {axe} or a barbarian {axe}. ...",
		"Willard in Edron sells barbarian {axes}. For other {weapons} you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "clubs" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"After becoming a {knight}, you can choose a basic club from the weapon chamber in the cellar. When you feel you need a stronger weapon at some point, you might want to upgrade to a morning star or clerical mace. ...",
		"Willard in Edron sells clerical maces. For other {weapons} you can try and ask other Tibians politely if they want to trade with you.",
	},
})
keywordHandler:addKeyword({ "armors" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"There is a brass {armor} for each new {knight} in the cellar of this basement. A good upgrade to this would be a scale {armor} or, even better, a plate {armor}. ...",
		"Fellow Tibians might have good offers for you on those {armors}, but you can also buy most of them in {armor} shops.",
	},
})
keywordHandler:addKeyword({ "shields" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Once you become a {knight}, you will find a basic steel shield in the cellar. This will offer enough protection for a while. ...",
		"Sooner or later, you might want to start looking for a better shield - perhaps a viking shield or dwarven shield.",
	},
})
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Graarr, these greedy potion brewers...! Well, we {knights} need {potions} to survive, unless you have a {druid} friend healing you. ...",
		"There are health {potions} in different sizes, but as a young {knight} you can only use the normal sized potion which heals about 150 of your hit points. ...",
		"You can buy them in each {city} for 45 gold, even {Raffael} has them in his small store. When you need healing, use the potion on yourself to drink it.",
	},
})
keywordHandler:addKeyword({ "monsters" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"Our focus on melee fighting is an advantage as well as a disadvantage when killing {monsters}. We can't kill really strong {monsters} without using a lot of resources, but ...",
		"...on the other hand we can hunt quite effectively and at low cost when sticking to weaker {monsters}. It's a matter of personal taste and how much you are willing to invest, I guess.",
	},
})

-- Isle-of-Destiny trainer chain (transcript Knight_Hykrion.txt). Greet
-- callback: always returns true; selects the already-knight greet when
-- the player IS a knight and re-selects the default greet on every other
-- greet (MESSAGE_GREET is handler state, not per-player).
-- NOTE (report): the text also reads plausibly as an any-vocation greet
-- ("I can't convince you anymore to join the rank of a knight" fits a
-- player who already chose elsewhere) -- the coordinator may want
-- any-vocation gating; that is a decision, not made here.
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getVocation():getId() == VOCATION.ID.KNIGHT then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|! I can't convince you anymore to join the rank of a {knight}, but you will find your own path.")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Honoured to meet you, |PLAYERNAME|! Are you interested in learning about the {knight} {vocation}?")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

-- Greet "yes" turn (choice node) and greet "no" turn (hi-no node). The
-- hi-no "yes" child is the shared choice node; the hi-no "no" child is a
-- farewell with reset=true (clears the chain to root).
local choiceNode = keywordHandler:addKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, that's the attitude you need as a {knight} - strong-willed and determined! I can either grant you {knighthood} immediately or give you some more {information} about us. What's your wish?" })
local hiNoNode = keywordHandler:addKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, if you still need time to take that decision, I understand perfectly. Maybe I can help you with some {information}?" })
hiNoNode:addChildKeywordNode(choiceNode)
hiNoNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Well, what should I say - then not, I won't force you to become a {knight} nor to listen to {information}. Come back anytime if you change your mind. Farewell!" })

-- Choice children: "information" -> short/detailed prompt; "knighthood" ->
-- confirmation question. The transcript label "knighthood -> no" is
-- ambiguous (see report): the confirm question is sourced, but what a
-- "no" answer does is NOT recorded -- loop-back to the choice text is
-- the least-inventive reading. The confirm "yes" is DESIGNED (see the
-- DESIGNED section below): it now leads to the proud-announcement ask
-- instead of falling through to the root "yes" node (choice text).
local infoPromptNode = choiceNode:addChildKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I understand not everyone has the time to listen to details. I can give you a {short} lecture or a rather {detailed} one. What do you prefer?" })
local confirmNode = choiceNode:addChildKeyword({ "knighthood" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you sure that you can fulfil the duties of a {knight} and that you have all needed {information}?" })
local confirmNoNode = confirmNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Yes, that's the attitude you need as a {knight} - strong-willed and determined! I can either grant you {knighthood} immediately or give you some more {information} about us. What's your wish?" })
confirmNoNode:addChildKeywordNode(infoPromptNode)
confirmNoNode:addChildKeywordNode(confirmNode)

-- Short summary (root node, shared from the info prompt and from the flat
-- "information" topic node). Terminal: no recorded continuation to the
-- quiz -- do NOT invent a short->quiz transition. A later "yes" falls
-- through to the root "yes" node (choice text).
local shortNode = keywordHandler:addKeyword({ "short" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In {short}: {Knights} are melee fighters using {sword}, {axe} and club {weapons}. We are good tanks, but for stronger {monsters} we rely heavily on health {potions} or magicians healing us. Easy to learn, hard to master {vocation}. Alright?" })
local d1Node = keywordHandler:addKeyword({ "detailed" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good, I value a patient listener. Patience is a virtue as well as kindness and temperance. You should never abuse the powers given to you! As a {knight} you will courageously confront your enemies face to face. Understood?" })
infoPromptNode:addChildKeywordNode(shortNode)
infoPromptNode:addChildKeywordNode(d1Node)
informationKeyword:addChildKeywordNode(shortNode)
informationKeyword:addChildKeywordNode(d1Node)

-- Detailed lecture, steps D1-D8. Each step's "yes" child is the next step;
-- each step's "no" child is a simplified repeat that loops on "no"
-- (self-loop) and advances on "yes" (shared next-step node). The loop
-- mechanism needs prover verification (static luac cannot prove it).
local d1NoNode = d1Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, what I mean is that {knights} fight almost always in {close} combat. Do you understand?" })
local d2Node = d1Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Let's move on. We are true masters of the {sword}, the {axe} and the club - whether we wield two-handers seemingly effortlessly or protect ourselves with {shields}. Can you follow me so far?" })
d1NoNode:addChildKeywordNode(d2Node)
d1NoNode:addChildKeywordNode(d1NoNode)
local d2NoNode = d2Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To put it in other words, we have a wide range of {weapons} that we can use - {swords}, {axes} and {clubs}. We also can shield ourselves well. Is that clearer?" })
local d3Node = d2Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll need a lot of combat training since your weapon skill has direct influence on the damage you deal with that type of weapon. Do you understand that?" })
d2NoNode:addChildKeywordNode(d3Node)
d2NoNode:addChildKeywordNode(d2NoNode)
local d3NoNode = d3Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, what I mean is that you can raise, for example, your {sword} damage by training with a {sword}. Got that?" })
local d4Node = d3Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Also, as {knights} are not what you would call a talented magician, we heavily rely on healing {potions} or have a {druid} friend heal us whenever we fight strong {monsters}. Alright?" })
d3NoNode:addChildKeywordNode(d4Node)
d3NoNode:addChildKeywordNode(d3NoNode)
local d4NoNode = d4Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "In {short}, we spend a lot of money on health {potions} or need friends to heal us. Do you understand that?" })
local d5Node = d4Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, otherwise our fighting style is quite uncomplicated. When facing enemies which are weak, your {sword} will feel like a knife cutting through butter. Got that part?" })
d4NoNode:addChildKeywordNode(d5Node)
d4NoNode:addChildKeywordNode(d4NoNode)
local d5NoNode = d5Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I basically said that hunting as a {knight} is easy. Target and kill, target and kill. Alright?" })
local d6Node = d5Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You also won't need a large supply of different {runes} or ammunition like mages or {paladins} do. However, you will need to buy stronger {weapons} and protective {equipment} regularly. Can you follow me?" })
d5NoNode:addChildKeywordNode(d6Node)
d5NoNode:addChildKeywordNode(d5NoNode)
local d6NoNode = d6Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I simply said you will have to spend money regularly on buying better {equipment}. Okay?" })
local d7Node = d6Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No good hunting party leaves without a {knight}! Always in the front row and {close} to action, I'm confident that you will be able to protect your teammates well. Do you understand that?" })
d6NoNode:addChildKeywordNode(d7Node)
d6NoNode:addChildKeywordNode(d6NoNode)
local d7NoNode = d7Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well in {short}, a hunting party needs a good tank. Which would be - a {knight}. Got that?" })
local d8Node = d7Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Last but not least, a level 20 {knight} can receive a {vocation} {promotion} to become an {elite knight}. Alas! I have some questions for you to check whether you understood how it is to be a {knight}. Do you think {knights} are better with {magic} or with {weapons}?" })
d7NoNode:addChildKeywordNode(d8Node)
d7NoNode:addChildKeywordNode(d7NoNode)

-- Quiz Q1 is the D8 text itself. Wrong answers advance with a correction
-- (transcript pattern; see the report's wrong-answer conflict note).
local q2MagicNode = d8Node:addChildKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No - if you want to use {magic} well, you should rather become a {sorcerer} or {druid}. {Knights} are mostly weapon users. Do you think {knights} rather fight in {close} combat or attack from a {distance}?" })
local q2WeaponsNode = d8Node:addChildKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's right. We may not be good at using {spells}, but we are weapon masters! So, do {knights} rather fight in {close} combat or attack from a {distance}?" })
-- Quiz Q2 (shared children of both Q1 answers).
local q3DistNode = q2MagicNode:addChildKeyword({ "distance" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we have some attacks which we can use from a {distance}, this is not our main strength. {Close} combat is what we are best at. How about {weapons}? From the following weapon types, pick one that is NOT usually used by {knights}: {sword}, {axe} or {bow}?" })
local q3CloseNode = q2MagicNode:addChildKeyword({ "close" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Very good! Do not fear standing {close} to the action! As long as you have healing available, you won't fall easily. What about {weapons}? From the following weapon types, pick one that is NOT usually used by {knights}: {sword}, {axe} or {bow}?" })
q2WeaponsNode:addChildKeywordNode(q3DistNode)
q2WeaponsNode:addChildKeywordNode(q3CloseNode)
-- Quiz Q3 (shared children of both Q2 answers). Any other answer is the
-- transcript "(any)" line, handled by the default callback below.
local q4BowNode = q3DistNode:addChildKeyword({ "bow" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Right, {bows} are not used by {knights} but by {paladins}, well done! I have another question for you. Would you rather spend your money on sturdy {armor} or on light {robes}?" })
local q4SwordNode = q3DistNode:addChildKeyword({ "sword" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, I asked you which {weapons} we do NOT use. Wielding a {sword} is quite common for {knights}, but there're the {paladins} that use {bows}. I have another question for you: Would you rather spend you money on sturdy {armor} or on light {robes}?" })
local q4AxeNode = q3DistNode:addChildKeyword({ "axe" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, I asked you which {weapons} we do NOT use. Wielding an {axe} is quite common for {knights}, but there're the {paladins} that use {bows}. I have another question for you: Would you rather spend you money on sturdy {armor} or on light {robes}?" })
q3CloseNode:addChildKeywordNode(q4BowNode)
q3CloseNode:addChildKeywordNode(q4SwordNode)
q3CloseNode:addChildKeywordNode(q4AxeNode)
-- Quiz Q4 (shared children of all three Q3 answers). Any other answer is
-- the transcript "(any)" line, handled by the default callback below.
local grantQArmorNode = q4BowNode:addChildKeyword({ "armor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's an excellent choice indeed! Buy sturdy {armor} so you can take attacks even better! So, after listening to me for a while, are you still interested in becoming a powerful {knight}?" })
local grantQRobeNode = q4BowNode:addChildKeyword({ "robes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm sorry to say that, but cloth {robes} won't protect you from {monsters} as good as sturdy {armor} does. So, after listening to me for a while, are you still interested in becoming a powerful {knight}?" })
q4SwordNode:addChildKeywordNode(grantQArmorNode)
q4SwordNode:addChildKeywordNode(grantQRobeNode)
q4AxeNode:addChildKeywordNode(grantQArmorNode)
q4AxeNode:addChildKeywordNode(grantQRobeNode)
-- Grant question: "no" is the shared farewell (reset=true). "yes" is
-- DESIGNED (see the DESIGNED section below): it now leads to the
-- proud-announcement ask instead of falling through to the root "yes"
-- node (choice text).
grantQArmorNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Well, I won't talk you into it. Maybe you would like to hear what {Narai}, {Estrella} and {Yandur} have to say about the other {vocations}. Ask me about {information} anytime." })
grantQRobeNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Well, I won't talk you into it. Maybe you would like to hear what {Narai}, {Estrella} and {Yandur} have to say about the other {vocations}. Ask me about {information} anytime." })

-- DESIGNED (non-transcript) grant -- parent decision 2026-10-28 (Jared:
-- "reason and choose"). The transcript records the knighthood
-- confirmation and the quiz-final grant question but no acceptance +
-- grant turn and no knight spell words. These branches mirror the proven
-- Estrella grant shape exactly (proud-announcement ask -> yes -> SO BE
-- IT + vocation + cellar-door storage) and invent nothing except the
-- acceptance wording itself, which is the drafted text below. Condition
-- AND action both guard on vocation == NONE (a player who already has
-- ANY vocation must never be grantable). NO starter spells (no source
-- names any). NO cellar gear (lore-only, separate decision). Reversible
-- if a real source ever appears: delete this section and the three
-- pointer comments above. Note on paths: Hykrion's short summary is
-- terminal with no recorded offer, so it has no DESIGNED branch -- the
-- offer nodes wired here (direct confirmation + both quiz-final nodes)
-- are every offer node in this file.
-- DESIGNED (non-transcript) ask + grant, direct path:
local hykrionDirectAskNode = confirmNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Then say it proudly: YES, I WANT TO BECOME A {KNIGHT}!" })
hykrionDirectAskNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "SO BE IT! You are a {knight} now. The cellar door below will open for you." }, function(player) return player:getVocation():getId() == VOCATION.ID.NONE end, function(player)
	if player:getVocation():getId() ~= VOCATION.ID.NONE then
		return
	end
	player:setVocation(Vocation(VOCATION.ID.KNIGHT))
	player:setStorageValue(4534, 1)
end)
-- DESIGNED (non-transcript) ask + grant, quiz-final path (armor answer):
local hykrionQuizArmorAskNode = grantQArmorNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Then say it proudly: YES, I WANT TO BECOME A {KNIGHT}!" })
hykrionQuizArmorAskNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "SO BE IT! You are a {knight} now. The cellar door below will open for you." }, function(player) return player:getVocation():getId() == VOCATION.ID.NONE end, function(player)
	if player:getVocation():getId() ~= VOCATION.ID.NONE then
		return
	end
	player:setVocation(Vocation(VOCATION.ID.KNIGHT))
	player:setStorageValue(4534, 1)
end)
-- DESIGNED (non-transcript) ask + grant, quiz-final path (robes answer):
local hykrionQuizRobeAskNode = grantQRobeNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Then say it proudly: YES, I WANT TO BECOME A {KNIGHT}!" })
hykrionQuizRobeAskNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "SO BE IT! You are a {knight} now. The cellar door below will open for you." }, function(player) return player:getVocation():getId() == VOCATION.ID.NONE end, function(player)
	if player:getVocation():getId() ~= VOCATION.ID.NONE then
		return
	end
	player:setVocation(Vocation(VOCATION.ID.KNIGHT))
	player:setStorageValue(4534, 1)
end)
-- The DESIGNED ask "no" is deliberately unrecorded (falls to the root
-- "no" node -> hi-no text), mirroring Estrella's grant-ask "no".

-- Default callback for the two transcript "(any)" quiz lines (oracle
-- idiom). It fires only when no keyword matched, so flat topics are
-- never hijacked; lastNode stays on the quiz node so the player can
-- re-answer. Anything else returns false (silence).
local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local player = Player(creature)
	local lastNode = keywordHandler:getLastNode(player:getId())
	if lastNode == q3DistNode or lastNode == q3CloseNode then
		npcHandler:say("No, no, please stick to the options that I gave you. What is NOT used by {knights}: {sword}, {axe} or {bow}?", npc, creature)
		return true
	end
	if lastNode == q4BowNode or lastNode == q4SwordNode or lastNode == q4AxeNode then
		npcHandler:say("You would want to wear that?? No, please answer seriously now, would you buy sturdy {armor} OR cloth {robes} to protect yourself?", npc, creature)
		return true
	end
	return false
end
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Honoured to meet you, |PLAYERNAME|! Are you interested in learning about the {knight} {vocation}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell |PLAYERNAME|, and may your weapon and mind stay sharp!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell |PLAYERNAME|, and may your weapon and mind stay sharp!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
