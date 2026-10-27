-- Demonic Messenger — s2ward transcript port (Farmine/Halls_of_Ascension/Demonic_Messenger.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Demonic Messenger")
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
handler:setFarewellResponse({"Good ridance!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, foolish mortals. I'm not here in the halls of ascension to fight, but act as a humble messenger."})

local messenger = greet:keyword("messenger")
messenger:respond("I'm a messenger of the dark gods. I'm here to remind you of the guilt you have brought upon yourself, and offer you a chance to redeem yourself at least a little bit.")

local guilt = greet:keyword("guilt")
guilt:respond("You helped an unspeakable force of destruction to get the most powerful weapon in existence. In the wrong hands, where it rests now, thanks to you, it can cause the obliteration of creation as we know it.")

local redeem = greet:keyword("redeem")
function redeem:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "His manipulation already destroyed much of the fabric of the world here. This is why the gods can't intervene on their own. ...", 2000)
    queue:addToQueue(player, "The world is highly fragile at this place and time and godly powers would surely shatter it. This is where you are needed to correct at least a part of your error. ...", 3000)
    queue:addToQueue(player, "Now Ferumbras is in a process of transformation and though incredibly powerful, he is yet subject to certain vulnerabilities. ...", 4000)
    queue:addToQueue(player, "In every passing moment, more energy will be provided to the forces of annihilation and should he finish the process, an unspeakable thing might be fully pulled into our world ...", 5000)
    queue:addToQueue(player, "Whereas the empowered Ferumbras will inevitably become mad by its touch and become a mindless force of destruction on the loose. ...", 6000)
    queue:addToQueue(player, "Even if you kill him, the damage will be done, but with the help of the gods the worst might be contained - at least for a short while. ...", 7000)
    queue:addToQueue(player, "Regardless, the thing from beyond will triumph today. All we can do is to diminish this triumph as good as we can. So you should hurry, but be prepared for the fight.", 8000)
    return true, "Though the godbreaker is lost for now, you still have a chance to stop Ferumbras. Though his ascension will surely not happen, he has to be stopped as soon as possible. ..."
end

local prepared = greet:keyword("prepared")
function prepared:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You will have to force his essence to split, and destroy the splinters. Those splinters will be far more vulnerable, and he can't fully recover and reabsorb each splinter's energy. ...", 2000)
    queue:addToQueue(player, "To split his power, you should try to corrupt his power-transfer crystals with negative energy. If you manage to force him to split, he will become more vulnerable to the chaotic energies of the rift that are on the loose. ...", 3000)
    queue:addToQueue(player, "Try to rip his essence from the splinters and let the void suck them in. How exactly this can be accomplished, I have no idea. ...", 4000)
    queue:addToQueue(player, "So you might eventually drain him of energy, even force him into a somewhat mortal form which can be destroyed by using the rift he opened against him somehow. ...", 5000)
    queue:addToQueue(player, "Your chances are slim though; but it is of your own doing, so you deserve no better.", 6000)
    return true, "In the process of ascension he will be difficult to hurt. But as could be seen in the failed ascension attempt of the snake-thing in Zao, it can be done if timed right. ..."
end

