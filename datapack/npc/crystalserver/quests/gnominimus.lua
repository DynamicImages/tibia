-- Gnominimus — s2ward transcript port (Kazordoon/Gnome_Deep_Hub/Gnominimus.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Gnominimus")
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
handler:setGreetResponse({"Oh hello. Nice to see some civilized person down here."})
handler:setFarewellKeywords({"bye"})
-- Farewell response transcript-silent: engine-default farewell set,
-- copied verbatim from revnpcsys/constants.lua MESSAGES_FAREWELL (OPEN).
handler:setFarewellResponse({"Goodbye |PLAYERNAME|, have a nice day!", "Farewell |PLAYERNAME|, see you soon!", "See you later |PLAYERNAME|, take care!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh hello. Nice to see some civilized person down here."})

local job = greet:keyword({"job", "mission"})
job:respond("I'm a explorer foremost!")

local name = greet:keyword("name")
name:respond("I'm Gnominimus, the explorer.")

local here = greet:keyword("here")
here:respond("I found this curious place while exploring - as I should, I'm xplorer after all.")

local explorer = greet:keyword("explorer")
explorer:respond("I discovered this cave and this curious gong!")

local gong = greet:keyword("gong")
gong:respond("I tried everything to make it work, but with whatever I hit it, it won't budge. I guess it needs a special kind of mallet.")

local mallet = greet:keyword("mallet")
mallet:respond("Yes, since the gong is down here, the mallet might be somewhere hidden in those caves. Then again, some creature might have stolen it and carried it away.")

local mallet_yes = mallet:keyword("yes")
mallet_yes:respond("Aaaand there it is! As good as new!")

