-- Yaman - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Haroun.lua

local npcType = Game.createNpcType("Yaman")
npcType:outfit({lookType = 103, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Yaman")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, human."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, human |PLAYERNAME|. How can a humble djinn be of service?"})

greet:keyword({"job"}):respond("I'm an old djinn, I buy several items, and sell a few myself.")

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Yaman", 1)
shop:addItem(2161, 100, 30) -- Strange talisman
shop:addItem(2164, 5000, 250) -- Might ring
shop:addItem(2167, 2000, 100) -- Energy ring
shop:addItem(2168, 900, 50) -- Life ring
shop:addItem(2169, 2000, 100) -- Time ring
shop:addItem(2170, 100, 50) -- Silver amulet
shop:addItem(2181, 0, 2000) -- Terra rod
shop:addItem(2182, 0, 100) -- Snakebite rod
shop:addItem(2183, 0, 3000) -- Hailstorm rod
shop:addItem(2185, 0, 1000) -- Necrotic rod
shop:addItem(2186, 0, 200) -- Moonlight rod
shop:addItem(2194, 0, 50) -- Mysterious Fetish
shop:addItem(2200, 700, 100) -- Protection amulet
shop:addItem(2201, 1000, 100) -- Dragon necklace
shop:addItem(2213, 2000, 100) -- Dwarven ring
shop:addItem(2214, 2000, 100) -- Ring of healing
shop:addItem(2327, 0, 100) -- Ankh
shop:addItem(8910, 0, 4400) -- Underworld Rod
shop:addItem(8911, 0, 1500) -- Northwind Rod
shop:addItem(8912, 0, 3600) -- Springsprout Rod

