-- Red Lilly - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Red Lilly.lua

local npcType = Game.createNpcType("Red Lilly")
npcType:outfit({lookType = 136, lookHead = 77, lookBody = 21, lookLegs = 27, lookFeet = 30, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Red Lilly")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye sweetie."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello sweetie. If you need general {equipment}, stuff like that, let me know."})

greet:keyword({"equipment"}):respond("I have shovels, picks, scythes, bags, ropes, backpacks, plates, scrolls, watches, some lightsources, and other stuff. Just ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Come visit my little pawnshop! General equipment and such. Don't miss it!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares. Remember that if you buy vials of oil, there's a deposit of 5 gold on the empty one.")
trade:shop(1)

local shop = NpcShop("Red Lilly", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- sroll
shop:addItem(1952, 12, 0) -- document
shop:addItem(1990, 10, 0) -- present box
shop:addItem(2005, 4, 0) -- bucket
shop:addItem(2006, 20, 0) -- vial of oil
shop:addItem(2007, 3, 0) -- bottle
shop:addItem(2013, 2, 0) -- cup
shop:addItem(2031, 20, 0) -- waterskin of water
shop:addItem(2035, 6, 0) -- plate
shop:addItem(2036, 20, 0) -- watch
shop:addItem(2041, 8, 0) -- candelabrum
shop:addItem(2050, 2, 0) -- torch
shop:addItem(2120, 50, 8) -- rope
shop:addItem(2550, 50, 0) -- scythe
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 50, 0) -- shovel
shop:addItem(2580, 150, 0) -- fishing rod
shop:addItem(3976, 1, 0) -- worm
shop:addItem(5949, 20, 0) -- beach backpack
shop:addItem(5950, 4, 0) -- beach bag
shop:addItem(9930, 100, 0) -- rust remover
shop:addItem(10223, 1000, 0) -- crowbar

