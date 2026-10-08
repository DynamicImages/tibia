-- Harkath Bloodblade - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Harkath Bloodblade.lua

local npcType = Game.createNpcType("Harkath Bloodblade")
npcType:outfit({lookType = 131, lookHead = 76, lookBody = 38, lookLegs = 38, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Harkath Bloodblade")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Address me with my title, commoner |PLAYERNAME|!"})

