-- Dankwart - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Dankwart.lua

local npcType = Game.createNpcType("Dankwart")
npcType:outfit({lookType = 128, lookHead = 21, lookBody = 97, lookLegs = 58, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Dankwart")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there and welcome to my tavern. Have a drink."})

-- Ambient voices
handler:talk({{text = "Come to my tavern if you're hungry or thirsty, traveller."}}, 120000)

