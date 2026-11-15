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
	{ text = "It is not my style to yell around here. We can have a private conversation if you are interested in the sorcerer {vocation}." },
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
-- lecture (detailed E1-E5, yes/no stepping), quiz and grant state machines
-- below are wired as child keywords of the same KeywordHandler tree
-- (the_destiny_seer.lua question-tree pattern). Bye/walkaway reset is
-- engine behaviour (npchandler unGreet/onWalkAway call resetNpc ->
-- keywordHandler:reset), so quitting mid-chain restarts at the lecture
-- entry, never mid-chain. No "short" lecture is recorded for Estrella and
-- none is added; the choice node offers "some more information", wired
-- here as the recorded "detailed" lecture entry.
-- WIRED (via the "sorcerers" path): grant confirmation -> setVocation
-- SORCERER + spell teaching + cellar-door access (see the grant node).
-- Still HELD, NOT invented: the quiz-path grant (no transcript "yes" turn
-- after the quiz-final question); the E3 "no" turn (unrecorded); unrecorded
-- retry branches (Q2r1 "holy"/"earth", Q2r2 "holy", Q2r3 "earth" -- flat
-- fallback, quiz lost). The festival-gate greet is NOT wired (festival is
-- 9.8, out of era scope, spec §6.3). Cellar GEAR contents are unsourced
-- (flat lore only: first wand and basic light robe "in the cellar of this
-- building"; z8 chests uid 61911-61914 are empty in the branch map and
-- unreferenced by any script) -- see the program report.
keywordHandler:addKeyword({ "magic level" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "With each spell you cast, you will slowly get better at using {magic}. Those '{magic} levels' are similar to character levels. With each new level you reach, you will deal more {damage} with your {spells}." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "My {name} is {Estrella} d'Amina, a {name} which was passed down by generations of wizards and {sorcerers}." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your pronunciation of my {name} is not exactly the best." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you serious? I'm a sorcerer, of course. And beside of that, I'm also a tutor for sorcery." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Could be better, but thanks." })
keywordHandler:addKeyword({ "thank you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Didn't see THAT one coming. You're welcome." })
keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A little on the rough side." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I visit his shop each day to buy {mana} {potions}. Well... twice a day. Or... more." })
keywordHandler:addKeyword({ "shrines" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"From every main {city}, special portals close to the local {depot} lead to elemental {shrines}. Common gems can be used on these {shrines} to enchant them with elemental powers. ...",
		"These enchanted gems can be used on melee {weapons} to temporarily grant {knights} the power of the {elements}.",
	},
})
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A {depot} is basically some sort of a locker room - each large {city} has at least one. You can store your belongings there safely." })
keywordHandler:addKeyword({ "capacity" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"This determines how many resources and other things you can carry. Each item has a certain weight. ...",
		"You will be able to carry a little bit more with each character level, but as a sorcerer, you'll always remain rather weak compared to a knight.",
	},
})
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are many cities worthwhile staying in. The {captain} can tell you more." })
keywordHandler:addKeyword({ "captain" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You'll find him just to the north, up the hill and on the {ship} docking there." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's docked north of here. Once you decided which {city} you want to move to from here, he'll bring you there." })
keywordHandler:addKeyword({ "druids" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. The healing and nature-loving side of {magic}. Talk to {Yandur} if you want to know more." })
keywordHandler:addKeyword({ "knights" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. They just bash on everything unlucky enough to cross their path. Talk to {Hykrion} if you want to know more." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Hrm. Hit-and-runners, and always trying to meddle in {magic} affairs. Talk to {Narai} if you want to know more." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's probably commendable to think so much of others as he does, but without some healthy egoism you won't get far in life." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That knight... there's something about him which annoys me, but I can't quite grasp it." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Sometimes I wish life was as easy and fun as she makes it seem." })
keywordHandler:addKeyword({ "sorcerers" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"{Sorcerers} are truly the cream of the crop. As powerful elemental magicians we mastered {fire}, {energy} and {death} {magic}. We can dish out some {earth} and {ice} {magic} too and we heal ourselves quite well. ...",
		"Since our real strengths are our mind and skill, you will not find us carrying tons of resources. We also cannot use shielding against strong attacks. ...",
		"We don't have so much life {energy} as we have {magic} {energy} - {mana} -, thus you have to be careful and avoid getting hit by stronger monsters. ...",
		"Experienced {sorcerers} are very good at shooting their enemies from a distance while using haste {spells} to outrun their attacks and are also always a valuable addition to a party as one of the main {damage} dealers. ...",
		"Last but not least, they can create {runes} storing {magic} power and enchant gems at elemental {shrines} to be used in {weapons}. ...",
		"Once a sorcerer reaches character level 20, he or she can receive a {vocation} promotion and become a master sorcerer. That's it! If you need other information, let me know.",
	},
})
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Magic} is the fuel of our world. What do you want to know? I can tell you about {elements}, {spells} or {runes}." })
keywordHandler:addKeyword({ "elements" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "There are six {elements} in Tibia: {fire}, {energy}, {ice}, {earth}, {holy} and {death}. Each element has its counterpart against which it is especially effective." })
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fire} {spells} are especially good against {earth}-type monsters such as rotworms or spiders. Some {spells} will even leave your enemy burning for a while." })
keywordHandler:addKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Energy} {spells} are a great weapon against water or {ice} creatures like winter wolves. Just electrocute that beast while it's still wet. Muahaha." })
keywordHandler:addKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Druids} are best at using those {spells}, but we have some basic {ice} {magic}, too, and we can use most {ice} {runes}. {Ice} is great against {fire}-type monsters such as {fire} elementals." })
keywordHandler:addKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "A speciality of {druids}, but we have some basic {earth} {magic}, too, and we can use most {earth} {runes}. Some {spells} leave the enemy poisoned. Works great against {energy} monsters!" })
keywordHandler:addKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only {paladins} use {holy} {magic}. Undead creatures fear it." })
keywordHandler:addKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Death} {magic} means business, and we are dealing in it. {Death} is good against many beast-like or humanoid creatures, give it a try." })
keywordHandler:addKeyword({ "spells" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"We know a range of instant {spells} such as the 'Flame Strike' with which we can deal direct {damage}. We can also cast {magic} onto blank {runes}, which will then turn into {magic} {runes} to be used whenever we wish to. ...",
		"Your {magic} will do more {damage} the higher your {magic level} is. Our most devastating {spells} are called 'Hell's Core' and 'Rage of the Skies'. ...",
		"Only really experienced {sorcerers} can unleash their power. You can buy new {spells} in each {city}, just look for a sorcerer trainer.",
	},
})
keywordHandler:addKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We can cast {magic} onto blank {runes}, which will then turn into {magic} {runes} to be used whenever we wish to. Popular examples are the 'Sudden {Death}' rune or the 'Heavy {Magic} Missile' rune." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This is our {magic} {energy}. Each spell costs {mana} and will decrease your {energy}, but your {mana} storage slowly refills itself as long as you eat. You can also use {potions} to fill up your {mana} instantly." })
keywordHandler:addKeyword({ "potions" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"For {sorcerers}, only {mana} {potions} are actually interesting. We usually don't need {health} {potions} since we have healing {spells}. ...",
		"{Mana} {potions} can be bought in different sizes and in each large {city} from the {magic} shop. They will come in handy once you run out of {mana}. ...",
		"Simply use one on yourself to drink it and refill your magical {energy}. They don't come cheap, though, so you might want to save your money until it's really worth it.",
	},
})
keywordHandler:addKeyword({ "wand" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = {
		"{Sorcerers} can wield {wands} which shoot {magic} flames, {energy} or deadly blasts. Simply equip one and aim at a monster to shoot. {Mana} will be consumed with each shot. ...",
		"Each new sorcerer can receive the first {wand} in the cellar of this building. Currently, there are five different {wands}. The higher your level, the more powerful is the {wand} that you can use.",
	},
})
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "You should choose your {vocation} well and according to your personal taste. A natural born druid won't be happy as knight, and a {paladin} can't be a sorcerer." })
keywordHandler:addKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'm not what you'd call a weapon specialist. {Knights} or {paladins} are better weapon users." })
keywordHandler:addKeyword({ "armors" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although we can wear most heavy {armors}, it's better for us to wear light gear such as {robes} and save our {capacity} to carry resources." })
keywordHandler:addKeyword({ "robes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "New {sorcerers} will find a basic light robe in the cellar of this building." })

-- Isle-of-Destiny trainer chain (transcript Sorcerer_Estrella.txt). Greet
-- callback: always returns true; selects the fellow-sorcerer greet when
-- the player IS a sorcerer and re-selects the default greet on every other
-- greet (MESSAGE_GREET is handler state, not per-player). The festival
-- greet ("You did not learn all there is to know at the festival...") is
-- NOT wired: the festival is 9.8, out of era scope (spec §6.3).
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getVocation():getId() == VOCATION.ID.SORCERER then
		npcHandler:setMessage(MESSAGE_GREET, "Be greeted again, fellow sorcerer |PLAYERNAME|! If you require information, I will assist you.")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! Your presence here must mean that you are interested in the sorcerer {vocation}, {right}?")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

-- Greet "no" turn (hi-no node). Its "right" child is the shared choice
-- node; its "no" child is a farewell with reset=true. No root "yes" node
-- exists for Estrella -- the choice is entered via "right".
local choiceNode = keywordHandler:addKeyword({ "right" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, I'm not surprised to hear that. I can either give you some more information or invite you into the {sorcerers}' guild {right} away. What do you prefer?" })
local hiNoNode = keywordHandler:addKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No? What are you doing here then? Are you looking for some information before you decide which {vocation} you will choose?" })
hiNoNode:addChildKeywordNode(choiceNode)
hiNoNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "You have quite a lot to learn, but I doubt that I'd like to waste my brain power on an averse student. Learn how to answer questions properly and then come back. Farewell!" })

-- Choice child "sorcerers" -> confirmation. It is checked before the flat
-- 6-part "sorcerers" root node while the choice node is current, so the
-- confirm question plays in-chain and the flat lore plays at root.
-- The confirm "no" is unrecorded (falls to the root "no" node -> hi-no
-- text); the confirm "yes" -> grant-ask node below.
local confirmNode = choiceNode:addChildKeyword({ "sorcerers" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Are you sure that you are wise enough to become one of us {sorcerers} and gathered all the needed information?" })
local grantAskNode = confirmNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Be aware that this decision is final, |PLAYERNAME|! Step in front of me and announce it proudly: DO YOU WANT TO BE A SORCERER?" })
-- GRANT (transcript "yes" -> "SO BE IT! ..."). Condition AND action both
-- guard on vocation == NONE (task rule: a player who already has ANY
-- vocation must never be grantable). The condition runs before the action,
-- so a vocated player never matches this node at all. Order inside the
-- action is setVocation FIRST, then learnSpell (a no-vocation player
-- cannot hold these spells, and the spell lists contain no NONE entry).
-- Transcript spell words -> engine spell names (verified in
-- data/scripts/spells/): "UTEVO LUX" = Light (support/light.lua),
-- "EXURA" = Light Healing (healing/light_healing.lua),
-- "EXORI MIN FLAM" = Apprentice's Strike (attack/sorcerer/
-- apprentice's_strike.lua). Light and Light Healing have needLearn(false)
-- in this tree, so the operative effect is setVocation; the learnSpell
-- calls mirror "Learn the words of your first three spells".
-- Cellar access: the z8 quest door (32085,32003,8), action id 4531, is in
-- QuestDoorTable; the generic quest-door action opens it iff
-- storageValue(actionid) ~= -1. The key IS the door's action id by engine
-- design -- no storages.lua entry can substitute for it, so none is
-- reserved (see report). Cellar GEAR contents are HELD (unsourced).
local grantNode = grantAskNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = {
	"SO BE IT! Rise and feel the power, sorcerer |PLAYERNAME|! Learn the words of your first three {spells}: 'UTEVO LUX', 'EXURA' and 'EXORI MIN FLAM'! Light, light healing, Apprentice's strike, ...",
	"You may cast it by saying the {magic} words 'UTEVO LUX', 'EXURA' or 'EXORI MIN FLAM' while you have enough {mana}. Also, you have earned the {right} to enter the cellar of this house. What you find inside the chests there, is yours to take. ...",
	"Equip yourself well and gather some experience in the caves below. You may stay there for a while, but you should leave for the main continent soon. ...",
	"The {captain} on the {ship} to the north will bring you to a {city} of your choice when you are prepared. Farewell, young sorcerer, and don't hesitate to ask me if you have any questions.",
} }, function(player) return player:getVocation():getId() == VOCATION.ID.NONE end, function(player)
	if player:getVocation():getId() ~= VOCATION.ID.NONE then
		return
	end
	player:setVocation(Vocation(VOCATION.ID.SORCERER))
	player:learnSpell("Light")
	player:learnSpell("Light Healing")
	player:learnSpell("Apprentice's Strike")
	player:setStorageValue(4531, 1)
end)
-- The grant-ask "no" is unrecorded (falls to the root "no" node -> hi-no
-- text). The grant node itself is a leaf: after it, reset=true cleared
-- the chain to root.

-- Detailed lecture, steps E1-E5 (root "detailed" node, shared from the
-- choice node). Each step's "yes" child is the next step; each step's
-- "no" child is a simplified repeat that loops on "no" (self-loop) and
-- advances on "yes" (shared next-step node). E3 has NO recorded "no"
-- turn -- HELD, no child (a "no" at E3 falls to the flat/default
-- handling). The loop mechanism needs prover verification.
local e1Node = keywordHandler:addKeyword({ "detailed" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fine then. As powerful and noble elemental magicians we mastered {fire}, {energy} and {death} {magic}. We can dish out some {earth} and {ice} {magic} too and heal ourselves quite well. Can you follow me so far?" })
choiceNode:addChildKeywordNode(e1Node)
local e1NoNode = e1Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, again in an easier version: {Sorcerers} use mainly {fire}, {energy} and {death} {magic}, but we can also cast {ice}, {earth} and healing {magic}. Can you follow me so far?" })
local e2Node = e1Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. As our real strengths are our mind and skill, you will not find us carrying tons of resources. Also, we have no shielding against strong attacks like {knights} do. Is that clear so far?" })
e1NoNode:addChildKeywordNode(e2Node)
e1NoNode:addChildKeywordNode(e1NoNode)
local e2NoNode = e2Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, again in an easier version: {Sorcerers} don't have physical powers and can't carry a lot of stuff. Is that clear so far?" })
local e3Node = e2Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Fine. We don't have as much life {energy} as we have {magic} {energy} - {mana} -, thus you have to be careful and avoid getting hit by stronger monsters. Did you understand that?" })
e2NoNode:addChildKeywordNode(e3Node)
e2NoNode:addChildKeywordNode(e2NoNode)
-- HELD: e3Node "no" -- no transcript turn. No child by design.
local e4Node = e3Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Very well. Experienced {sorcerers} are very good at shooting their enemies from a distance while using haste {spells} to outrun their attacks. They are also one of the main {damage} dealers in a hunting party. Can you follow me so far?" })
local e4NoNode = e4Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, again in an easier version: {Sorcerers} can hunt solo by hit-and-running enemies and are also among the main {damage} dealers in a hunting party. Was that clear enough?" })
local e5Node = e4Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Good. Last but not least, we create {runes} storing {magic} power and enchant gems at elemental {shrines} to be used in {weapons}. At character level 20, we can receive a {vocation} promotion and become master {sorcerers}. Do you understand that?" })
e4NoNode:addChildKeywordNode(e5Node)
e4NoNode:addChildKeywordNode(e4NoNode)
local e5NoNode = e5Node:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To put it in other words: {Sorcerers} can create {runes} and magical gems. At level 20, you can become a master sorcerer to get even more power. Understood?" })

-- Quiz Q1 (E5 "yes" child). Any other answer is the transcript "(any)"
-- line, handled by the default callback below.
local q1Node = e5Node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Very well. Since you, my aspiring student, were listening so patiently, I will now test your knowledge! Do {sorcerers} have higher {health} or higher {mana}?" })
e5NoNode:addChildKeywordNode(q1Node)
e5NoNode:addChildKeywordNode(e5NoNode)
local q2HealthNode = q1Node:addChildKeyword({ "health" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, our {health} is not our main strength. You'll notice that if you decide to become a sorcerer. Next question: {Name} one of the {elements} which we mastered - is it {earth}, {holy} or {fire}?" })
local q2ManaNode = q1Node:addChildKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "True, our {magic} power is much stronger. You'll notice that within a few levels if you become a sorcerer. Next question: {Name} one of the {elements} which we mastered - is it {earth}, {holy} or {fire}?" })
-- Quiz Q2 (shared children of both Q1 answers). Correct answers (fire,
-- energy, death) advance to Q3; wrong element answers retry the element
-- question with a narrowed option list. Unrecorded retry branches
-- (Q2r1 "holy"/"earth", Q2r2 "holy", Q2r3 "earth") have NO children --
-- HELD, flat fallback, quiz lost.
local q3FireNode = q2HealthNode:addChildKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Correct, {fire} is one of our strengths, as well as {energy} and {death}. Let's move on: Do you think of a sorcerer as a {damage} dealer or as a {blocker} of attacks?" })
local q3EnergyNode = q2HealthNode:addChildKeyword({ "energy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Correct, {energy} is one of our strengths, as well as {fire} and {death}. Let's move on: Do you think of a sorcerer as a {damage} dealer or as a {blocker} of attacks?" })
local q3DeathNode = q2HealthNode:addChildKeyword({ "death" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Correct, {death} is one of our strengths, as well as {energy} and {fire}. Let's move on: Do you think of a sorcerer as a {damage} dealer or as a {blocker} of attacks?" })
local q2r1Node = q2HealthNode:addChildKeyword({ "earth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's rather a druid's element, although we can use some basic {earth} {magic}. You may want to try again: {Fire} or {holy}?" })
local q2r2Node = q2HealthNode:addChildKeyword({ "ice" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's rather a druid's element, although we can use some basic {ice} {magic}. You may want to try again: {Fire}, {holy} or {death}?" })
local q2r3Node = q2HealthNode:addChildKeyword({ "holy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, that's not our cup of tea. Only {paladins} can wield {holy} {magic}. You may want to try again: {Fire} or {earth}?" })
q2ManaNode:addChildKeywordNode(q3FireNode)
q2ManaNode:addChildKeywordNode(q3EnergyNode)
q2ManaNode:addChildKeywordNode(q3DeathNode)
q2ManaNode:addChildKeywordNode(q2r1Node)
q2ManaNode:addChildKeywordNode(q2r2Node)
q2ManaNode:addChildKeywordNode(q2r3Node)
q2r1Node:addChildKeywordNode(q3FireNode)
q2r2Node:addChildKeywordNode(q3FireNode)
q2r2Node:addChildKeywordNode(q3DeathNode)
q2r3Node:addChildKeywordNode(q3FireNode)
-- Quiz Q3 (shared children of all three Q2-correct nodes).
local q4DamageNode = q3FireNode:addChildKeyword({ "damage" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Muahahah! Yes! A sorcerer's {magic} power shouldn't be underestimated! Now, a material question - what do you think a sorcerer spends his or her money on? Choose one among those: {runes}, {weapons} or {women}!" })
local q4BlockerNode = q3FireNode:addChildKeyword({ "blocker" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "No, we cannot take that many hits. If you want to be a strong {blocker}, you might rather train to become a knight. Now a material question - what do you think a sorcerer spends his money on? Choose one among those: {runes}, {weapons} or {women}!" })
q3EnergyNode:addChildKeywordNode(q4DamageNode)
q3EnergyNode:addChildKeywordNode(q4BlockerNode)
q3DeathNode:addChildKeywordNode(q4DamageNode)
q3DeathNode:addChildKeywordNode(q4BlockerNode)
-- Quiz Q4 (shared children of both Q3 nodes) -> quiz-final question.
local grantQRunesNode = q4DamageNode:addChildKeyword({ "runes" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Indeed, good answer. Most of your hunting income will very likely be spent on {runes} and {mana} {potions}. Now, since you have been such a good student, I'd like to ask you whether you think you might enjoy being a sorcerer, yes or no?" })
local grantQWeaponsNode = q4DamageNode:addChildKeyword({ "weapons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Nah, we usually do not dirty our hands by wielding {weapons}. Let's leave that to the {knights} or {paladins} and stick with {runes}. However, I'd still like to ask you whether you think you might enjoy being a sorcerer, yes or no?" })
local grantQWomenNode = q4DamageNode:addChildKeyword({ "women" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "NO! Or well - maybe that's true for really strong and well-known {sorcerers}, who, however, still need to buy {runes}. Do not hope for too many {women}, but still, I'd like to ask you whether you think you might enjoy being a sorcerer, yes or no?" })
q4BlockerNode:addChildKeywordNode(grantQRunesNode)
q4BlockerNode:addChildKeywordNode(grantQWeaponsNode)
q4BlockerNode:addChildKeywordNode(grantQWomenNode)
-- Quiz-final "no" is the shared farewell (reset=true). "yes" is HELD:
-- no transcript turn after the quiz-final question, so no child (silence
-- by design). The grant is reachable via the "sorcerers" path above.
grantQRunesNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Hmm. Well, that's your business, but you're missing out on some real might and power. Come back to me if you change your mind, and talk to {Hykrion}, {Narai} and {Yandur}, too." })
grantQWeaponsNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Hmm. Well, that's your business, but you're missing out on some real might and power. Come back to me if you change your mind, and talk to {Hykrion}, {Narai} and {Yandur}, too." })
grantQWomenNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, reset = true, text = "Hmm. Well, that's your business, but you're missing out on some real might and power. Come back to me if you change your mind, and talk to {Hykrion}, {Narai} and {Yandur}, too." })

-- Default callback for the transcript "(any)" quiz line (oracle idiom).
-- Fires only when no keyword matched; lastNode stays on the quiz node
-- so the player can re-answer. Anything else returns false (silence).
local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local player = Player(creature)
	local lastNode = keywordHandler:getLastNode(player:getId())
	if lastNode == q1Node then
		npcHandler:say("I fear this is not a valid answer. Maybe you didn't understand the question well. Do {sorcerers} have higher {health} or {mana}?", npc, creature)
		return true
	end
	return false
end
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! Your presence here must mean that you are interested in the sorcerer {vocation}, {right}?")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the {elements} fill your soul and enrich it.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the {elements} fill your soul and enrich it.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
