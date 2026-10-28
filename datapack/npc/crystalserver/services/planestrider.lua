-- Wave 6 W6-D: Planestrider — transcript port from s2ward Roshamuul/The_Cube_(Location)/Planestrider.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- The transcript is a LINEAR yes/no script, not flat keywords: each yes/no answer depends on
-- the previous answer. It is wired as a topic machine in the default callback (exact "yes"/"no"
-- only; any yes/no outside the scripted step stays silent rather than inventing a line).
-- The transcript's opening line (before any Player turn) is an idle voice line, wired as voices.
-- No farewell/bye turn exists in the transcript, so no MESSAGE_FAREWELL is set here.
local internalNpcName = "Planestrider"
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

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "I am and never was. The first final piece of a puzzle, put back into its box. But how many boxes are there, how many will there ever be? All of them. There will be all of them." },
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
	if topic == 0 and msg == "no" then
		npcHandler:say("Whatever you say, this *is* the point of no return. For me at least. I can tell you what you want to hear of course, or... I can just go on as I see fit. Any objections?", npc, creature)
		npcHandler:setTopic(playerId, 1)
		return true
	elseif topic == 1 and msg == "yes" then
		npcHandler:say({"As if I would actually offer you any options. It is as it is and there's nothing more I can do here anyway. I tried to make you stop, I threw in all obstacles into your way that I could think of. ...", "But were you satisfied? No. Of course not. An insatiable thirst for - what was it you seek, knowledge? Secrets? Or are you one of those who just want to know who or what was lurking behind all this?"}, npc, creature)
		npcHandler:setTopic(playerId, 2)
		return true
	elseif topic == 2 and msg == "no" then
		npcHandler:say({"Again, your opinion here has no weight amidst the things we have now set in motion. Together, you and I. Out of respect for your endeavour I will, however, continue. ...", "You're not too late, neither are you too soon and you're most certainly not right on time. ...", "You are a part of this, just like me, and while you were keen to put your nose where you shouldn't, you - same as I - also accomplished everything you were asked to. ...", "I talk to you at exactly the moment you were meant to hear it, more or less. At a certain point I realised that getting you to do certain things in a certain order required nothing but patience. ...", "I didn't even need a secret password! You, however, did. You were searching for passwords, codes and hidden meanings like your life would depend on it. ...", "So, finally, here you are. In one of my own planes. On my turf, breaking my rules. You just couldn't stop, could you?"}, npc, creature)
		npcHandler:setTopic(playerId, 3)
		return true
	elseif topic == 3 and msg == "yes" then
		npcHandler:say({"Well, either way, you're here now and you wiped my physical existence from every dimension you gained access to. ...", "However, in doing so, you have also helped me materialise in a completely different form outside of these bounds. ...", "I continue to exist, I simply do. As the Planestrider was always connected to planes beyond. By now countless stories have been told, images have been made, discussions have been had - I exist and there is nothing you can do about it, can you?"}, npc, creature)
		npcHandler:setTopic(playerId, 4)
		return true
	elseif topic == 4 and msg == "yes" then
		npcHandler:say({"Sure. And the Planestrider itself? Of course it's more than just an individual now, or even a single being at all- it's an idea, a metaphor. ...", "And behind all the puzzles, the challenges, the cryptic riddles... have you ever truly imagined who or what's behind all this, what actually hid all these secrets in the first place? ...", "Then ask yourself what created this world? What has truly created this world? Yes... you know it. You knew it the whole time. We both do. The only difference is that I do because I'm meant to. ...", "There won't be any satisfying answers here, it simply wouldn't be possible. But you already know that. If you're honest to yourself... you actually anticipated it, didn't you?"}, npc, creature)
		npcHandler:setTopic(playerId, 5)
		return true
	elseif topic == 5 and msg == "yes" then
		npcHandler:say({"As for your very own destination, I assume this world has other plans for you. There is no such thing as destiny but some things have been laid out for you well before you even came across them. ...", "There will be other paths for you to pursue and it's your task alone to try and succeed. ...", "Our paths finally cross and our time 'together' has come to an end. For you, my part ends here. No longer can I predict yours in the same way I could in the past. Your resilience truly earned my respect, however. ...", "And so my last words to you, which will undoubtedly be repeated countlessly in the future together with everything else the Planestrider has said and done, are: I'm glad you exist, Planegazer."}, npc, creature)
		npcHandler:setTopic(playerId, 6)
		return true
	end
	return false
end

npcHandler:setMessage(MESSAGE_GREET, "See, all of this is being repeated. Are you satisfied? Has everything turned out as you hoped it would? No?")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
