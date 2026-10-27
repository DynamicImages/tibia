-- Innkeeper Alphonse — s2ward transcript port (Liberty_Bay/Bounac/Innkeeper_Alphonse.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Innkeeper Alphonse")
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
handler:setFarewellResponse({"Farewell, traveller!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, customer! Enjoy a hot meal, fine cheese or a glass of wine!"})

local name = greet:keyword("name")
name:respond("The name's Alphonse, pleased to meet you!")

local alphonse = greet:keyword("alphonse")
alphonse:respond("The name's Alphonse, pleased to meet you!")

local job = greet:keyword("job")
job:respond("I am the innkeeper of the Lionheart. Doing this for quite a few decades now.")

local lionheart = greet:keyword("lionheart")
lionheart:respond("Indeed, the best tavern in Bounac! I am very proud of it and named it to honour the courage of my long lost son, Valdyn.")

local meal = greet:keyword("meal")
meal:respond("Enjoy your stay!")

local cheese = greet:keyword("cheese")
cheese:respond("Enjoy your stay!")

local wine = greet:keyword("wine")
wine:respond("Enjoy your stay!")

local siege = greet:keyword("siege")
siege:respond("Those two brothers, Drume and Fugue have been quite a nuisance lately. They were never nice people - but this?!")

local drume = greet:keyword("drume")
drume:respond("Those two brothers, Drume and Fugue have been quite a nuisance lately. They were never nice people - but this?!")

local fugue = greet:keyword("fugue")
fugue:respond("Those two brothers, Drume and Fugue have been quite a nuisance lately. They were never nice people - but this?!")

local lesh_the_seer = greet:keyword("lesh the seer")
lesh_the_seer:respond("Well yes, we have a seer here, too. You can find him up in the mountains. Near the village.")

local kesar_the_younger = greet:keyword("kesar the younger")
kesar_the_younger:respond("Kesar is a good lad, you can trust him. We all do, he stood by us through some harsh times.")

local john_the_carpenter = greet:keyword("john the carpenter")
john_the_carpenter:respond("John was bitten by a snake, can you imagine that? A snake!")

local wes_the_smith = greet:keyword("wes the smith")
wes_the_smith:respond("Wes is our smith, he's also teaching after work.")

local dal_the_huntress = greet:keyword("dal the huntress")
dal_the_huntress:respond("Dal is a fine young lad, she often comes here to lighten up my mood.")

local hunter = greet:keyword("hunter")
hunter:respond("Dal is a fine young lad, she often comes here to lighten up my mood.")

local jehan_the_baker = greet:keyword("jehan the baker")
jehan_the_baker:respond("Did you try baker Jehan's pastries yet? I don't like'em. Everybody seems to just love'em, I don't understand it.")

local fral_the_butcher = greet:keyword("fral the butcher")
fral_the_butcher:respond("Well, he's an elf, so what I say.")

local onfroi = greet:keyword("onfroi")
onfroi:respond("Onfroi doesn't come here very often. I guess he just doesn't like the hustle and bustle in here, can't blame in.")

local evrard_the_miller = greet:keyword("evrard the miller")
evrard_the_miller:respond("I've known Evrard for a long time, hope is doing well.")

local augustin = greet:keyword("augustin")
augustin:respond("TRADER AUGUSTIN!")

local yselda = greet:keyword("yselda")
yselda:respond("The one and uniquely pitiful, poor Yselda of Bounac.")
