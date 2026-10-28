-- A Stressed Sugar Cube Worker — s2ward transcript port (Candia/A_Stressed_Sugar_Cube_Worker.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/w6b_candia.md:
--   First "hi" turn is descriptive ("*The sugar cube worker does not give
--   the impression of understanding you...*"), NOT speech: it is NOT wired
--   as a greet (a description is not something the NPC says). The wired
--   greet is the speakable second "hi". No farewell turn exists in the
--   transcript ("bye"/"farewell" transcript-silent, OPEN, not wired).
--   "hello" greet alias: transcript-silent (OPEN, not wired).
--   Idle lines are wired as voices via handler:talk (random +
--   interval-gated: code-present, wire observation is timing-gated).
--   No shop, no travel, no storage, no items in the transcript: none wired.
--   Outfit/health/walk values: transcript-silent; outfit OPEN (engine
--   default applies, NPC will warn invisible until an outfit is sourced).

local npcType = Game.createNpcType("A Stressed Sugar Cube Worker")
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

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Sorry, but I'm trying to build a carrousel out of candy canes here. And I'm pretty busy with it. Please don't disturb me."})

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "This has to work ... somehow."},
    {text = "No ... no no no, won't work."},
    {text = "Like this? No, this will cause the mechanism to jam."},
})
