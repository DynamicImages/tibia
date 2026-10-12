-- Halif - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Halif.lua

local npcType = Game.createNpcType("Halif")
npcType:outfit({lookType = 146, lookHead = 95, lookBody = 2, lookLegs = 10, lookFeet = 131, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Halif")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"See you later, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, hiho, and ashari |PLAYERNAME|. Looking forward to {trade} with you."})

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Halif", 1)
shop:addItem(1989, 6, 0) -- basket
shop:addItem(1992, 5, 0) -- blue bag
shop:addItem(1999, 20, 0) -- blue backpack
shop:addItem(2005, 4, 0) -- bucket
shop:addItem(2036, 20, 6) -- watch
shop:addItem(2044, 8, 0) -- lamp
shop:addItem(2047, 2, 0) -- candlestick
shop:addItem(2050, 2, 0) -- torch
shop:addItem(2120, 50, 15) -- rope
shop:addItem(2405, 0, 3) -- sickle
shop:addItem(2416, 260, 50) -- crowbar
shop:addItem(2550, 50, 10) -- scythe
shop:addItem(2553, 50, 15) -- pick
shop:addItem(2554, 50, 8) -- shovel
shop:addItem(2560, 0, 10) -- mirror
shop:addItem(2578, 280, 75) -- closed trap
shop:addItem(2580, 150, 40) -- fishing rod
shop:addItem(2600, 0, 8) -- inkwell
shop:addItem(3976, 1, 0) -- worm
shop:addItem(7956, 222, 0) -- waterball
shop:addItem(10223, 1000, 0) -- crowbar

