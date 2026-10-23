-- Tarak - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Tarak Sunken.lua

local npcType = Game.createNpcType("Tarak Sunken")
npcType:outfit({lookType = 153, lookHead = 115, lookBody = 31, lookLegs = 28, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Tarak Sunken")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi |PLAYERNAME|. Want to go back to Yalahar? Just ask me for a free {passage}."})

greet:keyword({"trip"}):respond("I can take you to {Inner City}.")

