-- The Thaian — s2ward transcript port (Edron/The_Thaian.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("The Thaian")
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
greet:setGreetResponse({"Greetings to you, weary traveller! Do you want something to eat or drink?"})

local name = greet:keyword("name")
name:respond("My name is of no importance, traveller.")

local job = greet:keyword("job")
job:respond("I'm a tavern keeper. I own a tavern. You are standing in it right now. So do you want something to eat, drink or what?")

local eat = greet:keyword("eat")
eat:respond("Well, here you go then.")

local drink = greet:keyword("drink")
drink:respond("To your health!")

local tavern = greet:keyword("tavern")
tavern:respond("It's a fine refuge, don't you think? You can eat, drink and enjoy the relaxed atmosphere to your heart's content!")

local crystal = greet:keyword("crystal")
crystal:respond("There are crystals manifold in the hall of refulgence. Yet the eye, the eye of the chasm is the most important - the one important thing. Worth... to me... and me alone, more than anything.")

local the_eye_of_the_chasm = greet:keyword("the eye of the chasm")
the_eye_of_the_chasm:respond("The eye of the chasm. It is the one thing worth anything in this world. It's... it... what do you know about it? No, you don't know anything about the eye! Hmpf!")

local king = greet:keyword("king")
king:respond("The king? Er, yes. Our good king. Xenom... he is - oh, I mean he was - a... proud and just ruler. No? Oh, you mean Ti... Tibianus? Of course... yes, very well then.")

local greed = greet:keyword("greed")
greed:respond("Don't be... no good can ever come of it.")

local edron = greet:keyword("edron")
edron:respond("Edron? Oh this place. Yes, it is a very fine... location. I myself am from Thais, you know. A big metropolis. But it was too busy, too loud. I much prefer the countryside.")

