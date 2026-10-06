-- Borkas - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Borkas.lua

local npcType = Game.createNpcType("Borkas")
npcType:outfit({lookType = 128, lookHead = 59, lookBody = 82, lookLegs = 58, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Borkas")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Thanks and see ya."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hey |PLAYERNAME|, what'cha want?"})

-- Ambient voices
handler:talk({{text = "Welcome to the house of fashion, Iron Sparrow!"}}, 120000)

