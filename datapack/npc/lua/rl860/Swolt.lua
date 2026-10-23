-- Swolt - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Swolt.lua

local npcType = Game.createNpcType("Swolt")
npcType:outfit({lookType = 160, lookHead = 77, lookBody = 80, lookLegs = 79, lookFeet = 97, lookAddons = 0})
npcType:health(185)
npcType:maxHealth(185)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Swolt")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

