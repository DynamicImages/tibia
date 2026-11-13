-- Gaberiel -- auto-converted transcript port (MODERN NpcsHandler style).
-- Source: s2ward/wiki transcript pairs (see spec.md for provenance + OPEN flags).
-- No spawn is placed by this file (era ruling); no outfit is invented (transcript-silent -> engine default).
-- No storage, quest logic, item grant, price, or travel mechanic is wired from a transcript.
local npcType = Game.createNpcType("Gaberiel")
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
greet:setGreetResponse({"Hi, |PLAYERNAME|! Nice to meet you again. You already got your observer tapestry!"})

