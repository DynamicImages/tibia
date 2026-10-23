-- Ariella - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Ariella.lua

local npcType = Game.createNpcType("Ariella")
npcType:outfit({lookType = 155, lookHead = 115, lookBody = 3, lookLegs = 1, lookFeet = 76, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ariella")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there |PLAYERNAME|, and welcome to my tavern."})

-- Ambient voices
handler:talk({{text = "Have a drink in Meriana's only tavern!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, take a look at my tasty offers.")
trade:shop(1)

local shop = NpcShop("Ariella", 1)
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2673, 5, 0) -- pear
shop:addItem(2674, 5, 0) -- apple
shop:addItem(2675, 10, 0) -- orange
shop:addItem(2676, 5, 0) -- banana
shop:addItem(2677, 1, 0) -- blueberry
shop:addItem(2680, 2, 0) -- strawberry
shop:addItem(2682, 10, 0) -- melon
shop:addItem(2683, 10, 0) -- pumpkin
shop:addItem(2696, 6, 0) -- cheese
shop:addItem(5097, 10, 0) -- mango
shop:addItem(5865, 100, 0) -- juice squeezer
shop:addItem(6393, 100, 0) -- valentine's Cake

