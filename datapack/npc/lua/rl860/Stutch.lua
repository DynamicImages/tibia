-- Stutch - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Harsky.lua

local npcType = Game.createNpcType("Stutch")
npcType:outfit({lookType = 131, lookHead = 79, lookBody = 79, lookLegs = 79, lookFeet = 79, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Stutch")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE KING! You may leave now!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"MIND YOUR MANNERS COMMONER! To address the king greet with his title!"})

