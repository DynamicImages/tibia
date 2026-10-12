-- Ulala - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Ulala.lua

local npcType = Game.createNpcType("Ulala")
npcType:outfit({lookType = 128, lookHead = 17, lookBody = 54, lookLegs = 114, lookFeet = 0, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ulala")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Spirits protect you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Spirits welcome you."})

