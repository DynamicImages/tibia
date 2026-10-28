-- Chip — s2ward transcript port (Carlin/Chip.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Chip")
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
handler:setFarewellResponse({"Probably better that way."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Please don't keep me from my work."})

local work = greet:keyword("work")
work:respond("Shh... I don't really have a job. I need the wood I chop here, though.")

local job = greet:keyword("job")
job:respond("Shh... I don't really have a job. I need the wood I chop here, though.")

local wood = greet:keyword("wood")
wood:respond("Yeah, to be honest, it's not really my wood. It belongs to the queen. But what choice do I have?")

local queen = greet:keyword("queen")
queen:respond("Queen Eloise from Carlin likely wouldn't approve. Be so kind to keep this little secret to yourself.")

local choice = greet:keyword("choice")
choice:respond("Those bandits have my wife and kids. If I don't bring wood, I don't know what they'll do. Hell, I'd even trade some with you if you had any.")

local bandits = greet:keyword("bandits")
bandits:respond("They hide somewhere near the Plains of Havoc. I've never seen their hideout, though, they just send me messages and tell me where to leave the wood.")

local trade = greet:keyword("trade")
trade:respond("If you have a piece of wood, I'd give you some money for it. I don't have much, but I'd appreciate your help.")

local buy = greet:keyword("buy")
buy:respond("I need all the wood I can get. My hands and my back are already aching from all the chopping. If you have any for trade, let me know.")

local sell = greet:keyword("sell")
sell:respond("I don't have anything for sale.")

local name = greet:keyword("name")
name:respond("People call me Chip.")

