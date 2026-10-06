-- Captain Haba - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Haba Ship.lua

local npcType = Game.createNpcType("Captain Haba Ship")
npcType:outfit({lookType = 98, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Haba Ship")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Harrr, landlubber wha'd ya want?"})

