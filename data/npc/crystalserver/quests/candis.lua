-- Candis — s2ward transcript port (Candia/Chocolate_Mines/Candis.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/w6b_candia.md:
--   First "hi" turn is the lipstick-gesture description (first-meeting
--   variant, needs a sourced first-talk storage key): NOT wired. The
--   wired greet is the speakable second "hi" ("Greetings!").
--   "hello" greet alias and "farewell" farewell alias are transcript-silent
--   (OPEN, not wired).
--   Idle lines are wired as voices via handler:talk (random +
--   interval-gated: code-present, wire observation is timing-gated).
--   No shop, no travel, no storage, no items in the transcript: none wired.
--   Outfit/health/walk values: transcript-silent; outfit OPEN (engine
--   default applies, NPC will warn invisible until an outfit is sourced).

local npcType = Game.createNpcType("Candis")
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
handler:setFarewellResponse({"Sweet dreams!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings!"})

local name = greet:keyword("name")
name:respond("My name is Candis.")

local job = greet:keyword("job")
job:respond("I am the sugarseer in the Chocolate Mines. Which means I make sure that all the important work down here is done carefully and that all workers are safe from danger.")

local time = greet:keyword("time")
time:respond("Time to mine some chocolate.")

local mission = greet:keyword("mission")
mission:respond("I'm sorry, but I'm really too busy to talk at the moment.")

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "We still have to load the cherry drops, stack the candy canes and the fruit drops are behind with the strawberry flavours!"},
    {text = "So much to do, so little time to do it!"},
})
