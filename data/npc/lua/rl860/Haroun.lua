-- Haroun - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Haroun.lua

local npcType = Game.createNpcType("Haroun")
npcType:outfit({lookType = 80, lookHead = 20, lookBody = 30, lookLegs = 40, lookFeet = 50, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Haroun")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, human."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, human |PLAYERNAME|. How can a humble djinn be of service?"})

greet:keyword({"job"}):respond("I'm an old djinn, I buy several items, and sell a few myself.")

