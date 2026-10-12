-- Beatrice - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Beatrice.lua

local npcType = Game.createNpcType("Beatrice")
npcType:outfit({lookType = 136, lookHead = 96, lookBody = 102, lookLegs = 69, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Beatrice")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"See you later, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, hiho, and ashari |PLAYERNAME|. Looking forward to {trade} with you."})

-- Ambient voices
handler:talk({{text = "Selling general goods and paperware! Come to my shop!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Beatrice", 1)
shop:addItem(1989, 6, 0) -- basket
shop:addItem(1995, 5, 0) -- blue bag
shop:addItem(2002, 20, 0) -- blue backpack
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

