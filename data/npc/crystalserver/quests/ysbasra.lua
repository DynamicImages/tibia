-- Ysbasra — s2ward transcript port (Edron/Cormaya/Ysbasra.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Ysbasra")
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
handler:setFarewellResponse({"Good bye!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings my friend. It's a relief to see a friendly face in times of trouble."})

local job = greet:keyword("job")
job:respond("I was in search of my lost brother. After a long investigation I found most disturbing hints that he amongst others has been abducted for nefarious purposes.")

local trouble = greet:keyword("trouble")
trouble:respond("I was in search of my lost brother. After a long investigation I found most disturbing hints that he amongst others has been abducted for nefarious purposes.")

local mission = greet:keyword("mission")
mission:respond("I was in search of my lost brother. After a long investigation I found most disturbing hints that he amongst others has been abducted for nefarious purposes.")

local quest = greet:keyword("quest")
quest:respond("I was in search of my lost brother. After a long investigation I found most disturbing hints that he amongst others has been abducted for nefarious purposes.")

local task = greet:keyword("task")
task:respond("I was in search of my lost brother. After a long investigation I found most disturbing hints that he amongst others has been abducted for nefarious purposes.")

local purposes = greet:keyword("purposes")
purposes:respond("The ruffians that my mercenaries rounded up admitted that they sold their captives to a scientist, that conducts abominable experiments on those captives.")

local scientist = greet:keyword("scientist")
scientist:respond("This amoral creature that is known as doctor Marrow has a more than questionable reputation amongst his peers in science.")

local reputation = greet:keyword("reputation")
reputation:respond("His disregard of human life and single minded pursuit of his research had him expelled from several institutions despite his scientific genius.")

local disregard = greet:keyword("disregard")
function disregard:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I plead to you to travel to the island and save my brother from the clutches of doctor Marrow.", 2000)
    return true, "I fear the worst for my dear brother. I beg you to pick up his trail. I've arranged for a passage to the remote island. ..."
end

local passage = greet:keyword("passage")
function passage:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Will you accept this mission? Yes or No?", 2000)
    return true, "A smuggler on Cormaya was the only one, brave enough to set sail to such a remote isle in unknown waters. I will instruct him to ferry you safely to that island. ..."
end

-- Context-gated children of 'passage' (never flat keywords):
local no = passage:keyword("no")
no:respond("I can only hope, you will reconsider this. Your reward would be immense.")

local yes = passage:keyword("yes")
yes:respond("Thank you so much. I beg you though, please hurry!")

local marrows_island = greet:keyword("marrows island")
marrows_island:respond("We could locate the said island, alas I fear the mission to retrieve my brother safely is beyond the capabilities of the rather unsubtle mercenary company that I have hired.")

local hired = greet:keyword("hired")
function hired:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Oh, did I mention, that I already arranged a passage to Marrows Island? Well, all you have to do is to contact the smuggler at Cormaya.", 2000)
    return true, "Of course I will compensate you more than generously, should you return my dear Horan to me. ..."
end

local contact = greet:keyword("contact")
contact:respond("Thank you so much for offering your help.")

