local internalNpcName = "Skip"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 217,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
}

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

-- Treasure Hunt Mission 4, fourth seal (run948, TibiaWiki
-- transcript): each parrot needs a cookie (130) to start talking,
-- then answers the number sequence 1, 2, 3, 4, 1, 7 -- the sums
-- reveal the captain's age, 47, for the Skeleton Guard. A wrong
-- number ends the conversation (new cookie to retry). Polly/Skip
-- spawns on Treasure Hunt Island are unverified/absent on the
-- serving map; spawns land with the island stamps, prover-gated.
local TreasureHunt = Storage.Quest.U8_6.TreasureHunt
local expected = {1, 2, 3, 4, 1, 7}
local answers = {{"...", "too few!"}, {"...", "...and shame."}, {"...", "...and three."}, {"...", "...ONE!"}, {"...", "...and one."}, {"...", "...TWO!"}}
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local msg = message:lower():match("^%s*(.-)%s*$")
	if msg == "hi" or msg == "hello" then
		if player:removeItem(130, 1) then
			player:setStorageValue(TreasureHunt.SkipStep, 0)
			npcHandler:say("<CRUNCH> RAAAAAH!", npc, creature)
		end
	else
		local step = player:getStorageValue(TreasureHunt.SkipStep)
		local said = tonumber(msg)
		if step >= 0 and said then
			if said == expected[step + 1] then
				npcHandler:say(answers[step + 1], npc, creature)
				step = step + 1
				player:setStorageValue(TreasureHunt.SkipStep, step)
				if step == 6 then
					npcHandler:say("Get lofft! CAAAW!", npc, creature)
				end
			else
				player:setStorageValue(TreasureHunt.SkipStep, -1)
				npcHandler:say("CAAAW!", npc, creature)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
