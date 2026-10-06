-- Blossom Bonecrusher - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Blossom Bonecrusher.lua

local npcType = Game.createNpcType("Blossom Bonecrusher")
npcType:outfit({lookType = 139, lookHead = 96, lookBody = 19, lookLegs = 63, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Blossom Bonecrusher")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE QUEEN!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"LONG LIVE THE QUEEN!"})

