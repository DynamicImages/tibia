-- Yselda — s2ward transcript port (Boss_Lairs/Yselda.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- SEPARATE NPC, not an Onfroi callback target: the transcript file is its
-- own NPC record (Boss_Lairs, freed-prisoner monologue), while Onfroi's
-- "yselda" lines (data/npc/crystalserver/shops/mixed/onfroi_day.lua and
-- onfroi_night.lua) only DISCUSS Yselda as a quest topic — they do not
-- speak as her. The other "yselda" keywords in Bounac quest files are
-- likewise other NPCs discussing her. Nothing here touches Onfroi.
-- The transcript holds exactly ONE turn: the greet monologue. No name/job/
-- farewell turns exist, so none are wired: farewell falls back to the
-- handler default, and no farewell text is invented. Outfit
-- transcript-silent (OPEN, not invented). No shop/travel/storage/items
-- from transcripts, ever. NO spawn is placed (era ruling): s2ward
-- metadata coords (32619, 32488, 12) are recorded in the spec only.
-- Multi-line response: line 1 is the greet response (the engine sends
-- it, then runs the greet callback), lines 2..N are queued on
-- NpcTalkQueue at 2000/3000/... ms.

local npcType = Game.createNpcType("Yselda")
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
-- The engine sends the greet response AND then runs the greet keyword's
-- callback (events.lua onSay), so line 1 rides as the greet response and
-- the callback queues only lines 2..N. A callback returning line 1 as
-- well would double-speak it after a random default greet.
greet:setGreetResponse({"You freed me... yet my children had to die. It may have been for the better, brave warrior. All around me, I can see them awake. Brothers, sisters, generations. We will not rest, we cannot be stopped. ..."})
function greet:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Our will is of iron and stone. Our souls ever dreaming, powerful beyond this world and never to falter. ...", 2000)
    queue:addToQueue(player, "You have to go now, warrior... heed my warning: it's about to begin, this world may yet tremble under the crushing force of other sylvans like me. ...", 3000)
    queue:addToQueue(player, "I found a way to connect, for I was not pure but they merged, I became them, they became... me. You have to go, I will... try to keep, a stand...", 4000)
    return true
end
