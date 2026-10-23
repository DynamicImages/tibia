-- The Bone Master - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/bone.lua

local npcType = Game.createNpcType("The Bone Master")
npcType:outfit({lookType = 145, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("The Bone Master")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"We will meet again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my little realm."})

