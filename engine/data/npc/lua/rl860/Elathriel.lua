-- Elathriel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Elathriel.lua

local npcType = Game.createNpcType("Elathriel")
npcType:outfit({lookType = 64, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Elathriel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Asha Thrazi, stranger."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted |PLAYERNAME|. What is your business near the hellgate?"})

