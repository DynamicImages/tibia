-- Gunther — s2ward transcript port (Edron/Gunther.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Gunther")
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
handler:setFarewellResponse({"Take care, friend!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings adventurer!"})

local name = greet:keyword("name")
name:respond("My name is Gunther Holz.")

local job = greet:keyword("job")
job:respond("I am an overseas-trader by trade.")

local time = greet:keyword("time")
time:respond("Our time might be running out!")

local adventurer = greet:keyword("adventurer")
adventurer:respond("I hoped to meet an adventurer such as you! No one is listening to me, they claim I am mad, but I am not!")

local mad = greet:keyword("mad")
mad:respond("Yes, YES! I've seen IT!")

local seen = greet:keyword("seen")
seen:respond("It was a plant! On open seas!!! I swear! And it was humongous!")

local humongous = greet:keyword("humongous")
humongous:respond("It was as big as a castle! And that was only the part I could see over water! And it moved!!!")

local moved = greet:keyword("moved")
moved:respond("Yes it was slowly but steadily heading straight for the mainland.")

local mainland = greet:keyword("mainland")
mainland:respond("I can't tell where or when it arrives at the shores. But somewhere at some point it will! And it will be a disaster!")

local disaster = greet:keyword("disaster")
disaster:respond("Can you imagine the damage a gigantic walking plant will cause? It will raze cities, stomp out armies! It has to be stopped!")

local stopped = greet:keyword("stopped")
function stopped:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "All I need now is some brave souls to man the ships and destroy that monster!", 2000)
    return true, "I called in a few favours from the adventurer's guild and the explorer society to fund an expedition to seek out that monster. ..."
end

local souls = greet:keyword("souls")
souls:respond("Say, will you be one of the heroes to save the day? Yes or no?")

-- Context-gated children of 'souls' (never flat keywords):
local no = souls:keyword("no")
no:respond("By the gods! Please reconsider!")

local yes = souls:keyword("yes")
yes:respond("I knew you had it in you! Please hurry, talk to the captain and tell him Gunther sent you!")

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "Oh my!"},
    {text = "They have to believe me!"},
    {text = "What a mess."},
})
