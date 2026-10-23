-- Fenbala - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Fenbala.lua

local npcType = Game.createNpcType("Fenbala")
npcType:outfit({lookType = 139, lookHead = 77, lookBody = 52, lookLegs = 64, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Fenbala")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE QUEEN!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"MIND YOUR MANNERS COMMONER! To address the queen greet with her title!"})

