-- Soilance - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Soilance.lua

local npcType = Game.createNpcType("Soilance")
npcType:outfit({lookType = 128, lookHead = 79, lookBody = 48, lookLegs = 21, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Soilance")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"You'll come back when you are hungry enough."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi, |PLAYERNAME|. I assume you are here for a good old trade."})

-- Ambient voices
handler:talk({{text = "Come have a drink in the Hard Rock Racing Track."}}, 120000)

