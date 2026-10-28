-- Xaver — s2ward transcript port (Thais/Orcsoberfest_Island/Xaver.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Xaver")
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
handler:setGreetResponse({"Hail, visitor! Welcome to the Orcsober festivities! Bring your friends, grab a beer, have fun and enjoy the scenery!"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hail, visitor! Welcome to the Orcsober festivities! Bring your friends, grab a beer, have fun and enjoy the scenery!"})

local name = greet:keyword("name")
name:respond("There is no need for names in this realm anymore. Even if I would I tell you my name, you'd not neither able to fully understand nor pronounce it.")

local job = greet:keyword("job")
job:respond("I am proud to present a wide range of great prizes! You can also buy lots from me if you like!")

local king = greet:keyword("king")
king:respond("What king?")

local orcsober = greet:keyword("orcsober")
orcsober:respond("Truly a one-of-a-kind festival of tradition, food and fun!")

local beer = greet:keyword("beer")
function beer:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You... aren't an orc now. Are you?! Ah, wait, I can see. You should probably just wash yourself a bit more thoroughly.", 2000)
    return true, "We are proud of our beer and will glady share it with anyone who enjoys a good drink! Doesn't apply to orcs of course, ha! ..."
end

local fun = greet:keyword("fun")
fun:respond("I sell lots and offer worms for our fishing contest. I also garnish gingerbread hearts in case you have one. And I trade traditional furniture, treats or a specialty for festive points (FP).")

local worms = greet:keyword("worms")
worms:respond("My pleasure!")

local lots = greet:keyword("lots")
lots:respond("One lot costs 10 festive points. I also sell bunches of ten, fifty and hundred lots. Just tell me what you would like to buy. Or are you not interested at all?")

local gingerbread_hearts = greet:keyword("gingerbread hearts")
gingerbread_hearts:respond("Very well! So, do you want me to personalise a red, green or blue gingerbread heart or buy a fresh one?")

local furniture = greet:keyword("furniture")
furniture:respond("For a humble offer of festive points I will hand over a selection of traditional furniture. Please note, that these items will be put into your store inbox! Which colour do you prefer: red, green or blue?")

local treats = greet:keyword("treats")
treats:respond("Sure, I can offer a tasty leberkas (100 FP), delicious candy floss (100 FP), juicy stockfish (140 FP), exquisite unicorn weisswurst (2000 FP) and a traditional beer mug (450 FP). What will it be?")

local festive_points = greet:keyword("festive points")
festive_points:respond("You have earned 0 festive points so far.")

