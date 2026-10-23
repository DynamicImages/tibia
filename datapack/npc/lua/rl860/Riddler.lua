-- Riddler - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Riddler.lua

local npcType = Game.createNpcType("Riddler")
npcType:outfit({lookType = 48, lookHead = 20, lookBody = 30, lookLegs = 40, lookFeet = 50, lookAddons = 0})
npcType:health(150)
npcType:maxHealth(150)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Riddler")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"It's better that you went away..."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"|PLAYERNAME|! HEHE! Another fool! Excellent!"})

