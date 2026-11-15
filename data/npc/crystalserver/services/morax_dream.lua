-- Wave 6 W6-D: Morax (Dream) — transcript port from s2ward Roshamuul/Upper_Roshamuul/Morax_Dream.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- DISTINCT from the sleeping Morax transcript (Roshamuul/Upper_Roshamuul/Morax.txt, NOT in this
-- remit and NOT ported here): the dream transcript's speaker is also "Morax", so the parenthetical
-- type name follows the Gnomish Operative (Catching) / Ghostland precedent and avoids colliding
-- with the existing stub data/npc/crystalserver/services/morax.lua (which registers "Morax" but
-- holds NO dialogue lines). When a spawn is ever placed, the dream-vs-sleeping state decision is
-- owed — this file is banked, no spawn placed. No outfit() — transcript-silent, use-time decision
-- (the stub morax.lua outfit was NOT copied: it is unsourced for this dream variant).
-- No shop/travel/storage wired — none sourced. The yes/no chain after the greet is wired as a
-- topic machine in the default callback (first yes -> catalogue text, second yes -> small-samples
-- text; no -> forget text). The "trick (see 'yes')" turn is wired as a plain "trick" keyword.
local internalNpcName = "Morax"
local npcType = Game.createNpcType("Morax (Dream)")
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

local function creatureSayCallback(npc, creature, type, message)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local player = Player(creature)
	local playerId = player:getId()
	local topic = npcHandler:getTopic(playerId)
	local msg = message:lower():match("^%s*(.-)%s*$")
	if msg == "no" and topic < 2 then
		npcHandler:say("Oh, well. Forget I asked. Go file those samples over there, please.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	elseif msg == "yes" and topic == 0 then
		npcHandler:say("This is capital! {Catalogue} this, please. Anything else I should see?", npc, creature)
		npcHandler:setTopic(playerId, 1)
		return true
	elseif msg == "yes" and topic == 1 then
		npcHandler:say({"Ah... well. Not bad. But those are rather small samples, aren't they? ...", "Try to find some more for my experiments. - I meant files! Er, you can keep those to tinker with if you like."}, npc, creature)
		npcHandler:setTopic(playerId, 2)
		return true
	end
	return false
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Morax Astrolabius, humble traveller and keeper of the archives of our order." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "This must have been some settlement of importance, I imagine. I wonder why the demons are here - oh well, the items we're cataloguing will {help} find out." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "As researcher and keeper of the archives, I study, record and collect potentially dangerous heretic materials and beliefs. Books, scrolls, music, fil - I am sorry, what was I saying?" })
keywordHandler:addKeyword({ "catalogue" }, StdModule.say, { npcHandler = npcHandler, text = "Why, of course. You have to file all new heretic things. It is imperative to know what we are dealing with here." })
keywordHandler:addKeyword({ "tea" }, StdModule.say, { npcHandler = npcHandler, text = "Nothing like it to keep me going. Wonderful brew. I've got a special blend around here somewhere... where did I put it now?" })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, I believe you are the assistant brother {Sandomo} promised me? You can start by cataloguing the artefacts. Fetch some more; all you can find, in fact." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, the home of our holy order. I do miss the comforts of civilisation, I confess. And my quiet study." })
keywordHandler:addKeyword({ "roshamuul" }, StdModule.say, { npcHandler = npcHandler, text = "Rosh...? Never heard of it before. It has an interesting ring to it. But let's not forget the essences we have to examine." })
keywordHandler:addKeyword({ "mine" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, yes. No doubt they mined some valuable ore or so. But why they abandoned the {mines} and their {city}, I wonder." })
keywordHandler:addKeyword({ "henricus" }, StdModule.say, { npcHandler = npcHandler, text = "Now there is someone who understands the necessity of researching the ways of the enemy! I am looking forward to showing him the results of my field studies. That will show {them}. <mutters>" })
keywordHandler:addKeyword({ "them" }, StdModule.say, { npcHandler = npcHandler, text = "I'm not saying any {names}, but you must have seen some of my brothers - staying safely in the camp and letting soldiers eradicate all new things to find? Not so very clever, to my mind." })
keywordHandler:addKeyword({ "sandomo" }, StdModule.say, { npcHandler = npcHandler, text = "Let's not talk about him, alright? Go find something to analyse." })
keywordHandler:addKeyword({ "inquisition" }, StdModule.say, { npcHandler = npcHandler, text = "We have a holy mission. I take these matters very seriously, you know. I need to find out everything about this heretic place - even if SOME people want to stop me. Huh." })
-- NOTE: "sleepwalking" is registered BEFORE "sleep": KeywordHandler matches by
-- substring in registration order, so "sleep" would otherwise shadow "sleepwalking"
-- (prover run 2: "sleepwalking" answered the "sleep" text). The reverse input is
-- safe: "sleep" does not contain "sleepwalking", so it falls through to "sleep".
keywordHandler:addKeyword({ "sleepwalking" }, StdModule.say, { npcHandler = npcHandler, text = "Superstitious talk about a perfectly normal phenomenon for a child. I grew out of it when I was your age." })
keywordHandler:addKeyword({ "sleep" }, StdModule.say, { npcHandler = npcHandler, text = "You know, since I've been here, I feel tired, but have never yet had to {sleep}! It must be something in the air." })
keywordHandler:addKeyword({ "pendulum" }, StdModule.say, { npcHandler = npcHandler, text = {"Very useful for autosuggestion and conditioning. I consider myself a little expert on the subject, as a matter of fact. ...", "Want me to show you a little {trick}?"} })
keywordHandler:addKeyword({ "trick" }, StdModule.say, { npcHandler = npcHandler, text = {"Ah, yes, a {pendulum}'s your best friend for autosuggestion and conditioning. As a matter of fact, I consider myself a little expert on the subject. ...", "Want me to show you a little maneuver?"} })

npcHandler:setMessage(MESSAGE_GREET, "Ah, it's you again. I take it you have something I should see?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Sweet dreams. Heheh.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Sweet dreams. Heheh.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
