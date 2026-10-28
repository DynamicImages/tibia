local internalNpcName = "Roughington"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 21,
	lookBody = 57,
	lookLegs = 99,
	lookFeet = 57,
	lookAddons = 1,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Transcript dialogue (fandom, Phase 3 Worker B, transferred from the
	-- legacy mirror data/npc/scripts/Roughington.lua to this serving file;
	-- crystal (npc, creature, type, message) signature, MsgContains style).
	-- 'fight' has no transcript pair and is NOT wired; arena mechanics
	-- (counts, teams, stakes handling) are OPEN, dialogue only.
	if MsgContains(message, "explain") then
		npcHandler:say("I can give you details about the fighting {rules} for each mode, explain how to {initiate} a fight. I can also give you information on {prizes}.", npc, creature)
	elseif MsgContains(message, "rules") then
		npcHandler:say({
			"First rule: every kill is justified in the arena. Otherwise, the PvP rules of your world will apply to the arena on your world.",
			"As for the rest of the rules, the most important thing to know is that there is a time limit for each fight as well as right before a match.",
			"After the fight has been {initiated} by giving me the necessary details, a timer will be started.",
			"A fight is won if either only one player is left or only one team (at least one member of the team still standing at the end of a fight).",
			"The fight will be canceled if the predetermined number of players for a fight does not show up in the anteroom.",
			"If a fight is in progress but takes too long or no clear winner could be termined (this includes team fights were at least one member of both teams is still standing), it will be canceled as well.",
		}, npc, creature)
	elseif MsgContains(message, "initiate") then
		npcHandler:say({
			"Every premium player can participate in the arena. To initiate the arena, just talk to me and tell me if you want to play last man standing or a team deathmatch.",
			"If the arena is not currently occupied you will then be able to tell me how many players will take part. You can also create one-on-one matches in both modes by adding only 2 players.",
			"If you opted for a team deathmatch, you will have to select the members for each team by telling me the correct names.",
			"After that you will have to specify the stakes for the fight.",
		}, npc, creature)
	elseif MsgContains(message, "prizes") then
		npcHandler:say("I can give you information on {stakes} or how the prize money will be {split} in last man standing or team deathmatch mode.", npc, creature)
	elseif MsgContains(message, "stakes") then
		npcHandler:say({
			"Depending on the stake the initiating player has determined for a fight, each player will have to have this amount of gold on his or her bank account to take part.",
			"As soon as the match starts (not while waiting or by entering an anteroom after the fight has been initiated), the money will be deducted.",
			"Together, these stakes will add to the prize money, which will either go to the single winner of a last man standing fight or to the winning team in a team deathmatch.",
			"If the match cannot be finished within the time limit, this money will be lost!",
		}, npc, creature)
	elseif MsgContains(message, "split") then
		npcHandler:say({
			"In a last man standing fight, the prize money which consists of all stakes of each player together, will go to the last player standing.",
			"In a team deathmatch this money is split evenly among each player of the winning team (please note that the final share will be rounded down in case of uneven splits).",
			"If a winning team consists of 5 players and only 2 members are still standing at the end of a fight, the money will still be split among all 5 members of the team.",
		}, npc, creature)
	elseif MsgContains(message, "job") then
		npcHandler:say("Got to keep the blood in the arena flowing and the hearts of the spectators pumping!", npc, creature)
	elseif MsgContains(message, "name") then
		npcHandler:say("Roughington, greetings.", npc, creature)
	elseif MsgContains(message, "time") then
		npcHandler:say("Well, I don't have much of it and that's a fact. So hurry up and setup a fight!", npc, creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "We both know it's the thrill of combat you're here for, so let's get to it. Just tell me if you're ready to {fight} or if you need me to {explain} everything to you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good fight, good night.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
