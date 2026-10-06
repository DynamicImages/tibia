-- Iyad - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Iyad.lua

local npcType = Game.createNpcType("Iyad")
npcType:outfit({lookType = 146, lookHead = 95, lookBody = 93, lookLegs = 50, lookFeet = 76, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Iyad")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, traveller |PLAYERNAME|. Where do you want me to fly you?"})

-- Ambient voices
handler:talk({{text = "Feel the wind in your hair during one of my carpet rides!"}}, 120000)

