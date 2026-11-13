-- Gnomevisor — s2ward transcript port (Kazordoon/Too_Hot_To_Handle/Gnomevisor.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Gnomevisor")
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
handler:setGreetResponse({"Hello! I've been expecting you."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Keep up your good work, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello! I've been expecting you."})

local name = greet:keyword("name")
name:respond("I'm gnomevisor.")

local job = greet:keyword("job")
job:respond("I'm the current head of the gnomish operations in this area.")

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

local surface = greet:keyword("surface")
surface:respond("For all I heard it has to be a place of incredible poverty! They say people there are so poor, that they even are often out of doors!")

local thais = greet:keyword("thais")
thais:respond("We have established a teleport outpost somewhere near the city, although not many gnomes use it at the moment to visit this strange city.")

local splinters = greet:keyword("splinters")
splinters:respond("You can earn crystal splinters by helping my fellow gnomes with their scientific research! We have established missions in the area to gain more knowledge and extract crystal splinters.")

local missions = greet:keyword("missions")
missions:respond("To get to our research missions, you need a protective layer that can be build up by harvesting the energy the monsters in the areas set free when dying.")

local layer = greet:keyword("layer")
layer:respond("Since the ancient teleporters that take you to our research missions take a toll on everyone that uses them, make sure you harvested enough energy to use them.")

