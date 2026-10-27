-- A Captive Forest Fury — s2ward transcript port (Liberty_Bay/Corym_Black_Market/A_Captive_Forest_Fury.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("A Captive Forest Fury")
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
handler:setGreetResponse({"Greetings, stranger. Please tell me, that you are here to help me!"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell. May your dreams be pleasant."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, stranger. Please tell me, that you are here to help me!"})

local greet_no = greet:keyword("no")
greet_no:respond("I'm sad to hear that. If you change your opinion and are willing to help me, come back.")

local name = greet:keyword("name")
name:respond("A forest fury never tells her real name.")

local job = greet:keyword("job")
job:respond("I'm a prisoner here, as you can see.")

local time = greet:keyword("time")
time:respond("Time seems endless in this cage.")

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "Free me!"},
    {text = "I have to get out of here."},
    {text = "You, over there ... could you help me, please?"},
})
