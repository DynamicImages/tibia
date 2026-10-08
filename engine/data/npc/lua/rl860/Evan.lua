-- Evan - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Evan.lua

local npcType = Game.createNpcType("Evan")
npcType:outfit({lookType = 132, lookHead = 115, lookBody = 87, lookLegs = 81, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Evan")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello there. What are you doing in the distillery?"})

local trade = greet:keyword({"trade"})
trade:respond("A fire bug? Those are needed for sugar cane harvesting. Help yourself.")
trade:shop(1)

local shop = NpcShop("Evan", 1)
shop:addItem(5468, 100, 0) -- fire bug

