local internalNpcName = "Thanita"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 139,
	lookHead = 77,
	lookBody = 71,
	lookLegs = 82,
	lookFeet = 71,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	-- Check if NPC can interact with the creature
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Check if the message contains "mission"
	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) == 1 and player:removeItem(140, 1) then
			npcHandler:say({
				"Oh great! Supplies from Carlin! Let me see ...<she digs into the parcel>...ahh, nothing meaningful at all, like always. Well, before I give you the password for the delivery, you have to help me! ...",
				"I have massive problems with the goblin tribe that lives here. You look strong enough to face their leader but you need to be smart to lure him out. ...",
				"I heard they don't like fire very much, maybe that's worth a try. Their beds are mostly made of straw which is known as easily inflammable. ...",
				"The entrance to their cave is at the pond south east of here.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 2)
			player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Door, 2)
			npcHandler:setTopic(playerId, 0)
		elseif player:getStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline) == 3 then
			npcHandler:say("Impressive!! I could need someone like you here at the watchtower! Okay, the password you need to tell Bunny is ' password* '. Come back and visit me if you like to!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TowerDefenceQuest.Questline, 4)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)


-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, text = "I see you have heard of {amazons} before. Well let me tell you, probably everything you heard is true. We are much stronger and tougher than people think. Also, we know how to {fight} and could teach many men how to handle a weapon. ..." })
keywordHandler:addKeyword({ "beasts" }, StdModule.say, { npcHandler = npcHandler, text = "These green, orcish raiders come in masses. Hundreds of {them}. They are worse than those goblins I have to deal with from time to time. ..." })
keywordHandler:addKeyword({ "defeat" }, StdModule.say, { npcHandler = npcHandler, text = "To get rid of {them}, you need to be quite good in different martial arts." })
keywordHandler:addKeyword({ "enem" }, StdModule.say, { npcHandler = npcHandler, text = "The {enemies} I fear most here are these nasty {orcs}." })
keywordHandler:addKeyword({ "enemies" }, StdModule.say, { npcHandler = npcHandler, text = "The {enemies} I fear most here are these nasty {orcs}." })
keywordHandler:addKeyword({ "femor hills" }, StdModule.say, { npcHandler = npcHandler, text = "Are you kidding me? This is {femor hills}. Probably one of the roughest areas in Tibia. There is nobody else could do my {job}." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, text = "To get rid of {them}, you need to be quite good in different martial arts." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm an {amazon} guard. It's my {job} to keep my eyes open and to keep {enemies} from passing by. My {job} here truely is one of the toughest. All because of these nerve-racking {beasts}." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I cannot provide you with a {mission}, I have a {mission} to fulfill myself. ..." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Thanita. Nice to meet you." })
keywordHandler:addKeyword({ "orcs" }, StdModule.say, { npcHandler = npcHandler, text = "These green, orcish raiders come in masses. Hundreds of {them}. They are worse than those goblins I have to deal with from time to time. ..." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Well, I cannot provide you with a {mission}, I have a {mission} to fulfill myself. ..." })
keywordHandler:addKeyword({ "raid" }, StdModule.say, { npcHandler = npcHandler, text = "These green, orcish raiders come in masses. Hundreds of {them}. They are worse than those goblins I have to deal with from time to time. ..." })
keywordHandler:addKeyword({ "them" }, StdModule.say, { npcHandler = npcHandler, text = "These green, orcish raiders come in masses. Hundreds of {them}. They are worse than those goblins I have to deal with from time to time. ..." })
keywordHandler:addKeyword({ "tower" }, StdModule.say, { npcHandler = npcHandler, text = "This is a watchtower of the city of carlin. From here I can see pretty much all of the surrounding lands. Hardly anybody can startle me up here. I see all {enemies} long before they can see me." })
npcHandler:setMessage(MESSAGE_GREET, "How could you sneak up on me like this? I thought you were one of {THEM}! Well, since you are not, what brings you to this wilderness?")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Take good care of yourself traveller. Would be a shame to lose such a courageous wanderer to those green monsters.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Take good care of yourself traveller. Would be a shame to lose such a courageous wanderer to those green monsters.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
