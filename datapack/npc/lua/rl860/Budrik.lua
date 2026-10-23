-- Budrik - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/budrik.lua

local npcType = Game.createNpcType("Budrik")
npcType:outfit({lookType = 160, lookHead = 94, lookBody = 76, lookLegs = 58, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Budrik")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Happy hunting, old chap! Come back to me when you are done hunting."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hiho, hiho |PLAYERNAME|."})

