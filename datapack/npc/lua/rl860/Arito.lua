-- Arito - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Arito.lua

local npcType = Game.createNpcType("Arito")
npcType:outfit({lookType = 132, lookHead = 59, lookBody = 74, lookLegs = 62, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Arito")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Do visit us again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be mourned, pilgrim in flesh. Be mourned in my tavern."})

-- Ambient voices
handler:talk({{text = "Come have a drink in the Hard Rock Racing Track."}}, 120000)

