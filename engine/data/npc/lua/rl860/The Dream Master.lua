-- The Dream Master - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/dream.lua

local npcType = Game.createNpcType("The Dream Master")
npcType:outfit({lookType = 130, lookHead = 19, lookBody = 21, lookLegs = 1, lookFeet = 39, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("The Dream Master")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. May the gods watch over your path."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, visitor."})

