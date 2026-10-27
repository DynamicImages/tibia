-- A Taffy Bunny — s2ward transcript port (Candia/A_Taffy_Bunny.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- DISTINCT from A_Taffy_Bunny_(Cherry) (Candia/Dessert_Dungeon): that
-- transcript is a different bunny (pink, at the Hot Milk Springs, cannot
-- be caught, report-to-Sugar-Plum-Fairy only) with NO speakable dialogue
-- at all — see the Cherry disposition in w6b_candia.md. The two are NOT
-- merged; this file is the surface bunny only.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/w6b_candia.md:
--   "hi" turn is descriptive ("*The bunny briefly sits on its hind legs
--   and sniffs...*"), NOT speech: it is NOT wired as a greet. The wired
--   greet is "hello" only, the turn where the bunny actually talks.
--   The hello speech mentions marzipan carrots already given: no storage
--   key for that state exists in the transcript, so none is invented —
--   the greet is say-only and its state-gating is OPEN.
--   No farewell turn exists in the transcript ("bye"/"farewell"
--   transcript-silent, OPEN, not wired).
--   Idle lines are wired as voices via handler:talk (random +
--   interval-gated: code-present, wire observation is timing-gated).
--   Multi-line response: callback returns line 1, queues line 2 on
--   NpcTalkQueue at 2000 ms (respond with a table would pick ONE line
--   at random and shred the response).
--   No shop, no travel, no storage, no items in the transcript: none wired.
--   Outfit/health/walk values: transcript-silent; outfit OPEN (engine
--   default applies, NPC will warn invisible until an outfit is sourced).

local npcType = Game.createNpcType("A Taffy Bunny")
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
handler:setGreetKeywords({"hello"})

local greet = handler:keyword(handler.greetWords)
function greet:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Let me tell you a little secret in return: I know where a treasure is hidden. If you dig around the northern headlands of the island, you'll find it. Right up north, right by the water, yes?", 2000)
    return true, "You brought me a LOT of marzipan carrots, friend. Really nice of you. ..."
end

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "*nibble*"},
    {text = "*scamper*"},
    {text = "*sniff*"},
})
