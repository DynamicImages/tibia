-- Serafin - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Serafin.lua

local npcType = Game.createNpcType("Serafin")
npcType:outfit({lookType = 129, lookHead = 96, lookBody = 123, lookLegs = 86, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Serafin")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Of course, take a look at my tasty offers.")
trade:shop(1)

local shop = NpcShop("Serafin", 1)
shop:addItem(2675, 10, 0) -- orange
shop:addItem(2676, 5, 0) -- banana
shop:addItem(2677, 1, 0) -- blueberry
shop:addItem(2679, 1, 0) -- cherry
shop:addItem(2680, 2, 0) -- strawberry
shop:addItem(2681, 3, 0) -- mango
shop:addItem(2682, 10, 0) -- melon
shop:addItem(2683, 10, 0) -- pumpkin
shop:addItem(2684, 3, 0) -- carrot
shop:addItem(2686, 3, 0) -- mango
shop:addItem(2787, 10, 0) -- strawberry
shop:addItem(5097, 10, 0) -- mango
shop:addItem(5865, 100, 0) -- juice squeezer
shop:addItem(8838, 4, 0) -- potato
shop:addItem(8841, 3, 0) -- mango

