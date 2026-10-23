-- Snake Eye - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Snake Eye.lua

local npcType = Game.createNpcType("Snake Eye")
npcType:outfit({lookType = 73, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Snake Eye")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Get lost, stinky dragon."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi |PLAYERNAME|. Come in and have a drink."})

