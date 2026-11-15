local internalNpcName = "Arnold"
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

local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(10, 3000, -10)

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic", "retard", "sucker", "shut up", "ugly", "smell", "blow", "cock", "dick", "pussy", "vagina", "bitch", "nigger" }, message) then
		npcHandler:say("Take this!", npc, creature)
		local player = Player(creature)
		npc:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:addCondition(condition)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- Venore guard dialogue: leak guards-venore.ndb (shared by arnold.npc) +
-- s2ward Venore/Arnold.txt transcript. Leak wording wins; the transcript
-- resolves the leak's `*` fall-throughs (king/leader -> tibianus reply,
-- guard -> confidential) and confirms live spellings (than, centre).
-- Specific-before-general order matters: "red guard"/"silver guard" precede
-- "guard", "swamptroll"/"swampel" precede "swamp" (substring matching).
npcHandler:setMessage(MESSAGE_GREET, "LONG LIVE THE {KING}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "LONG LIVE THE {KING}!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "LONG LIVE THE {KING}!")
keywordHandler:addKeyword({ "news" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Look for the Hard Rock Tavern to learn the latest {news}." })
keywordHandler:addKeyword({ "how", "are", "you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "That's classified information!" })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask the merchants of the {city}. There are more than enough." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask the merchants of the {city}. There are more than enough." })
keywordHandler:addKeyword({ "tibianus" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Tibianus} III is our beloved {king}! He rules over {Venore} from far away Thais." })
keywordHandler:addKeyword({ "king" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Tibianus} III is our beloved {king}! He rules over {Venore} from far away Thais." })
keywordHandler:addKeyword({ "leader" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Tibianus} III is our beloved {king}! He rules over {Venore} from far away Thais." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a protector of the people of {Venore}." })
keywordHandler:addKeyword({ "red", "guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "We of the {red guard} are the special forces and town {guards}." })
keywordHandler:addKeyword({ "silver", "guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Only the best of the best serve as silver {guards}." })
keywordHandler:addKeyword({ "army" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This information is confidential." })
keywordHandler:addKeyword({ "guard" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This information is confidential." })
keywordHandler:addKeyword({ "secret", "police" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This information is confidential." })
keywordHandler:addKeyword({ "battlegroups" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I doubt you have the security clearance to ask that." })
keywordHandler:addKeyword({ "castle" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {castle} is in Thais, the crown of the kingdom." })
keywordHandler:addKeyword({ "dogs", "of", "war" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are our rolemodells." })
keywordHandler:addKeyword({ "knights", "of", "noodles" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Every {guard} dreams of becoming one of them one day." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This {city}, a member of the Thaian kingdom, is under the protection of the Thaian {army}." })
keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The harbour is to the north, the weapon market in the south, the general market to the west, and the bank to the east. You will find other shops and the Hard Rock Tavern in the centre." })
keywordHandler:addKeyword({ "swamptroll" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This hideous creatures are even more ugly than the normal trolls. They are treacherous and use several poisons." })
keywordHandler:addKeyword({ "swampel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Those elves hide in the {swamps} and are trying to kill all humans in this area." })
keywordHandler:addKeyword({ "amazon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are the best example for the results of the Carlin madness." })
keywordHandler:addKeyword({ "swamp" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {swamp} is a dangerous place and full of {monsters}, not to mention all those swampelves living at shadowthorn, {amazons}, and {swamptrolls}." })
keywordHandler:addKeyword({ "monsters" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {swamp} is full of nasty snakes and there's a dragon breeding ground somewhere in the {swamps}." })

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
