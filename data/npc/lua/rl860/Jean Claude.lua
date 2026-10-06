-- Jean Claude - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Jean Claude.lua

local npcType = Game.createNpcType("Jean Claude")
npcType:outfit({lookType = 131, lookHead = 113, lookBody = 113, lookLegs = 113, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Jean Claude")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE KING!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"LONG LIVE THE KING!"})

