-- Jehan the Baker — s2ward transcript port (Liberty_Bay/Bounac/Jehan_the_Baker.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   Greet/farewell aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Jehan the Baker")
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
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Goodbye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Bread & Butter! Do you want to buy bread or pastries?"})

local name = greet:keyword("name")
name:respond("My name is Jehan.")

local jehan = greet:keyword("jehan")
jehan:respond("My name is Jehan.")

local job = greet:keyword("job")
job:respond("I am the local baker.")

local baker = greet:keyword("baker")
baker:respond("I am the local baker.")

local lesh_the_seer = greet:keyword("lesh the seer")
lesh_the_seer:respond("Well, I certainly know pastries better than any medicine or magic but I trust him.")

local onfroi = greet:keyword("onfroi")
onfroi:respond("Our wizard Onfroi will heal you in times of need.")

local bounac = greet:keyword("bounac")
bounac:respond("I like it here in Bounac.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("John is our carpenter, he's currently not in town due to an accident or something.")

local kesar_the_younger = greet:keyword("kesar the younger")
kesar_the_younger:respond("I quite like Kesar, he doesn't want to be known as a true king but trust me, he is a born leader.")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Yeah, Wes, our blacksmith, he's alright I guess.")

local dal_the_huntress = greet:keyword("dal the huntress")
dal_the_huntress:respond("I like Dal, she's a brave huntress and has done a lot for this town.")

local fral_the_butcher = greet:keyword("fral the butcher")
fral_the_butcher:respond("Fral is a strange fellow, I don't know.")

local evrard_the_miller = greet:keyword("evrard the miller")
evrard_the_miller:respond("Evrard is the local miller, trustworthy guy.")

local innkeeper_alphonse = greet:keyword("innkeeper alphonse")
innkeeper_alphonse:respond("Ah yes, Alphonse. You got to go visit the Lionheart inn, it's just south of town, near the beach.")

local augustin = greet:keyword("augustin")
augustin:respond("Augustin is a trader on Kesar's court, never talked to him.")

local yselda = greet:keyword("yselda")
yselda:respond("A delicious name, don't you think? All the best to you!")

local siege = greet:keyword("siege")
siege:respond("Drume and Fugue just returned here to invade us. I don't know what's really going on, your guess is as good as mine.")

local drume = greet:keyword("drume")
drume:respond("Drume and Fugue just returned here to invade us. I don't know what's really going on, your guess is as good as mine.")

local fugue = greet:keyword("fugue")
fugue:respond("Drume and Fugue just returned here to invade us. I don't know what's really going on, your guess is as good as mine.")

local bread = greet:keyword("bread")
bread:respond("Of course, here you are!")

local pastries = greet:keyword("pastries")
pastries:respond("Of course, here you are!")

