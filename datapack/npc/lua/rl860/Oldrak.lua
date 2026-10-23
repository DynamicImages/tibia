-- Oldrak - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Oldrak.lua

local npcType = Game.createNpcType("Oldrak")
npcType:outfit({lookType = 57, lookHead = 115, lookBody = 113, lookLegs = 31, lookFeet = 38, lookAddons = 3})
npcType:health(150)
npcType:maxHealth(150)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Oldrak")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|! Rarely I can welcome visitors in these days."})

