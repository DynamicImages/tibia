-- Pino - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Pino.lua

local npcType = Game.createNpcType("Pino")
npcType:outfit({lookType = 128, lookHead = 115, lookBody = 0, lookLegs = 67, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Pino")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, traveller |PLAYERNAME|. Where do you want me to fly you?"})

-- Ambient voices
handler:talk({{text = "Feel the wind in your hair during one of my carpet rides!"}}, 120000)

