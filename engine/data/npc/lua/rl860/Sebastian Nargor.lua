-- Sebastian - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Sebastian Nargor.lua

local npcType = Game.createNpcType("Sebastian Nargor")
npcType:outfit({lookType = 151, lookHead = 95, lookBody = 53, lookLegs = 109, lookFeet = 115, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Sebastian Nargor")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ho, |PLAYERNAME|!"})

