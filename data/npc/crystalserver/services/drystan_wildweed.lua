local internalNpcName = "Drystan Wildweed"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 144,
	lookHead = 79,
	lookBody = 62,
	lookLegs = 97,
	lookFeet = 118,
	lookAddons = 3,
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
npcHandler:setMessage(MESSAGE_GREET, "Greetings. Have you eliminated the {glooth} bandits?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Drystan Wildweed." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a druid, a guardian of nature. And especially I'm the warden of these caves." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "It's exactly 2:28 am." })
keywordHandler:addKeyword({ "glooth" }, StdModule.say, { npcHandler = npcHandler, text = "This is a slimy substance which is produced by the {glooth} worms. It was a driving force for the progress in Rathleton. In the city they say that it has great potential but in my view the {risks} outweigh the benefit by far." })
keywordHandler:addKeyword({ "risks" }, StdModule.say, { npcHandler = npcHandler, text = "The {glooth} has strange and sometimes negative side effects on plants and animals. Though it seems to be of natural origin I consider it a danger. Perhaps it is not so natural in the end." })
keywordHandler:addKeyword({ "statues" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I know them. I discovered this hidden cave during one of my rambles through the tunnels. I read the strange inscriptions but I never felt the urge to comply with their requests." })
keywordHandler:addKeyword({ "mutate" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, in these caves it seems to change in a strange way. There is a scientist who came here once to research this phenomenon. I guess her {name} is Georgia Rainbird. If you find her, she might tell you more." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Some utterly annoying rascals rove about in these tunnels. They are stealing {glooth} based weaponry and devastate the flora and fauna down here. They threaten the natural balance. Would you go and eliminate some for me?" })
keywordHandler:addKeyword({ "thieves" }, StdModule.say, { npcHandler = npcHandler, text = "Some utterly annoying rascals rove about in these tunnels. They are stealing {glooth} based weaponry and devastate the flora and fauna down here. They threaten the natural balance. Would you go and eliminate some for me?" })
keywordHandler:addKeyword({ "blessing" }, StdModule.say, { npcHandler = npcHandler, text = "A {blessing} often goes along with some sort of ritual cleansing. Perhaps a vial of {holy water} could help you." })
keywordHandler:addKeyword({ "holy water" }, StdModule.say, { npcHandler = npcHandler, text = "You are lucky. Just this morning I consecrated some water for a healing ritual. I think I have a vial to spare." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
