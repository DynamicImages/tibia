-- Shiantis - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Shiantis.lua

local npcType = Game.createNpcType("Shiantis")
npcType:outfit({lookType = 136, lookHead = 0, lookBody = 36, lookLegs = 13, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Shiantis")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|. What is your need today? Ask me for a {trade} to check out my offers."})

-- Ambient voices
handler:talk({{text = "Containers, decoration and general goods, all here!"}}, 120000)

