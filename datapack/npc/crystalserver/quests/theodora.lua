-- Theodora — s2ward transcript port (Thais/Theodora.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Theodora")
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
handler:setGreetResponse({"I can see you collected some Theons. I may have something for you."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I can see you collected some Theons. I may have something for you."})

local something = greet:keyword("something")
something:respond("Do you want this box filled with 24 festive items and a new anniversary backpack? I will trade it for 7197 Theons. ...  I also might have more items afterwards!")

local something_yes = something:keyword("yes")
something_yes:respond("There you go! If you want festive items, I'm happy to trade!")

local trade = greet:keyword("trade")
trade:respond("Take a look at my balloons, carpets, food, fun and decorations!")

local balloons = greet:keyword("balloons")
balloons:respond("Here you go!")

local carpets = greet:keyword("carpets")
carpets:respond("Sure!")

local food = greet:keyword("food")
food:respond("Some sweets!")

local fun = greet:keyword("fun")
fun:respond("Take your time!")

local decorations = greet:keyword("decorations")
decorations:respond("Look around!")

