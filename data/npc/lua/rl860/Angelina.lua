-- Angelina - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Angelina.lua

local npcType = Game.createNpcType("Angelina")
npcType:outfit({lookType = 136, lookHead = 57, lookBody = 79, lookLegs = 98, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Angelina")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May the gods bless you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"The gods must be praised that I am finally saved."})

