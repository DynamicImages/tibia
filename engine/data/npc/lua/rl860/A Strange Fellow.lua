-- A Strange Fellow - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/A Strange Fellow.lua

local npcType = Game.createNpcType("A Strange Fellow")
npcType:outfit({lookType = 128, lookHead = 76, lookBody = 43, lookLegs = 38, lookFeet = 76, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("A Strange Fellow")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

