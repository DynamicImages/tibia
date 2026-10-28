-- Golem Servant — s2ward transcript port (Yalahar/Fenrock/Golem_Servant.txt), MODERN NpcsHandler style.
-- Gap: NO serving crystalserver file and NO leak file
-- (research-inputs/tibia-leak-npc/npc has no matching .npc). The transcript
-- is the dialogue source; the outfit/walk values below are fill-in from
-- the in-tree XML mirror (data/npc/Golem Servant.xml, script default.lua
-- = no dialogue), which does NOT serve under npcSystem="crystal".
-- VETTED as a real NPC, not a creature-like entry: full NPC dialogue
-- (greet, job, lift, repairs with yes/no branches, name, farewell).
-- Deliberate omissions, see npc-leak-program/specs/s2ward/golem_servant.md:
--   Repair mechanics (required components/tools, grease, the
--   deterioration timer, lift operation) are NOT wired: the transcript
--   names no item ids and no storage keys, so mechanics are OPEN, never
--   invented. The "yes" grease line is dialogue text under "repairs".
--   No shop/travel/storage/items from transcripts, ever.
-- Multi-line responses: callback returns line 1, queues lines 2..N on
-- NpcTalkQueue at 2000/3000/... ms.

local npcType = Game.createNpcType("Golem Servant")
-- Outfit: lookType 304 from the XML mirror (no head/body/legs/feet
-- colours in the mirror, so none are set here). Walk: walkinterval 1500
-- and walkradius 2 from the same mirror; speed 100 likewise.
npcType:outfit({lookType = 304})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(1500)
npcType:walkSpeed(100)
npcType:spawnRadius(2)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"You are too late, flesh unit! We must restart the repair procedure."})

local name = greet:keyword("name")
name:respond("I require no name.")

local job = greet:keyword({"job", "here"})
job:respond("I am a servant and maintenance golem. I also operate the lift.")

local lift = greet:keyword("lift")
function lift:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "If you wish to initiate the repair process ask me for repairs, male or female unit.", 2000)
    return true, "The lift is damaged, sir or madame flesh unit! I could initiate the repair process but I need the correct tools and parts for the repairs ..."
end

local repairs = greet:keyword({"repairs", "repair"})
function repairs:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Are you ready, flesh unit?", 2000)
    return true, "You must bring me the correct components or tools. The items deteriorate when they leave their conservation fields so you must be quick ..."
end

-- Context-gated children of "repairs" (never flat keywords):
local yes = repairs:keyword("yes")
yes:respond("Grease! Grease! Procedure impossible without proper amount of grease!")

local no = repairs:keyword("no")
no:respond("Understood! No repair procedure initiated.")
