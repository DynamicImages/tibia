-- Casper — s2ward transcript port (Darashia/Casper.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Casper")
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
handler:setFarewellResponse({"Goodbye to you, our meeting was cool. I yet have to guess if you or me is the fool."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello and greetings! How I love our meetings!"})

local name = greet:keyword("name")
name:respond("I'm a jester, I'm a fool. I have no name, though it'd be cool.")

local job = greet:keyword("job")
job:respond("To guide you in this challenge I was sent, Kurik asked me to and so I went.")

local meetings = greet:keyword("meetings")
meetings:respond("To guide you in this challenge I was sent, Kurik asked me to and so I went.")

local kurik = greet:keyword("kurik")
kurik:respond("Kurik the genius, Kurik the mad. Is the world hollow or is the world flat?")

local challenge = greet:keyword("challenge")
challenge:respond("Down below awaits you a quest. Soon we will learn who is the best.")

local below = greet:keyword("below")
below:respond("Go down now and be attentive and quick. With the slow ones kicked out, only the fastest will stick.")

local best = greet:keyword("best")
best:respond("Change you will and run around. Find your match or return to the ground.")

local fastest = greet:keyword("fastest")
fastest:respond("If you are cunning and act smart, you might be lucky and get a reward.")

local change = greet:keyword("change")
change:respond("Since you asked that cute and nice, I offer you this strange device.")

local reward = greet:keyword("reward")
reward:respond("I'm not yet impressed and just for the rhyme ask me again but another time.")

local rhyme = greet:keyword("rhyme")
rhyme:respond("A charming smile and a rhyme on my lips, I'll give the fools a few answers and tips.")

local tibia = greet:keyword("tibia")
tibia:respond("The world is full of quarrel, pain and strife. Although not everyone has married my wife.")

local joke = greet:keyword("joke")
joke:respond("Though I am famous, I am not here to amuse, I am here to observe and give the curious clues.")

