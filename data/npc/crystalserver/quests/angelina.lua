local internalNpcName = "Angelina"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 136,
	lookHead = 57,
	lookBody = 117,
	lookLegs = 118,
	lookFeet = 114,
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

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) < 1 then

-- npc-converter additions (add-only merge; per-line provenance in report.md)
keywordHandler:addKeyword({ "cathedral" }, StdModule.say, { npcHandler = npcHandler, text = "The {cathedral} was meant to be a centre of piety and believe. A prayer to the {gods} that had become solid. ..." })
keywordHandler:addKeyword({ "cult" }, StdModule.say, { npcHandler = npcHandler, text = "The {cult} is secretly looking for the unsatisfied, disgrunteled and poor. Its members promise such sad individuals wealth, revenge and a cause. ..." })
keywordHandler:addKeyword({ "humble path" }, StdModule.say, { npcHandler = npcHandler, text = "There are no records about the foundation of this order, and it is unknown where its '{monks}' come from. Yet, travellers told us that they are living near the remains of the dark {cathedral}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am a priestess and I travelled here to learn about that order of the {humble path} I heard about. ..." })
		npcHandler:setMessage(MESSAGE_GREET, "The {gods} must be praised that I am finally saved. I do not have many worldly possessions, but please accept a small reward, do you?")
	elseif player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) >= 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Thanks for saving my life! Should I teleport you out of the Dark {Cathedral}?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Ported from the legacy script: she teleports you out of the Dark Cathedral cell, free of charge.
	if MsgContains(message, "teleport") then
		npcHandler:say("I am still gathering my strength for a teleport home, but some {power} already has returned. Do you wish to be teleported out of this cell?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "yes") then
		npcHandler:setTopic(playerId, 0)
		player:teleportTo(Position(32626, 32402, 10))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	elseif MsgContains(message, "yes") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand) < 1 then
			npcHandler:say("I will tell you a small secret now. My friend Lynda in {Thais} can create a blessed wand. Greet her from me, maybe she will aid you.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonWand, 1)
			player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1)
		end
	end

	return true
end

npcHandler:setMessage(MESSAGE_FAREWELL, "May the {gods} bless you.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the {gods} bless you.")

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- Classic dialogue ported from Angelina.lua (dialect-shadow sweep):
-- the crystal file answered none of these; wording is the classic's own.
keywordHandler:addKeyword({ "prisoner" }, StdModule.say, { npcHandler = npcHandler, text = "I think Lorbas liked the idea to 'convert' me to their twisted {cult} and saw it as a test for their leaders. Now that the magic symbols are turned off, I will gather my strength within some hours and teleport to safety." })
keywordHandler:addKeyword({ "humble" }, StdModule.say, { npcHandler = npcHandler, text = "There are no records about the foundation of this order, and it is unknown where its '{monks}' come from. Yet, travellers told us that they are living near the remains of the dark {cathedral}." })
keywordHandler:addKeyword({ "path" }, StdModule.say, { npcHandler = npcHandler, text = "There are no records about the foundation of this order, and it is unknown where its '{monks}' come from. Yet, travellers told us that they are living near the remains of the dark {cathedral}." })
keywordHandler:addKeyword({ "monk" }, StdModule.say, { npcHandler = npcHandler, text = "I learnt that these {monks} are impostors that use false promises to lure unwary ones into the arms of their strange {cult} which seems to have more political than religious agendas." })
keywordHandler:addKeyword({ "power" }, StdModule.say, { npcHandler = npcHandler, text = "I have no idea who is the mastermind behind all this, but it seems too big and too well organised to be the work of only a handful of false {monks}." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, text = "The {king} is a wise ruler but his realm is large and we all need to work hard to make the world a better place." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Sadly the trade barons care more about wealth than the {gods}." })
keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Many see {Thais} as a fallen city but it is only the loudness of an ugly minority that gives people this impression." })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "The druids have their own way to interpret the {gods}' will and this has to be respected." })
keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "The downfall of some of the most noble knights there should serve us as a warning to stay on guard for the evil that wants to lure us on the wrong {path}." })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, text = "I would love to discuss the teachings of the {gods} with you but this is neither the time nor the place." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "We all have to help to make this world a better place." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} carry bitterness and pain in their souls. But it is them that have forgotten about the {gods} and not the other way around." })
keywordHandler:addKeyword({ "dwarves" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} carry bitterness and pain in their souls. But it is them that have forgotten about the {gods} and not the other way around." })
keywordHandler:addKeyword({ "dwarfs" }, StdModule.say, { npcHandler = npcHandler, text = "The {dwarves} carry bitterness and pain in their souls. But it is them that have forgotten about the {gods} and not the other way around." })
keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "The {elves} have lost their balance and identity. In this unstable state they can easily be misled or might draw the wrong conclusions." })
keywordHandler:addKeyword({ "elves" }, StdModule.say, { npcHandler = npcHandler, text = "The {elves} have lost their balance and identity. In this unstable state they can easily be misled or might draw the wrong conclusions." })
keywordHandler:addKeyword({ "elfs" }, StdModule.say, { npcHandler = npcHandler, text = "The {elves} have lost their balance and identity. In this unstable state they can easily be misled or might draw the wrong conclusions." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, text = "A far away continent that will widen our view of the wonders the {gods} provide us with." })
keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "I know only little about the teachings of Daraman but as far as I heard they concentrate too much on the single individual instead on the world as a whole." })
keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "This city is the best example where godless philosophies might lead to." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, text = "He is only one of the many servants of the evil. Eventually he will fall but there will be others to take his place." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, text = "One day this weapon will be unearthed and then it will be wielded against the servants of the evil." })
keywordHandler:addKeyword({ "assassin" }, StdModule.say, { npcHandler = npcHandler, text = "The {assassins} are the eyes and the long arm of this damnable {cult}. They eliminate the enemies and those who found out too much about their plans. Be aware of that and always watch your back." })
keywordHandler:addKeyword({ "dark monk" }, StdModule.say, { npcHandler = npcHandler, text = "The dark {monks} are the teachers and seducers of this {cult}. They work covertly in the cities and train thieves and {assassins} in the underground base here." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
