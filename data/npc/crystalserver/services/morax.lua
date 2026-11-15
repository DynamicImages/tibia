local internalNpcName = "Morax"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 289,
	lookHead = 0,
	lookBody = 95,
	lookLegs = 0,
	lookFeet = 113,
	lookAddons = 1,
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
npcHandler:setMessage(MESSAGE_GREET, "Chrzzz.... {tea}... hm? Oh - hello...")
npcHandler:setMessage(MESSAGE_FAREWELL, "Bye, yes... chrrr.. Good... bye. ...zzz")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "<mumble> ...zzz walk back...the <mumble> catalogue ..." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "...{Morax}. ...zzz ...Astrolabius." })
keywordHandler:addKeyword({ "morax" }, StdModule.say, { npcHandler = npcHandler, text = "<mumble> Me, yes? Yes." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Yes... zzz {tea}...<mumble> the {terror}... the {ancient} <mumble>... the {waters}..." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Yes... zzz {tea}...<mumble> the {terror}... the {ancient} <mumble>... the {waters}..." })
keywordHandler:addKeyword({ "task" }, StdModule.say, { npcHandler = npcHandler, text = "Yes... zzz {tea}...<mumble> the {terror}... the {ancient} <mumble>... the {waters}..." })
keywordHandler:addKeyword({ "tea" }, StdModule.say, { npcHandler = npcHandler, text = "A {cup}... of strong {tea}..." })
keywordHandler:addKeyword({ "cup" }, StdModule.say, { npcHandler = npcHandler, text = "Found one, ages ago... drank it. Ah, so good... <sigh> lost it..." })
keywordHandler:addKeyword({ "terror" }, StdModule.say, { npcHandler = npcHandler, text = "You have {killed}... <mumble> {terror}?" })
keywordHandler:addKeyword({ "killed" }, StdModule.say, { npcHandler = npcHandler, text = "Must... sleep... Kill... the {terror} sleep... Yes?" })
keywordHandler:addKeyword({ "ancient" }, StdModule.say, { npcHandler = npcHandler, text = "You were there... the {dreams} you found, {give} them to me." })
keywordHandler:addKeyword({ "dream" }, StdModule.say, { npcHandler = npcHandler, text = "You were there... the {dreams} you found, {give} them to me." })
keywordHandler:addKeyword({ "give" }, StdModule.say, { npcHandler = npcHandler, text = "Too small an amount. We require ...more, brother." })
keywordHandler:addKeyword({ "water" }, StdModule.say, { npcHandler = npcHandler, text = "The {waters} of the {city} <mumble> polluted, cut off... you must pull the {levers}... transform the {guardians}..." })
keywordHandler:addKeyword({ "levers" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"The three wheels for the central underground flows are blocked... Off the main pool they go. ...",
		"The {levers} are nearby, but guarded by the stair labyrinth... Sections are cut off from one another.... infested with beasts, now.",
	},
})
keywordHandler:addKeyword({ "guardians" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Used to ward off pests... Now, without masters... grown wild, feral... multiplied... {Waters} soiled... ...",
		"Guardian {shiversleeps} must be transformed back. But many others there now... dangerous.",
	},
})
keywordHandler:addKeyword({ "roshamuul" }, StdModule.say, { npcHandler = npcHandler, text = "The Heart of Midnight... <mumble> so beautiful... {dream}." })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "The Heart of Midnight... <mumble> so beautiful... {dream}." })
keywordHandler:addKeyword({ "shiversleeps" }, StdModule.say, { npcHandler = npcHandler, text = "Zzz... Weak... cannot control their brethren. <mumble>" })
keywordHandler:addKeyword({ "horror" }, StdModule.say, { npcHandler = npcHandler, text = "Hungry... everdying... souls...<sigh>" })
keywordHandler:addKeyword({ "sandomo" }, StdModule.say, { npcHandler = npcHandler, text = "Who...?" })
keywordHandler:addKeyword({ "inquisition" }, StdModule.say, { npcHandler = npcHandler, text = "Who...?" })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "Who...?" })
keywordHandler:addKeyword({ "leaves" }, StdModule.say, { npcHandler = npcHandler, text = "A bowl... green <mumble> wonderful taste. ...zzz..." })
keywordHandler:addKeyword({ "bed" }, StdModule.say, { npcHandler = npcHandler, text = "Temple... {bed}... a voice...path..." })
keywordHandler:addKeyword({ "nightmare" }, StdModule.say, { npcHandler = npcHandler, text = "I cannot escape them." })
keywordHandler:addKeyword({ "pendulum" }, StdModule.say, { npcHandler = npcHandler, text = "You lost ...the {pendulum}? Ah... but you hold it. Right there. It does that, yes. Go now." })
keywordHandler:addKeyword({ "solace" }, StdModule.say, { npcHandler = npcHandler, text = "Ah... if only they knew. Zzzz. ...quite versatile... chrzzz... forgotten knowledge... bsss." })
keywordHandler:addKeyword({ "essence of wishful thinking" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Purest essence... very powerful... addictive... steers thoughts and enslaves ...",
		"<mumble> ... used in the great war to deflect... <mumble> ... our doom... <sigh>",
	},
})
keywordHandler:addKeyword({ "essence of dread" }, StdModule.say, { npcHandler = npcHandler, text = "Gist of dark {dreams}... used <mumble> interrogation of test subjects <mumble> strong hallucinations <mumble> poison." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
