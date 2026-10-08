-- Imbul - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Imbul.lua

local npcType = Game.createNpcType("Imbul")
npcType:outfit({lookType = 128, lookHead = 95, lookBody = 2, lookLegs = 63, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Imbul")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi, |PLAYERNAME|. If you want me to transport you to the other end of the city, feel free to ask me for a passage."})

