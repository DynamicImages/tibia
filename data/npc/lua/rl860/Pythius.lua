-- Pythius The Rotten - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Pythius The Rotten.lua

local npcType = Game.createNpcType("Pythius The Rotten")
npcType:outfit({lookType = 231, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Pythius The Rotten")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"YOU ARE ALWAYS WELCOME HERE."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I AWAITED YOU!"})

