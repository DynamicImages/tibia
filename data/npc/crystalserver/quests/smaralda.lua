-- Smaralda — s2ward transcript port (Thais/Smaralda.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Smaralda")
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
handler:setGreetResponse({"Welcome |PLAYERNAME|! Let us talk about fate."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|! Let us talk about fate."})

local name = greet:keyword("name")
name:respond("I am only known as Smaralda in these days.")

local job = greet:keyword("job")
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Now I'm just a fortuneteller and sometimes a helper of fate. And I know a few old stories.", 2000)
    return true, "My endeavours of the past are unimportant. I'm nothing but an old woman that sometimes dabbles with the mystic arts. ..."
end

local old_stories = greet:keyword("old stories")
old_stories:respond("Of all stories that I could tell, there is only one that is of importance in these days. This is the story about the old pirate.")

local fate = greet:keyword("fate")
function fate:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I try to ease his gruesome fate with my abilities.", 2000)
    return true, "Fate is a road that we all travel but rarely notice. Long ago I have bound my fate to that of a pirate whose name can't be spoken anymore. ..."
end

local fortuneteller = greet:keyword("fortuneteller")
fortuneteller:respond("I rarely use my gift in these days. I use it only to help the old pirate to find the rest that he deserves by finding a crew for his ship.")

local pirate = greet:keyword("pirate")
function pirate:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Of all the things, good or bad he did in his life, the most fateful was a promise he made to his people to bring back a holy icon that other pirates had robbed while he was away. ...", 2000)
    queue:addToQueue(player, "He tracked the icon to the Mourning Isles but there he met his cruel fate and died without fulfilling his promise.", 3000)
    return true, "The good old captain was never one of the evil bandits of the seas but a gentleman robber who actually fought for freedom and against slavery. ..."
end

local ship = greet:keyword("ship")
function ship:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "In these days he is looking for a crew of mortals to help him end his self-imposed curse.", 2000)
    return true, "No ordinary ship can hope to reach the legendary Mourning Isles. But there is one ship that could do it! It is the ship of the old pirate. ..."
end

local mourning_isles = greet:keyword("mourning isles")
function mourning_isles:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Many would try to brave the undead inhabitants of the isles to rob them of their treasure but there is no ship of the living that can still reach the isles.", 2000)
    return true, "These isles seemed to be cursed by the gods even before the first living beings arrived there. Since then they've had a history of pain, treachery and desolation. But the lure of its treasures is still strong. ..."
end

local curse = greet:keyword("curse")
function curse:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Again and again he is looking for helpers that will allow him to summon his ship to this world and reach these cursed isles to finally find that icon. ...", 2000)
    queue:addToQueue(player, "You might be able to help him, but only after my soul seeing reveals which spirit mark will govern your life for the next cycle. ...", 3000)
    queue:addToQueue(player, "Even then you will have to find three others with the same spirit mark bound to them to provide the pirate with a strong and capable crew.", 4000)
    return true, "The old pirate made a promise to return an icon from the Mourning Isles. A promise he could not fulfil. ..."
end

local spirit = greet:keyword("spirit")
function spirit:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "These spirits attach themselves to us for a period of time when they feel that our fate corresponds with certain aspects of their own. I learned how to visualise those spirits and therefore can say a bit about the future that might await you. ...", 2000)
    queue:addToQueue(player, "Even more, I connected those spirits to a certain symbolism to make the concept more accessible. I learned that people that share the same symbols are somehow connected by fate. ...", 3000)
    queue:addToQueue(player, "We can use this fact to help the captain to find his crew. He needs people who are connected to each other to help him in his quest.", 4000)
    return true, "There are spirits all around us. Some are close to the world of the living, some are far away. Some of them sympathize with our trials and sense some kind of familiarity to us. ..."
end

local soul_seeing = greet:keyword("soul seeing")
soul_seeing:respond("You are marked by the rope.")

local trade = greet:keyword("trade")
trade:respond("You should really take better care of the things entrusted to you. Perhaps you will learn your lesson this time.")

local join = greet:keyword("join")
function join:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But keep in mind that you need three others with the same soul mark to proceed.", 2000)
    return true, "Now that you have captured enough of the spectral scum you may use my crystal ball to meet the captain. ..."
end

local journeys = greet:keyword("journeys")
journeys:respond("This world was successful in 0 journeys. 50 journeys are necessary to give the captain some peace for this month.")

