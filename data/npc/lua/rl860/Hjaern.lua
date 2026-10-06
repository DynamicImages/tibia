-- Hjaern - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Hjaern.lua

local npcType = Game.createNpcType("Hjaern")
npcType:outfit({lookType = 154, lookHead = 19, lookBody = 94, lookLegs = 95, lookFeet = 79, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Hjaern")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|! What do you need?"})

local trade = greet:keyword({"trade"})
trade:respond("Here is my offer.")
trade:shop(1)

local shop = NpcShop("Hjaern", 1)
shop:addItem(7290, 0, 2000) -- shard

