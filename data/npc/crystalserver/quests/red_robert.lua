-- Red Robert — s2ward transcript port (Thais/Red_Robert.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Red Robert")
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
handler:setGreetResponse({"We both know you're here to fight hordes of monsters, so let's get to it. Just tell me if you're ready to fight or if you need me to explain something."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Good fight, good night."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"We both know you're here to fight hordes of monsters, so let's get to it. Just tell me if you're ready to fight or if you need me to explain something."})

local explain = greet:keyword("explain")
explain:respond("I can give you details about how waves in the monster arena work and explain how to initiate a fight. I can also give you information on prizes and fees.")

local waves = greet:keyword("waves")
function waves:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "After a fight has been initiated by giving me the necessary details, a timer will be started. ...", 2000)
    queue:addToQueue(player, "If you can survive all waves of monsters, you may receive a prize and earn a place in the hall of fame. ...", 3000)
    queue:addToQueue(player, "The fight will be cancelled if the predetermined number of players for a fight does not show up in the anteroom. ...", 4000)
    queue:addToQueue(player, "If a wave is in progress but players take too long and cannot finish all monsters within the time limit, the fight will be cancelled as well.", 5000)
    return true, "First thing to know: dying here will not cost you anything, except the fee you need to pay for each match. You will keep all your experience, skills and loot. ..."
end

local initiate = greet:keyword("initiate")
function initiate:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "If the arena is not occupied, you will then be able to tell me how many players will take part. You can also create solo matches.", 2000)
    return true, "Every premium player can participate in the monster arena. To initiate the first wave, just talk to me and tell me if you want to play. ..."
end

local prizes = greet:keyword("prizes")
prizes:respond("Surviving a full battle over 10 waves will grant you a reward based on the difficulty level you have selected. Please talk to my assistant right next to the arena entrance for more information on how to claim your reward.")

local fees = greet:keyword("fees")
fees:respond("Initiating a fight against monsters in the arena will require an entrance fee of 1000 gold. Please make sure to have enough money on your bank account before setting up a fight.")

local job = greet:keyword("job")
job:respond("Staying here most of the time, waiting for new arrivals, counting bodies and occasionally I get into the action myself - when nobody's looking.")

local name = greet:keyword("name")
name:respond("Robert. You can call me Red Robert. Nice to meet you.")

local fight = greet:keyword("fight")
fight:respond("Good, let's do battle. Remember that you can cancel a setup any time. Are you ready to assemble your team?")

