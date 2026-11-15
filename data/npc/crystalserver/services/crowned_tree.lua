local internalNpcName = "Crowned Tree"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 3634,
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

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hail, traveller. You are still living, aren't you?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, friend.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "There is no need for {names} in this realm anymore. Even if I would I tell you my {name}, you'd not neither able to fully understand nor pronounce it." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Well, now... I'm a tree. So." })
keywordHandler:addKeyword({ "corruption" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"A great sorrow that befell this land a long time ago. What you see down here is the final stage of this {corruption}, spreading all over this continent. ...",
		"Its roots are in the core of the land, it thrives and threatens all living things. Ought to be the end of all but something can be done. Elsewhere it can still be fought and contained, alas, t'is not the place nor the time.",
	},
})
keywordHandler:addKeyword({ "plague" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"A great sorrow that befell this land a long time ago. What you see down here is the final stage of this {corruption}, spreading all over this continent. ...",
		"Its roots are in the core of the land, it thrives and threatens all living things. Ought to be the end of all but something can be done. Elsewhere it can still be fought and contained, alas, t'is not the place nor the time.",
	},
})
keywordHandler:addKeyword({ "warmth" }, StdModule.say, { npcHandler = npcHandler, text = "At the core of everything that is life, there is {warmth}. Not even the suns can touch the furthest reaches of the deep sea, yet life can thrive in the darkest corner be there only {warmth}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "No mortal {kings} in this realm." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
