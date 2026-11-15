local internalNpcName = "Sylvester"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 131,
	lookHead = 113,
	lookBody = 113,
	lookLegs = 113,
	lookFeet = 115,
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

keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Visit Tibia's shopkeepers to {buy} their fine wares." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Visit Tibia's shopkeepers to {buy} their fine wares." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "It's my duty to protect the {city}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Behave while in the {city} or we get you! Do you want to know where to find a shop or a guild?" })

local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(10, 3000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic", "retard", "sucker", "shut up", "ugly", "smell", "blow", "cock", "dick", "pussy", "vagina", "bitch", "nigger" }, message) then
		npcHandler:say("Take this!", npc, creature)
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addCondition(condition)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE KING!")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
