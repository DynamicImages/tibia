-- Padreia - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Padreia.lua

local npcType = Game.createNpcType("Padreia")
npcType:outfit({lookType = 138, lookHead = 0, lookBody = 87, lookLegs = 85, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Padreia")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to our humble guild, wanderer. May I be of any assistance to you?"})

