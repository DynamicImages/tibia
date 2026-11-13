-- Gnomystery — s2ward transcript port (Kazordoon/Gnomystery.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   "hello"/"farewell" aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Gnomystery")
-- Outfit: UNSOURCED from the transcript (no lookType in s2ward text
-- or metadata). Deliberately NOT invented here: outfit is OPEN and must
-- be filled from a pack/wiki source before live use. Engine default applies.
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setGreetResponse({"Hello! Good to see you. There is much to talk about."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Always a pleasure to talk to you, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello! Good to see you. There is much to talk about."})

local name = greet:keyword("name")
name:respond("Well, I'm Gnomystery.")

local job = greet:keyword("job")
job:respond("I'm an explorer and currently investigating activities of those below in this area.")

local news = greet:keyword("news")
news:respond("You didn't find anything new? Come back if you have more information.")

local activities = greet:keyword("activities")
function activities:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Certainly only a minor problem that we will iron put soon! ...", 2000)
    queue:addToQueue(player, "However, my data suggests a hot spot of hostile activities right beneath kazordoon. But despite my best efforts some dwarfs prooved less then cooperative.", 3000)
    return true, "Our new detection devices are a marvel of gnomish ingeniuty. Their readings are sometimes a little bit flawed now and then. ..."
end

local cooperative = greet:keyword("cooperative")
function cooperative:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Still this dwarfish cryptkeeper denies my any entrance. Let alone that he would allow us to do some drilling in his crypts. ...", 2000)
    queue:addToQueue(player, "Of course he's never expect a bigfoot such as you to to be on a gnomish mission. That's why I asked you for a favour.", 3000)
    return true, "There might have been some minor incident in these crypts I possibly might have been involved with. No reason to endanger all of us though. ..."
end

local favour = greet:keyword("favour")
function favour:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Maybe you can find a way to be let in and take a look around for us? Are you up for that?", 2000)
    return true, "We suspect that there is an entrance to an unknown place in the crypt behind me. But as it is, the crypt is closed and Brodraem, the crypt keeper is not letting us in. ..."
end

local favour_no = favour:keyword("no")
favour_no:respond("Please come back if you changed your mind!")

local talk = greet:keyword("talk")
talk:respond("I'm always here for a talk but maybe you could do me a favour.")

local dwarf = greet:keyword("dwarf")
dwarf:respond("Dwarfs have been our allies for quite a while now.")

local gnome = greet:keyword("gnome")
gnome:respond("We gnomes are masters of growing and working crystals and we also mastered the raising of a variety of mushrooms for different purposes.")

local mushrooms = greet:keyword("mushrooms")
mushrooms:respond("In the last century mushrooms have become more and more important for producing raw materials and tools and less important for sustenance.")

local global_warming = greet:keyword("global warming")
global_warming:respond("Those below are heating up the earth. Probably to burn everything but themselves.")

local those_below = greet:keyword("those below")
those_below:respond("The more we learn about them, the more it becomes clear how little we know.")

local crystals = greet:keyword("crystals")
crystals:respond("Ah you are amazed by our crystals, aren't you? Well, you have only seen a tiny fraction of what they are able to do.")

local sky = greet:keyword("sky")
sky:respond("The sky is a somewhat frightening concept to us gnomes.")

local thais = greet:keyword("thais")
thais:respond("We have established a teleport outpost somewhere near the city, although not many gnomes use it at the moment to visit this strange city.")

local surface = greet:keyword("surface")
surface:respond("For all I heard it has to be a place of incredible poverty! They say peole there are so poor, that they even are often out of doors!")

