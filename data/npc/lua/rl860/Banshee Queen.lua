-- The Queen of the Banshee - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: bansheequeen.lua

local npcType = Game.createNpcType("The Queen of the Banshee")
npcType:outfit({lookType = 78, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(1000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("The Queen of the Banshee")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"We will meet again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, dear visitor. Come and stay ... a while."})

