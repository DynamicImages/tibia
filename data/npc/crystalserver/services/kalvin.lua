local internalNpcName = "Kalvin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 115,
	lookBody = 117,
	lookLegs = 120,
	lookFeet = 126,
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
npcHandler:setMessage(MESSAGE_GREET, "Be greeted, |PLAYERNAME|! If you need information about {outfits}, I'm your man.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm an apprentice of {Hugo}. My current task is to inform everyone about our summer collection." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My {name} is Kalvin." })
keywordHandler:addKeyword({ "hugo" }, StdModule.say, { npcHandler = npcHandler, text = "I hope that one day I will have grand visions, too." })
keywordHandler:addKeyword({ "outfit" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, I can tell you all about the newest range of patterns! There are, all in all, four free {outfits}, seven premium {outfits}, and nine {quest} {outfits}." })
keywordHandler:addKeyword({ "addons" }, StdModule.say, { npcHandler = npcHandler, text = "{Addons} are usually accessories. Each {outfit} has two {addons} which can be worn only together with this {outfit}. All {addons} have to be earned through {quests}." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "Many addon {quests} require that a number of ingredients are collected." })
keywordHandler:addKeyword({ "irmana" }, StdModule.say, { npcHandler = npcHandler, text = "<blushes> Such a beautiful and charming lady." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "If you spend your time fighting monsters and need that little extra protection, this well-armored {outfit} is great for you. {Addons} are usually awarded by {knight} guilds." })
keywordHandler:addKeyword({ "hunter" }, StdModule.say, { npcHandler = npcHandler, text = "A light and comfortable ranger {outfit} which every paladin simply loves to wear. If you are looking to earn {addons} for this {outfit}, a good place to start would be the paladin guild in Thais." })
keywordHandler:addKeyword({ "mage" }, StdModule.say, { npcHandler = npcHandler, text = "Great for wise old male {mages} as well as for pretty enchantresses. If you are looking to earn {addons}, ladies should take a stroll in Port Hope, whereas elders should explore the Dark Cathedral." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, text = "Your basic starter {outfit} - simple, but practical. If you are looking to earn {addons} for this {outfit}, you should walk around Thais and look for {citizens} wearing a hat or a backpack." })
keywordHandler:addKeyword({ "nobleman" }, StdModule.say, { npcHandler = npcHandler, text = "One of our finest pieces. If you have the money and wish to show how wealthy and noble you are, this is the {outfit} for you. We also create {addons} especially for you, right here." })
keywordHandler:addKeyword({ "summoner" }, StdModule.say, { npcHandler = npcHandler, text = "Great for young {mages} and ladies who love witchcraft. If you are looking to earn {addons}, gentlemen should take a stroll in Port Hope, whereas ladies should explore the Dark Cathedral." })
keywordHandler:addKeyword({ "warrior" }, StdModule.say, { npcHandler = npcHandler, text = "The lighter version of the {knight} {outfit} is great if you want to save stamina and maintain agility. {Addons} are usually awarded by {knight} guilds." })
keywordHandler:addKeyword({ "barbarian" }, StdModule.say, { npcHandler = npcHandler, text = "This {outfit} stands for raw power, battle cries and lack of manners. I heard that there are a few {barbarians} living near Northport. They might just be able to provide fitting {addons}." })
keywordHandler:addKeyword({ "wizard" }, StdModule.say, { npcHandler = npcHandler, text = "Are you feeling evil today? This {outfit} is fitting for {mages} pursuing the dark side of sorcery. Shunned by the magic academy of Edron, you might find {wizards} hiding near Thais." })
keywordHandler:addKeyword({ "oriental" }, StdModule.say, { npcHandler = npcHandler, text = "This comfortable, yet fashionable {outfit} will create the romantic mood of Thousand and One Nights. A good place to look around for {addons} are naturally Darama and Ankrahmun." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "Nature-loving and peaceful {druids} might like this {outfit}, especially the beastlike {addons}. I heard there is a {druid} living near Ab'Dendriel, who might be able to provide fitting {addons}." })
keywordHandler:addKeyword({ "pirate" }, StdModule.say, { npcHandler = npcHandler, text = "Yo ho ho and a bottle of rum! If you love the {pirate} way of life and sneer at landlubbers, this might be the right {outfit} for you. {Pirates} are said to roam the Shattered Isles..." })
keywordHandler:addKeyword({ "assassin" }, StdModule.say, { npcHandler = npcHandler, text = "Mysterious and lethal, {assassins} are hard to find and almost impossible to befriend. I know of one {assassin} hiding away on the Daramian Plague Spire. If you are lucky, he won't kill you." })
keywordHandler:addKeyword({ "beggar" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, {Hugo} is working on designing this look. He might need some inspiration, so if you have some time to spare, don't hesitate to contribute some ideas to him." })
keywordHandler:addKeyword({ "norseman" }, StdModule.say, { npcHandler = npcHandler, text = "This cosy {outfit} will keep you warm in the deepest winters. The inhabitants of Svargrond use it to travel around their frozen islands." })
keywordHandler:addKeyword({ "shaman" }, StdModule.say, { npcHandler = npcHandler, text = "If you have seen everything and worn every look, this {outfit} will put the icing on your cake. Maybe you can earn it by becoming the apprentice of a {shaman}... or voodoo priest." })
keywordHandler:addKeyword({ "jester" }, StdModule.say, { npcHandler = npcHandler, text = "You really want to look like a {jester}?? Well, then you should go visit Bozo. Maybe you are foolish enough to join his newly founded fools guild. Normally, you find him at the castle in Thais." })
keywordHandler:addKeyword({ "yalaharian" }, StdModule.say, { npcHandler = npcHandler, text = "The people travel to Yalahar and come back with these fancy clothings. One of them told me that the Edron Academy is sending people to this ancient city." })
keywordHandler:addKeyword({ "nightmare" }, StdModule.say, { npcHandler = npcHandler, text = "This noble order vanished a long time ago. They were once located at the Plains of Havoc. Maybe you can find some hints about their remains if you go there. But be careful, it is a very dangerous area!" })
keywordHandler:addKeyword({ "brotherhood of bones" }, StdModule.say, { npcHandler = npcHandler, text = "They were the followers of Goshnar, the king of necromancy. They fought the {Nightmare} {Knights} without knowing any limits. It might be a foolish thing to look for them but if you are interested, the Plains of Havoc are a good start." })

-- npcType registering the npcConfig table
npcType:register(npcConfig)
