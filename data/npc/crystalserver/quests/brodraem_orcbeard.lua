-- Brodraem Orcbeard — s2ward transcript port (Kazordoon/Brodraem_Orcbeard.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Brodraem Orcbeard")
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
handler:setFarewellResponse({"Keep up your good work, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome! What a tragedy! My business was doing well but now these unexpected incidents queered my pitch."})

local name = greet:keyword("name")
name:respond("My name is Brodraem Orcbeard.")

local job = greet:keyword("job")
job:respond("I am the grave digger of the recently opened Kazordoon crypt. This should be a place to keep a worthy memory to all deceased inhabitants of this town.")

local business = greet:keyword("business")
business:respond("Well, I have to make the coffins and sarcophagi my customers want. Their wishes can be very different and sometimes impossible.")

local incidents = greet:keyword("incidents")
function incidents:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I had so much to do that I had to stop my business. You want me to hire you for investigating the crypt?", 2000)
    return true, "First I thought it would be enough to clean the sarcophagi more often. But then some of the floor tiles broke and some columns crumbled. ..."
end

-- Context-gated children of 'incidents' (never flat keywords):
local no = incidents:keyword("no")
no:respond("It is your decision. Come back if you have changed your mind. Otherwise I have to find someone else.")

