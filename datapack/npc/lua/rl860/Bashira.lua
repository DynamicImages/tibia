-- Bashira - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Bashira.lua

local npcType = Game.createNpcType("Bashira")
npcType:outfit({lookType = 159, lookHead = 78, lookBody = 62, lookLegs = 97, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Bashira")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Bashira", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- scroll
shop:addItem(1952, 12, 0) -- document
shop:addItem(1958, 15, 0) -- book
shop:addItem(1990, 10, 0) -- present box
shop:addItem(1997, 5, 0) -- golden bag
shop:addItem(2004, 20, 0) -- golden backpack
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
shop:addItem(10223, 1000, 0) -- crowbar

