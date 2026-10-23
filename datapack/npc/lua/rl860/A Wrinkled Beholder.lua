-- A Wrinkled Beholder - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/A Wrinkled Beholder.lua

local npcType = Game.createNpcType("A Wrinkled Beholder")
npcType:outfit({lookType = 17, lookHead = 20, lookBody = 30, lookLegs = 40, lookFeet = 50, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("A Wrinkled Beholder")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Wait right there. I will eat you after writing down what I found out."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"What is this? An optically challenged entity called |PLAYERNAME|. How fascinating!"})

