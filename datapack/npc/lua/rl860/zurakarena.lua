-- Zurak - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: default.lua

local npcType = Game.createNpcType("zurakarena")
npcType:outfit({lookType = 114, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(150)
npcType:maxHealth(150)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("zurakarena")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|. If you don't know where to flow, say {travel}."})

