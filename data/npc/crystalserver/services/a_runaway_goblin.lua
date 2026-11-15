-- Wave 6 W6-D: A Runaway Goblin — transcript port from s2ward Krailos/Krailos_Steppe/A_Runaway_Goblin.txt.
-- No leak .npc file exists for this NPC (leak-first check 2026-10-27).
-- No outfit() — transcript-silent, use-time decision. No shop/travel/storage wired — none sourced.
-- OPEN (state-gated, no storage keys in transcript — never invented): the "hi (after quest)"
-- greet and the "lost (after quest)" turn differ from the initial versions wired below.
local internalNpcName = "A Runaway Goblin"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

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

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Oh, kind hu-man asks for {goblin} {name}! But too dangerous, am sought {goblin}! {Ogres} must not know!" })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "Am, er, purveyor of things! Yes! Bring stuff where needed, discreetly-like! Heheh!" })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, text = "{Time} for hu-man to go away? Yes indeed!" })
keywordHandler:addKeyword({ "password" }, StdModule.say, { npcHandler = npcHandler, text = "<looks owlishly at you> Pass word of what, hu-man?" })
keywordHandler:addKeyword({ "lost" }, StdModule.say, { npcHandler = npcHandler, text = "Huh! You think I born yesterday, hu-man? Go get new {password}!" })
keywordHandler:addKeyword({ "nibble" }, StdModule.say, { npcHandler = npcHandler, text = "Ahhh! You spoke to Golozo Taku Narkat Kash Bartak Har-Alhad! Him still alive, that good news!" })
keywordHandler:addKeyword({ "exile" }, StdModule.say, { npcHandler = npcHandler, text = "Holy {goblin}, going about daaaaaangerous business. <winks>" })
keywordHandler:addKeyword({ "runaway" }, StdModule.say, { npcHandler = npcHandler, text = "Yes! Not stay at {ogre} camp! Not wait to become tasty {goblin} soup, oh no! Not want to wipe hairy {ogre} backside, no no no!" })
keywordHandler:addKeyword({ "imprisoned" }, StdModule.say, { npcHandler = npcHandler, text = "Garamor Avolok Tor-Mazak, him good {goblin}, but too much thinking and too little food!" })
-- NOTE: the three long goblin names are wired as fragment lists, NOT single hyphenated
-- strings: KeywordNode:checkMessage runs string.find without the plain flag, so "-" in a
-- keyword acts as a Lua-pattern quantifier and the hyphenated phrase never matches
-- (prover run 2: all three answered silence). Fragments must all occur in order, which
-- matches the spoken hyphenated phrase exactly.
keywordHandler:addKeyword({ "golozo", "taku", "narkat", "kash", "bartak", "har", "alhad" }, StdModule.say, { npcHandler = npcHandler, text = "Please stop trying to say {name} correctly, hu-man. You no {goblin}." })
keywordHandler:addKeyword({ "garamor", "avolok", "tor", "mazak" }, StdModule.say, { npcHandler = npcHandler, text = "Nice try, hu-man. But hu-man hear not all there is to hear. Need {goblin} ears!" })
keywordHandler:addKeyword({ "nemmo", "tokrok", "argkaz", "ar", "vanda", "ho'memot" }, StdModule.say, { npcHandler = npcHandler, text = "Holy {goblin}, going about daaaaaangerous business. <winks>" })
keywordHandler:addKeyword({ "larek" }, StdModule.say, { npcHandler = npcHandler, text = "Huh, hu-man who not know how to run. Too busy scribbling down things. Now has to make {ogre} cookies or become one himself!" })
keywordHandler:addKeyword({ "vuzrog" }, StdModule.say, { npcHandler = npcHandler, text = "Big gobbler of sweet. Here free tip for you, hu-man. Throw cookie into air to keep him busy while flee! Heheh." })
keywordHandler:addKeyword({ "ghorza" }, StdModule.say, { npcHandler = npcHandler, text = "Shaman {ogre}? She no bother. Dancing around cactus tree, not see small {goblin}, heheh." })
keywordHandler:addKeyword({ "sugatrap" }, StdModule.say, { npcHandler = npcHandler, text = "Greatest {goblin} ever lived! Founded new era of goblinkind, golden age of democracy and philosophy! All gone now that {ogres} enslave and kill {goblins}, tragic." })
keywordHandler:addKeyword({ "hopgoblin" }, StdModule.say, { npcHandler = npcHandler, text = {"Ah, classic {goblin} philosopher and great shaman to Frog God, great teller of funny and wise stories for {goblin} edification! ...", "He told riddle to {ogre} to confound, so many {goblins} could escape through tunnels! When {ogre} not know answer, got angry and bashed in {hopgoblin}'s head, broke his {staff}! ...", "Saaaad day for goblinkind! Will not see likes of him again! <sniff>"} })
keywordHandler:addKeyword({ "swordfish" }, StdModule.say, { npcHandler = npcHandler, text = {"Him fellow friend of {Sugatrap}! Him nimble, quick on feet and good swimmer, fastest runner of his {time}! Him scout for clan, him the one who fell over founding stone of {goblin} city! ...", "Him protector of city then and always, even in death! Him spirit conceal secret passages and make ground give way beneath heavy {ogres}, heheh! Proud to be of his kin I am!"} })
keywordHandler:addKeyword({ "goblin" }, StdModule.say, { npcHandler = npcHandler, text = "Very perspicacious hu-man!" })
keywordHandler:addKeyword({ "ogre" }, StdModule.say, { npcHandler = npcHandler, text = "Urgh, {ogre} smell baaad! Like rotten rat cheese and dragon eggs! Terrible day for {goblins} when {ogres} found us! Slavery, sadness, sorrow!" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, text = "<puts finger to his lips>" })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "<puts finger to his lips>" })
keywordHandler:addKeyword({ "weapon" }, StdModule.say, { npcHandler = npcHandler, text = "<puts finger to his lips>" })
keywordHandler:addKeyword({ "lance" }, StdModule.say, { npcHandler = npcHandler, text = "Me not know anything!" })
keywordHandler:addKeyword({ "staff" }, StdModule.say, { npcHandler = npcHandler, text = "Me not know anything!" })
keywordHandler:addKeyword({ "crossbow" }, StdModule.say, { npcHandler = npcHandler, text = "Me not know anything!" })

npcHandler:setMessage(MESSAGE_GREET, "No talk! Get new {password} from friend in mines! Then we talk!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Yes, please go!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Yes, please go!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
