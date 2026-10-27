-- Dino — s2ward transcript port (Thais/Dino.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Dino")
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
handler:setGreetResponse({"Hello, brave fighter! What can I do for you? Do you want information, to exchange something or to simply talk?"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Take care and come back soon!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, brave fighter! What can I do for you? Do you want information, to exchange something or to simply talk?"})

local information = greet:keyword("information")
information:respond("I will hand out arena badges depending on your results in the PvE arena. You can keep them or exchange them for potions - with a chance to win a special surprise cube, just to spice things up a bit.")

local arena_badges = greet:keyword("arena badges")
function arena_badges:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I can check the total amount and offer you potions in exchange for them. Do you want me to hand out your arena badges now?", 2000)
    return true, "If you finish all 10 waves of an arena battle, you'll obtain a fixed amount of arena badges. The exact amount depends on the selected difficulty level. ..."
end

local level = greet:keyword("level")
function level:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Level 1 grants one badge, level 2 grants two, level 3 grants three, level 4 grants four and level 5 grants five arena badges.", 2000)
    return true, "There are 5 difficulty levels when fighting against waves of monsters in the arena. Each difficulty level grants you a certain amount of arena badges which I will hand out to you. ..."
end

local surprise_cube = greet:keyword("surprise cube")
surprise_cube:respond("As a special service for our most valued customers, we hand out a surprise cube! By using it, you have a chance of getting nice little goodies.")

local talk = greet:keyword("talk")
talk:respond("Well, I guess you'd like to know what I'm doing here.")

local doing = greet:keyword("doing")
function doing:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You can meet my brothers and sisters by visiting the other arenas.", 2000)
    return true, "It's my fate to trade potions in exchange for arena badges. Actually my whole family earns its living that way - maybe you'll get to know them someday! ..."
end

local job = greet:keyword("job")
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Maybe you'll even get to know my whole family someday!", 2000)
    return true, "I specialised in trading potions in exchange for arena badges. Actually my whole family earns their living this way, you can meet my brothers and sisters by visiting the other arenas. ..."
end

local exchange = greet:keyword("exchange")
function exchange:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You can keep the arena badges or exchange them for each kind of health, mana and spirit potions. I'll charge 1 arena badge for the amount of 100 mana or health potions. ...", 2000)
    queue:addToQueue(player, "100 strong potions of either mana or health will be charged with 2, 100 great health potions with 4 and 100 great mana potions with 3, 100 ultimate potions of either type with 7 and 100 supreme potions with 10 arena badges. ....", 3000)
    queue:addToQueue(player, "You can also select 100 great spirit potions for 4 and 100 ultimate spirit potions for 8 arena badges. ...", 4000)
    queue:addToQueue(player, "Would you like to exchange for health, mana or spirit potions now?", 5000)
    return true, "It's quite easy. I give you arena badges for each completed arena battle. Surviving 10 waves against monsters in the arena will grant you a fixed amount of badges depending on the difficulty level. ..."
end

local name = greet:keyword("name")
name:respond("I am Dino, nice to meet you!")

