local internalNpcName = "Skeleton Guard"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 37,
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
-- transcript): the guard asks the captain's age; 47 (from Polly
-- and Skip) opens the way to the treasure chamber. The chamber
-- teleporter tile is unverified on the serving map, so passing
-- records GuardPassed and the teleport lands with the island
-- stamps/spawns in a prover-up window.
local TreasureHunt = Storage.Quest.U8_6.TreasureHunt
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local msg = message:lower():match("^%s*(.-)%s*$")
	if msg == "47" then
		player:setStorageValue(TreasureHunt.GuardPassed, 1)
		npcHandler:say({"Your answer iiiiiiisss ...", "RIGHT! Get in, mate!"}, npc, creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "How old is the Captain, mate?")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
