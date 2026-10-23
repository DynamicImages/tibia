-- Malunga - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Malunga.lua

local npcType = Game.createNpcType("Malunga")
npcType:outfit({lookType = 149, lookHead = 95, lookBody = 78, lookLegs = 3, lookFeet = 2, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Malunga")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my house, |PLAYERNAME|!"})

local trade = greet:keyword({"trade"})
trade:respond("I'm currently interested in these materials.")
trade:shop(1)

local shop = NpcShop("Malunga", 1)
shop:addItem(10550, 0, 15) -- i
shop:addItem(10553, 0, 500) -- i
shop:addItem(10556, 0, 50) -- i
shop:addItem(10557, 0, 45) -- i
shop:addItem(10559, 0, 100) -- i
shop:addItem(10567, 0, 25) -- i
shop:addItem(10575, 0, 85) -- i
shop:addItem(10579, 0, 420) -- i
shop:addItem(10583, 0, 200) -- i
shop:addItem(10584, 0, 150) -- i
shop:addItem(10599, 0, 115) -- i
shop:addItem(10609, 0, 10) -- i
shop:addItem(11192, 0, 80) -- i
shop:addItem(11194, 0, 55) -- i
shop:addItem(11202, 0, 30) -- i
shop:addItem(11212, 0, 28) -- i
shop:addItem(11217, 0, 360) -- i
shop:addItem(11219, 0, 50) -- i
shop:addItem(11220, 0, 600) -- i
shop:addItem(11224, 0, 800) -- i
shop:addItem(11322, 0, 110) -- i
shop:addItem(11331, 0, 250) -- i
shop:addItem(11360, 0, 700) -- i
shop:addItem(11361, 0, 200) -- i

