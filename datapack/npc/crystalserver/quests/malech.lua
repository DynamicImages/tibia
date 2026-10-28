-- Malech — s2ward transcript port (Kazordoon/Malech.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Malech")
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
-- Farewell response transcript-silent: engine-default farewell set,
-- copied verbatim from revnpcsys/constants.lua MESSAGES_FAREWELL (OPEN).
handler:setFarewellResponse({"Goodbye |PLAYERNAME|, have a nice day!", "Farewell |PLAYERNAME|, see you soon!", "See you later |PLAYERNAME|, take care!"})

local greet = handler:keyword(handler.greetWords)
-- Greet response transcript-silent: engine-default greet set, copied
-- verbatim from revnpcsys/constants.lua MESSAGES_GREET (OPEN). It must
-- be set on the greet node: onSay reads the node's greetResponses.
greet:setGreetResponse({"Hello |PLAYERNAME| how can I help you?", "Greetings |PLAYERNAME|, what can I do for you?", "Hi |PLAYERNAME|, what's your desire today?"})

local blockade = greet:keyword("blockade")
blockade:respond("This is one of our defensive positions that we maintain to disrupt enemy movement, resupply our troops and have an eye on other problems.")

local emperor = greet:keyword("emperor")
emperor:respond("The emperor is hard-pressed and has to take tough decisions each day. It is certainly not fun to be the emperor in these days.")

local enemy = greet:keyword("enemy")
function enemy:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The renegades don't have much manpower and resources to threaten Kazordoon again any time soon, but on the other hand this makes them quite dangerous for our patrols and outposts, as they are desperate for loot. ...", 2000)
    queue:addToQueue(player, "Then there are the beasts of the depths. They can usually be found in certain pockets that they claim as their territory. ...", 3000)
    queue:addToQueue(player, "And don't forget about the old drilling rotworms that have become feral again and have given birth to new generations of rotworms already.", 4000)
    return true, "The greatest threat in the tunnels are the patrols of the Lost. ..."
end

local fight = greet:keyword("fight")
function fight:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Without the manpower for an all-out assault, they are looking for other means of conquest. Another mushroom blight might be just what they need to weaken our protection. But they are certainly investigating other means. ...", 2000)
    queue:addToQueue(player, "They would probably ally themselves with the Lost if the latter could be reasoned with. I guess even the renegades are smart enough to see what becomes of those who become thralls of the vile masters of the Lost. ...", 3000)
    queue:addToQueue(player, "The ones that we capture are often drunk but starved, and still insist their buddy will avenge them with some kind of secret weapon.", 4000)
    return true, "The renegades lack the strength, number and organisation to do anything but harass our troops and hinder the retaking of the mines. They desperately try to get some secret weapon to capture Kazordoon somehow. ..."
end

local lost = greet:keyword("lost")
lost:respond("Well, they look like dwarfs, but they fight like insane demons. Word is, they come from the depths of earth. They are a clan that dug so deep, that the heat has driven them mad.")

local name = greet:keyword("name")
name:respond("The name is Malech Ironhead, son of earth, from the Dragon Eaters.")

local problems = greet:keyword("problems")
function problems:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I really doubt that they are basilisk eggs, but the rumour persists. If you come across some strange egg at some remote place, better be safe than sorry, and destroy it.", 2000)
    return true, "Our greatest fear, that the dreaded basilisk has found a way from his caves, might have come true. There are rumours about strange eggs that can be found in the caves. ..."
end

local renegades = greet:keyword("renegades")
renegades:respond("They are the remnants of a rebellion against our emperor. I'm not a storyteller, ask someone else about the whole stuff. I'm here to fight them and not to talk about them, jawoll.")

local secret_weapon = greet:keyword("secret weapon")
secret_weapon:respond("I don't give anything about the illusions of drunk cowards.")

