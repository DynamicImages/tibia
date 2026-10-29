-- Bounac Guard -- auto-converted transcript port (MODERN NpcsHandler style).
-- Source: s2ward/wiki transcript pairs (see spec.md for provenance + OPEN flags).
-- No spawn is placed by this file (era ruling); no outfit is invented (transcript-silent -> engine default).
-- No storage, quest logic, item grant, price, or travel mechanic is wired from a transcript.
local npcType = Game.createNpcType("Bounac Guard")
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setFarewellKeywords({"bye"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"YOU CANNOT PASS, TRAVELLER. THE CASTLE OF BOUNAC IS UNDER SIEGE."})

local pass = greet:keyword("pass")
pass:respond("YOU WANT PASSAGE, TRAVELLER?")
local no = pass:keyword("no")
no:respond("Move along then!")
local yes = pass:keyword("yes")
function yes:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Alright, traveller, I've already heard of you. You can enter the castle. Good luck!", 2000)
    return true, "ALRIGHT ALRIGHT, LOWER YOUR VOICE STRANGER, I'M NOT DEAF! ..."
end
