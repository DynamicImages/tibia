-- Aneus - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Aneus.lua

local npcType = Game.createNpcType("Aneus")
npcType:outfit({lookType = 129, lookHead = 0, lookBody = 50, lookLegs = 58, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Aneus")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and take care of you!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings adventurer |PLAYERNAME|. What leads you to me?"})

