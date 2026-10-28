-- Lost Traveler — s2ward transcript port (Thais/Lost_Traveler.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Lost Traveler")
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
-- Farewell RESPONSE transcript-silent: engine default farewell applies (OPEN).

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Holy logic, it's YOU!!!"})

local you = greet:keyword("you")
function you:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "I mean it's not like you're are anyone important or I'm interfering with the time stream!", 2000)
    return true, "Oh, ..."
end

local time = greet:keyword("time")
time:respond("Oh, well. I might be a stranded time traveller that would appreciate your help.")

local job = greet:keyword("job")
job:respond("Oh, well. I might be a stranded time traveller that would appreciate your help.")

local help = greet:keyword("help")
help:respond("My chronoflux compensator accidentality run out of charges and I'm kind of stranded here unless I find a way to recharge it.")

local recharge = greet:keyword("recharge")
recharge:respond("I really need your help in locating other time travellers and extract time particles from them.")

local chronoflux = greet:keyword("chronoflux")
function chronoflux:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "again.", 2000)
    return true, "I can't tell you anything more. I really don't want to mess up with the time stream ..."
end

local again = greet:keyword("again")
function again:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "especially after that Ferumbras incident.", 2000)
    return true, "I'm certainly more careful ..."
end

local ferumbras = greet:keyword("ferumbras")
ferumbras:respond("Oh, don't even ask!")

local locating = greet:keyword("locating")
locating:respond("I can provide you with a divining rod that should be able to locate time travellers with active particles on them.")

local provide = greet:keyword("provide")
provide:respond("The equipment you need will be created by the chronomatic dispenser right next to me. It works roughly only once each day, so take care with the equipment.")

local travellers = greet:keyword("travellers")
travellers:respond("As we are currently in a very interesting time period of tibia there should be an abundance of other tourists that you can locate and extract time particles from.")

local locate = greet:keyword("locate")
locate:respond("I can provide you with a divining rod that should be able to locate time travellers with active particles on them.")

local extract = greet:keyword("extract")
extract:respond("I can supply you with a sophisticated device that can extract time particles from time travelling tourists and transfer them directly to my time travelling device.")

local supply = greet:keyword("supply")
supply:respond("The equipment you need will be created by the chronomatic dispenser right next to me. It works roughly only once each day, so take care with the equipment.")

local particles = greet:keyword("particles")
particles:respond("I can supply you with a sophisticated device that can extract time particles from time travelling tourists and transfer them directly to my time travelling device.")

