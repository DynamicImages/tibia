-- Raymond Striker - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/raymondstriker.lua

local npcType = Game.createNpcType("Raymond Striker")
npcType:outfit({lookType = 151, lookHead = 58, lookBody = 77, lookLegs = 60, lookFeet = 114, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Raymond Striker")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted."})

