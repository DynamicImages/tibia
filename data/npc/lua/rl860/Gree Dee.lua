-- Gree Dee - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Gree Dee.lua

local npcType = Game.createNpcType("Gree Dee")
npcType:outfit({lookType = 129, lookHead = 97, lookBody = 77, lookLegs = 87, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Gree Dee")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"You really should have bought some extra stuff, just in case."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted esteemed customer with a full purse!"})

-- Ambient voices
handler:talk({{text = "Come and buy at a cheap rate!"}, {text = "Feel FREE to buy my ITEMS!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("You will not believe how cheap my items are.")
trade:shop(1)

local shop = NpcShop("Gree Dee", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- scroll
shop:addItem(1952, 12, 0) -- document
shop:addItem(1958, 15, 0) -- book
shop:addItem(1990, 10, 0) -- present box
shop:addItem(2005, 1, 0) -- bucket
shop:addItem(2006, 100, 0) -- vial of oil
shop:addItem(2007, 3, 0) -- bottle
shop:addItem(2035, 6, 0) -- plate
shop:addItem(2036, 20, 0) -- watch
shop:addItem(2047, 2, 0) -- candlestick
shop:addItem(2050, 2, 0) -- torch
shop:addItem(2120, 50, 8) -- rope
shop:addItem(2416, 260, 0) -- crowbar
shop:addItem(2420, 40, 0) -- machete
shop:addItem(2550, 50, 0) -- scythe
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 50, 0) -- shovel
shop:addItem(2580, 150, 0) -- fishing rod
shop:addItem(3976, 1, 0) -- worm
shop:addItem(5908, 10000, 0) -- obsidian knife
shop:addItem(5942, 10000, 0) -- blessed wooden stake
shop:addItem(9774, 20, 0) -- golden backpack
shop:addItem(9775, 5, 0) -- golden bag
shop:addItem(9930, 100, 0) -- rust remover
shop:addItem(10223, 1000, 0) -- crowbar
shop:addItem(10511, 10000, 0) -- scyzoryk
shop:addItem(10513, 10000, 0) -- scyzoryk
shop:addItem(10516, 10000, 0) -- scyzoryk

