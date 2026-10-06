-- Emma - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Emma.lua

local npcType = Game.createNpcType("Emma")
npcType:outfit({lookType = 139, lookHead = 79, lookBody = 71, lookLegs = 51, lookFeet = 15, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Emma")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE QUEEN! You may leave now!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"HAIL TO THE QUEEN!"})

