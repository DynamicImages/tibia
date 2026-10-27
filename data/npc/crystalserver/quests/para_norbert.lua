-- Para Norbert — s2ward transcript port (Venore/Jakundaf_Desert/Para_Norbert.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Para Norbert")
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
handler:setGreetResponse({"Welcome adventurer! I'm sensing some very unusual distortions in the fabric of reality recently. They are caused by an inactive portal right beside me. ...", "I found a way to activate it. Yet, to keep it open, I have to stay here, focusing on the portal. Thus I need you to go in there and uncover the true story behind those distortions. Can I count on you?"})
handler:setFarewellKeywords({"bye"})
-- Farewell response transcript-silent: engine-default farewell set,
-- copied verbatim from revnpcsys/constants.lua MESSAGES_FAREWELL (OPEN).
handler:setFarewellResponse({"Goodbye |PLAYERNAME|, have a nice day!", "Farewell |PLAYERNAME|, see you soon!", "See you later |PLAYERNAME|, take care!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome adventurer! I'm sensing some very unusual distortions in the fabric of reality recently. They are caused by an inactive portal right beside me. ...", "I found a way to activate it. Yet, to keep it open, I have to stay here, focusing on the portal. Thus I need you to go in there and uncover the true story behind those distortions. Can I count on you?"})

local greet_yes = greet:keyword("yes")
function greet_yes:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The places you have to visit are: the cemetery east of Carlin, a sacrificial site beneath the Ghostlands and a skull-adorned altar underneath the Dark Cathedral. ...", 2000)
    queue:addToQueue(player, "You also have to drink a special potion to pass the portal. Find bone meal and grave flower extract and mix them together to brew this potion. Once you drank the potion you will be able to pass the portal.", 3000)
    return true, "Thank you very much. In order to pass the invisible portal over there, you have to visit three places that are closely linked to death and afterlife. Sound this knell at each of the sites to infuse your aura with the ghostly energies there. ..."
end

local afterlife = greet:keyword("afterlife")
function afterlife:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "There are some rumours that the descent to the Netherworld is difficult yet possible for those still living.", 2000)
    return true, "It is the world of the dead. Many sages believe, that it is located below the world of the living. Yet some think, it lies within another dimension so that terms like above or beneath are inappropriate to describe it. ..."
end

local bone_meal = greet:keyword("bone meal")
bone_meal:respond("I guess, it should be made from a skull. Yes, grinding a skull into fine dust will do.")

local grave_flower_extract = greet:keyword("grave flower extract")
grave_flower_extract:respond("As the name implies, grave flowers grow on graves. Pick one and distil it to extract its essence.")

local portal = greet:keyword("portal")
portal:respond("It is right beside me. I have found it by using my magic devices.")

