-- Edron Guardsman - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Edron Guardsman.lua

local npcType = Game.createNpcType("Edron Guardsman")
npcType:outfit({lookType = 131, lookHead = 57, lookBody = 19, lookLegs = 57, lookFeet = 95, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Edron Guardsman")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Move on!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Move on!"})

