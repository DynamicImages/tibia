-- Lynda - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Lynda.lua

local npcType = Game.createNpcType("Lynda")
npcType:outfit({lookType = 138, lookHead = 79, lookBody = 83, lookLegs = 86, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Lynda")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome in the name of the gods, pilgrim |PLAYERNAME|!"})

