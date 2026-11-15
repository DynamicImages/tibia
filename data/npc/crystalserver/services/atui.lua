-- Wave 6 W6-D: Atui — transcript port from s2ward Oramond/Podzilla_Maw/Atui.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- OPEN: the second "help" turn ("You have to gain the plant people's help. Only then you might
-- proceed downward to confront Marrow.") is a flat-branch repeat — the first "help" text is
-- wired below and the repeat is flagged, not merged.
local internalNpcName = "Atui"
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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Atui." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = {"I am NOT a Corym, but a human such as you! ...", "At least I was, before this madman {Marrow} turned me into this monster!"} })
keywordHandler:addKeyword({ "forsaken" }, StdModule.say, { npcHandler = npcHandler, text = "It's yet another place that has been tainted by the vile touch of Doctor {Marrow}!" })
keywordHandler:addKeyword({ "marrow" }, StdModule.say, { npcHandler = npcHandler, text = "He somehow fused animals and humans into abominations like me! But I endured. I escaped! And I swore {revenge}!" })
keywordHandler:addKeyword({ "revenge" }, StdModule.say, { npcHandler = npcHandler, text = "I managed to follow {Marrow} and his new Quara allies to this {thing} here." })
keywordHandler:addKeyword({ "thing" }, StdModule.say, { npcHandler = npcHandler, text = "It's a gigantic walking plant that {Marrow} somehow stumbled upon. While in hiding, I could even hear his nefarious {plans}!" })
keywordHandler:addKeyword({ "plans" }, StdModule.say, { npcHandler = npcHandler, text = "You see, {Marrow} and his henchmen are here to {harvest} a precious resin from the plant. Only the gods know what he might need it for." })
keywordHandler:addKeyword({ "harvest" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, they {harvest} the resin, which brought them in conflict with some native plant people. Yet while harvesting the resin, {Marrow} found out a horrible {detail}." })
keywordHandler:addKeyword({ "detail" }, StdModule.say, { npcHandler = npcHandler, text = "When they hurt certain plant veins, the giant plant reacts. Now he is misusing this fact, to make it walk towards the {mainland}." })
keywordHandler:addKeyword({ "mainland" }, StdModule.say, { npcHandler = npcHandler, text = "{Marrow} figured he'd not only {harvest} the plant for its resin, he would also use the monster to pay back the {society} that shunned him and his amoral ideas." })
keywordHandler:addKeyword({ "society" }, StdModule.say, { npcHandler = npcHandler, text = "He will use the plant monster as a weapon of mass destruction and to {devastate} whole cities!" })
keywordHandler:addKeyword({ "devastate" }, StdModule.say, { npcHandler = npcHandler, text = {"I have no clue what could stop the plant monster from the outside, BUT we can kill {Marrow} here and now. ...", "As soon as they stop harming the plant-{thing} it will probably get dormant again. So all we have to do, is to fight our way down to {Marrow}'s lair {deep} down in the plant's stalk."} })
keywordHandler:addKeyword({ "deep" }, StdModule.say, { npcHandler = npcHandler, text = "We better go separate ways. I have my own, stealthy methods. You will somehow have to handle {Marrow}'s minions and the {inhabitants} of the plant." })
keywordHandler:addKeyword({ "inhabitants" }, StdModule.say, { npcHandler = npcHandler, text = {"There are some native species here. Some sentient plants and the usual giant insects, you know. ...", "The plant people are a strange lot, however. They revere the plant as their ancestor and its amber as sacred. I know because I {talked} to them!"} })
keywordHandler:addKeyword({ "talked" }, StdModule.say, { npcHandler = npcHandler, text = {"Well they don't talk like we'd do! They somehow {communicate} directly from mind to mind. This only works for plantlife though, as far as I can tell. ...", "By chance, however, I found a way to {communicate} with them, so to speak."} })
keywordHandler:addKeyword({ "communicate" }, StdModule.say, { npcHandler = npcHandler, text = {"Stranded here I was kind of desperate for food. I ate anything I could get. It gave me a bad stomach several times, I tell you.", "But the worst was the demon {root}, as I called it!"} })
keywordHandler:addKeyword({ "root" }, StdModule.say, { npcHandler = npcHandler, text = "As soon as you digest it, or rather try to, the {thing} will burrow its {roots} into your system! It will give you the {headache} of a lifetime!" })
keywordHandler:addKeyword({ "headache" }, StdModule.say, { npcHandler = npcHandler, text = {"Turned out, that's actually a good {thing}! That {thing} seems to be rather symbiotic. As the plant people told me, it will do me no harm.", "And after death I'd become the fertiliser for a neat little tree it seems! Not that I'd care when I'm dead. However the {thing} has a side {effect}."} })
keywordHandler:addKeyword({ "effect" }, StdModule.say, { npcHandler = npcHandler, text = "Remember those {roots}, that burrow into your brain? Well they allow the {priests} of the plant people to {communicate} with you. If they like to, that is." })
keywordHandler:addKeyword({ "priests" }, StdModule.say, { npcHandler = npcHandler, text = "Some of them are the only ones willing to interact with us! Without their {help} you probably won't make it to {Marrow}'s lair." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = {"Yes, they might be of {help}, but first {things} first! You'll need a demon {root} and devour it. ...", "Luckily most plant creatures here might carry one around. They are rare but eventually you might loot one of them. Good luck."} })

npcHandler:setMessage(MESSAGE_GREET, "Be greeted at this {forsaken} place!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Death to {Marrow}!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Death to {Marrow}!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
