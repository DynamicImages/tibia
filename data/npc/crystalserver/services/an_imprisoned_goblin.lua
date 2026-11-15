local internalNpcName = "An Imprisoned Goblin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 61,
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

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "What want with starving {goblin}, hu-man?")
npcHandler:setMessage(MESSAGE_FAREWELL, "All go away.")
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "{Name} {lost} in sorrow! Took new one to show tragic fate of goblinkind! Garamor Avolok Tor-Mazak!" })
keywordHandler:addKeyword({ "goblin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Once, {goblins} stupid and greedy like rest of this world! But then, {Frog} God gave vision to {Sugatrap} how to progress. Went to holy mountain! Grew {goblin} civilization! Peace! Plenty! Harmony! ...",
		"But alas, {goblins} {lost} greatness again, devoured by insatiable {ogre} appetite for {goblin} flesh.",
	},
})
keywordHandler:addKeyword({ "ogre" }, StdModule.say, { npcHandler = npcHandler, text = "Bane of {goblins}! Maybe sent to punish us? But why? All we know, they greedy, and they enslave and eat {goblins}. Horrible fate!" })
keywordHandler:addKeyword({ "grubokk" }, StdModule.say, { npcHandler = npcHandler, text = "Him worst of all {ogres}. Him put me here to starve to death. Him happy to torment {goblins}. Him poison {goblin} food, me certain of it! And him eat {goblins}." })
keywordHandler:addKeyword({ "frog" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Not enough for all people! Some very, very weak in lower tunnels. Only I enough strength to talk! ...",
		"Need - hmmm - yes, need twenty for all of us to at least have a little bite and spread word of {revolt}!",
	},
})
keywordHandler:addKeyword({ "revolt" }, StdModule.say, { npcHandler = npcHandler, text = "{Goblins} need strength and weapons for that, hu-man!" })
keywordHandler:addKeyword({ "city" }, StdModule.say, { npcHandler = npcHandler, text = "I remember when last great {goblin} clans still lived there. These days, hunger lives in {goblin} {city}. {Goblins} weak, not can eat, always hunted by {ogres} if leave small secret tunnels. Made to work as slaves in {mines} or in {ogre} camp if caught!" })
keywordHandler:addKeyword({ "sugatrap" }, StdModule.say, { npcHandler = npcHandler, text = "Long time ago, he given vision by {Frog} God, and founded hidden {city} of {goblins}. Free {goblins}! First among equals he was! But great times long gone. All devastated by greedy {ogres}." })
keywordHandler:addKeyword({ "swordfish" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Him best friend of {Sugatrap}. Found {city} founding stone, and him become protector of {city}. ...",
		"Many great deeds defending first {goblin} generations from hungry {ogres} poking around in mountains! Long we safe because of him!",
	},
})
keywordHandler:addKeyword({ "riddle" }, StdModule.say, { npcHandler = npcHandler, text = "You not know answer. It unsolvable. Classic paradox!" })
keywordHandler:addKeyword({ "mines" }, StdModule.say, { npcHandler = npcHandler, text = "Slavery! Poor {goblins} dig through hard earth for precious stones and {crystals}, all for greedy {ogres}." })
keywordHandler:addKeyword({ "crystals" }, StdModule.say, { npcHandler = npcHandler, text = "Holy {crystals} to us, but not as holy to {ogre} brutes! Have to give {crystals} or die in dirt." })
keywordHandler:addKeyword({ "hammer" }, StdModule.say, { npcHandler = npcHandler, text = "{Hammers} heavy. Some {goblins} stole {ogre} {hammers} and brought, but not strength enough to wield." })
keywordHandler:addKeyword({ "salt" }, StdModule.say, { npcHandler = npcHandler, text = "Poison! Always very near, very near. Poor {goblins} die fast if touch it or drink it. {Ogres} cruel, make us mine near {salt} lakes, not give us enough fresh water." })
keywordHandler:addKeyword({ "onyx" }, StdModule.say, { npcHandler = npcHandler, text = "Molten earth from fall of {Frog} God from sky. {Ogres} think {onyx} is talisman against danger, so they want {onyx} all for themselves. Many {goblins} died to dig up {onyx}." })
keywordHandler:addKeyword({ "obsidian" }, StdModule.say, { npcHandler = npcHandler, text = "Holy earth! Cooled fall of {Frog} God when he fell from sky! Chilled Fire Snake, kept evil away for many many millennia! You not know this?? Humans strange!" })
keywordHandler:addKeyword({ "library" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"Defiled by {ogres} crashing through mountain ceiling. Trampled bookshelves and {goblins}, tore up scrolls and books! Sad, sad day! ...",
		"But one day, this {library} be rebuilt, and known throughout goblinhood! If ever manage to break free, will not stay in hiding, will bring enlightenment to other {goblins}!",
	},
})
keywordHandler:addKeyword({ "imprisoned" }, StdModule.say, { npcHandler = npcHandler, text = "Got sealed in as example to others, without food or water! Me left here to die! But wait for {help}! Pray to {Frog} God that it will come!" })
keywordHandler:addKeyword({ "lost" }, StdModule.say, { npcHandler = npcHandler, text = "We all {lost} here, hu-man. What you {lost} in particular, if not mind?" })
keywordHandler:addKeyword({ "password" }, StdModule.say, { npcHandler = npcHandler, text = "<looks at you askance> Why ask when no need? You presume much, hu-man! {Goblins} learned to not trust unnecessarily." })
keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, text = "You {help}? You come from Golozo Taku Narkat Kash Bartak Har-Alhad?" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You {help}? You come from Golozo Taku Narkat Kash Bartak Har-Alhad?" })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
