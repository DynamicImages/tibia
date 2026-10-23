-- Baltim - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Baltim.lua

local npcType = Game.createNpcType("Baltim")
npcType:outfit({lookType = 129, lookHead = 114, lookBody = 97, lookLegs = 39, lookFeet = 20, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Baltim")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my hut |PLAYERNAME|!"})

local trade = greet:keyword({"trade"})
trade:respond("Sure.")
trade:shop(1)

local shop = NpcShop("Baltim", 1)
shop:addItem(2376, 0, 25) -- i
shop:addItem(2377, 0, 450) -- i
shop:addItem(2378, 0, 80) -- i
shop:addItem(2379, 0, 2) -- i
shop:addItem(2380, 0, 4) -- i
shop:addItem(2381, 0, 400) -- i
shop:addItem(2384, 0, 5) -- i
shop:addItem(2385, 0, 12) -- i
shop:addItem(2386, 0, 7) -- i
shop:addItem(2389, 0, 3) -- i
shop:addItem(2394, 0, 90) -- i
shop:addItem(2398, 0, 30) -- i
shop:addItem(2406, 0, 10) -- i
shop:addItem(2417, 0, 120) -- i
shop:addItem(2457, 0, 190) -- i
shop:addItem(2458, 0, 17) -- i
shop:addItem(2461, 0, 4) -- i
shop:addItem(2463, 0, 400) -- i
shop:addItem(2464, 0, 70) -- i
shop:addItem(2465, 0, 150) -- i
shop:addItem(2467, 0, 12) -- i
shop:addItem(2509, 0, 80) -- i
shop:addItem(2512, 0, 5) -- i
shop:addItem(2513, 0, 95) -- i
shop:addItem(2648, 0, 25) -- i
shop:addItem(10566, 0, 30) -- i
shop:addItem(10574, 0, 135) -- i
shop:addItem(11218, 0, 120) -- i
shop:addItem(11232, 0, 100) -- i

