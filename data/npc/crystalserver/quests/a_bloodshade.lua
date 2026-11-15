-- Wave 6 W6-D: A Bloodshade — transcript port from s2ward Boss_Lairs/A_Bloodshade.txt.
-- Boss-lair NPC (Bakragore quest lore), NOT a creature: the transcript is full NPC dialogue
-- (greet, quest exposition, taint management), so it ports as an NPC file.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced
-- (taint levels, sacrifices and the altar procedure are dialogue only here; no mechanics invented).
-- OPEN (state-gated second versions, flagged not merged): the post-vestibule "quest" turn, and
-- the "festering" turn's post-cleansing reading — first versions are wired below.
-- No farewell/bye turn exists in the transcript, so no MESSAGE_FAREWELL is set here.
-- VERBATIM QUIRK: the transcript's "acquire" turn is spoken by "A Blooshade" (typo) — text wired
-- as written.
local internalNpcName = "A Bloodshade"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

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

keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = {"To enter the realm of the sanguine master and destroy its spawn, a sufficient {sacrifice} is imperative. ...", "Find and slay the keeper of blooded tears and bring the nectar of his eyes before the {blood god}. Present your gift on the sacrificial altar. ...", "After - and under no circumstances before - you have completed this procedure, you can enter the sacred fluid."} })
keywordHandler:addKeyword({ "blood god" }, StdModule.say, { npcHandler = npcHandler, text = {"The {blood god}'s power has been corrupted and the spawn that festers in his former realms are a mockery of its grandeur. ...", "It has to be exterminated and the realm must be cleansed from the {festering} presence that came to dwell here!"} })
keywordHandler:addKeyword({ "festering" }, StdModule.say, { npcHandler = npcHandler, text = "The leeching corruption is finally stopped and the realm can heal. Perhaps, in a few millennia, the mighty {blood god} might recover and rise again in new power and sanguine glory! HAHAHAHA!!" })
keywordHandler:addKeyword({ "bakragore" }, StdModule.say, { npcHandler = npcHandler, text = {"The foul thing must fall! Its presence and existence de-sanctifies the holy realm of blood. ...", "To be able to {challenge} that thing, however, you have to handle its spawn. Slay that brood and the way to {Bakragore} is wide open."} })
keywordHandler:addKeyword({ "challenge" }, StdModule.say, { npcHandler = npcHandler, text = {"You will have to defeat what calls itself {Bakragore} at least once to attack the core of its {festering} presence. You will be able to choose how much of the foul {taint} of {Bakragore} and its spawn you can endure. ...", "Yet the more {taint} you put onto you, the {harder} the battle will become, yet the {rewards} will be greater."} })
keywordHandler:addKeyword({ "taint" }, StdModule.say, { npcHandler = npcHandler, text = {"Though what is left of the powers, granted to me by my god and my extensive knowledge of his {essence}, I'm able to assist you in {managing} you the {taint}, that you obtained and you bear. ...", "Mind you though. I can only remove the burden. that you are bearing and once done. You will have to {acquire} the {taints} anew."} })
keywordHandler:addKeyword({ "harder" }, StdModule.say, { npcHandler = npcHandler, text = "I can help you with the {taint} that you wield. You just have to ask." })
keywordHandler:addKeyword({ "managing" }, StdModule.say, { npcHandler = npcHandler, text = "You are not tainted, mortal." })
keywordHandler:addKeyword({ "reward" }, StdModule.say, { npcHandler = npcHandler, text = {"There is a certain level of {reward} associated to the amount of {taint} on you. ...", "The areas you will enter, are not what your mortal brain tells you they are. What you experience and see is only what your puny mind can make out of what it cannot hope to fully understand. ...", "The true realm is in a flux, all the more after the {blood god}'s {demise}. They twist and shape themself and become more or less real. ...", "By acquiring the {taint}, you become more .. like the realm themself. And you draw things in, make them real. The more you become tainted and one with the realm, the more likely the unlikely or even formerly impossible becomes real. ...", "You will find more .. 'loot' as the likes of you tend to call it. To me it's just a fickle distraction, but to you, I know it's something you strive to {acquire}."} })
keywordHandler:addKeyword({ "demise" }, StdModule.say, { npcHandler = npcHandler, text = {"We all could constantly feel the presence of our god in our very own blood. Then, all of a sudden, his presence ceased to be, the connection was lost. ...", "For sure our lord has been slain by envious gods! But blood and slaughter are eternal. There is no end that can't be overcome by universal principle. He who has been slain will rise in slaughter once the time has come! ...", "However, first the cleansing of this place has to occur!"} })
keywordHandler:addKeyword({ "essence" }, StdModule.say, { npcHandler = npcHandler, text = {"We all could constantly feel the presence of our god in our very own blood. Then, all of a sudden, his presence ceased to be, the connection was lost. ...", "For sure our lord has been slain by envious gods! But blood and slaughter are eternal. There is no end that can't be overcome by universal principle. He who has been slain will rise in slaughter once the time has come! ...", "However, first the cleansing of this place has to occur!"} })
keywordHandler:addKeyword({ "acquire" }, StdModule.say, { npcHandler = npcHandler, text = {"I can help you with acquiring what you crave for .. power, riches. I can manage your {taint} for you. As long as you fight the {decay} within, you have my '{blessing}' and support. ...", "I don't care for your greedy exploits, or for your life. All that counts is fighting back the {foulness} that has befallen the holy realms."} })
keywordHandler:addKeyword({ "decay" }, StdModule.say, { npcHandler = npcHandler, text = "The {taint} of {decay} will wither and devour any lesser being. But you .. you might {prevail}." })
keywordHandler:addKeyword({ "foulness" }, StdModule.say, { npcHandler = npcHandler, text = {"The scar and void, that the blood gods {demise} created, still radiated with its divine power. It became an entity of its own. ...", "A filthy thing of {decay} and rot. And it grew in power, unchecked. A malicious evil dwelt in its core, while it roamed the once holy grounds with all of its soiling presence. ...", "It shambled and devoured. Its sustenance were the worshippers of the {blood god}, dead or alive. None of them escaped the hunger. Eventually even the most mighty gave in. ...", "The most mighty of all were the dragons, magnificent species of their king. Dragons of might and the olden days. Not the pathetic shadows you know in these days. ...", "The thing .. infected them, overtook them, made them his and made them him. ...", "At some point, out of a conscious thought or raw instinct, perhaps even a physical necessity the thing gave birth to two sets of {twins}. ...", "Not in any physical sense though. It split aspects of his own, that had befallen some dragons and made them entities of their own. ...", "Thus, the {twins} of rot and the {twins} of 'the light that is not' came to be."} })
keywordHandler:addKeyword({ "blessing" }, StdModule.say, { npcHandler = npcHandler, text = "Your body and your mind are not prepared to receive the {blessings} of the {blood god}." })
keywordHandler:addKeyword({ "twins" }, StdModule.say, { npcHandler = npcHandler, text = {"Two sets of {twins}. Two represent the rot that spreads, tarnishes and dissolves. ...", "The other pair represent the absence of light, the darkness that devours, the anti-light."} })
keywordHandler:addKeyword({ "beginning" }, StdModule.say, { npcHandler = npcHandler, text = {"After your first victory, the healing of the place might slowly begin. Yet the wound that is {Bakragore} will still fester. More victories can weaken the {festering} even more, yet not without {sacrifice}."} })
keywordHandler:addKeyword({ "sacrifice" }, StdModule.say, { npcHandler = npcHandler, text = "You will {acquire} a {taint}, a certain corruption, a touch of {decay} when you kill the {festering} spawn and {Bakragore}, its source." })
keywordHandler:addKeyword({ "prevail" }, StdModule.say, { npcHandler = npcHandler, text = "You can't escape the {taint} entirely. Yet you can endure it - at a {cost}." })
keywordHandler:addKeyword({ "cost" }, StdModule.say, { npcHandler = npcHandler, text = {"There are hindrances and weaknesses that come with the {taint}. ...", "You will experience that things won't get as easy as they used to be. Only as long as you are in the contaminated areas, but still."} })

npcHandler:setMessage(MESSAGE_GREET, "Mortal! If you are on a {quest} to serve the {blood god}, my master - be greeted!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
