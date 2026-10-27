-- Fral the Butcher — s2ward transcript port (Liberty_Bay/Bounac/Fral_the_Butcher.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Fral the Butcher")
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
handler:setGreetResponse({"Hello, customer! I got meat."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, customer! I got meat."})

local name = greet:keyword({"name", "fral"})
name:respond("Name's Dinha. Fral Dinha. Nice to meet you, I guess.")

local job = greet:keyword("job")
job:respond("I am a butcher. I cleave meat, among other things.")

local meat = greet:keyword("meat")
meat:respond("Sure, enjoy.")

local bounac = greet:keyword("bounac")
bounac:respond("BOUNAC!")

local augustine = greet:keyword("augustine")
augustine:respond("Actually met hin once. Told me he had some original eleven stuff. Has no idea.")

local lesh_the_seer = greet:keyword("lesh the seer")
lesh_the_seer:respond("Hm, never talked to him much.")

local onfroi = greet:keyword("onfroi")
onfroi:respond("You can go to him for basically all your magical needs. He can also heal you if you're hurt.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("The carpenter is currently out of town.")

local kesar_the_younger = greet:keyword("kesar the younger")
kesar_the_younger:respond("Kesar is a good ruler.")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Our blacksmith is quite well-known, you should visit Wes some time.")

local dal_the_huntress = greet:keyword("dal the huntress")
dal_the_huntress:respond("Dal is... beautiful. I mean, a beautifully skilled huntress. A huntress, Dal is a huntress you know.")

local jehan_the_baker = greet:keyword("jehan the baker")
jehan_the_baker:respond("Jehan bakes very good bread and oooh his pastries... hmm!")

local evrard_the_miller = greet:keyword("evrard the miller")
evrard_the_miller:respond("Didn't talk much to Evrard, guess he's alright.")

local innkeeper_alphonse = greet:keyword("innkeeper alphonse")
innkeeper_alphonse:respond("INNKEEPER ALPHONSE?! Oh no. Don't even get me started with that one.")

local augustin = greet:keyword("augustin")
augustin:respond("Actually met hin once. Told me he had some original eleven stuff. Has no idea.")

local yselda = greet:keyword("yselda")
yselda:respond("Nice name I guess. Well, all the best!")

