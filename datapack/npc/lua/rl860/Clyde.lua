-- Clyde - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Clyde.lua

local npcType = Game.createNpcType("Clyde")
npcType:outfit({lookType = 128, lookHead = 98, lookBody = 40, lookLegs = 48, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Clyde")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, visit us again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, dear customer. Have a {drink} and some {food}."})

-- Ambient voices
handler:talk({{text = "Sit down, have a drink and relax!"}}, 120000)

