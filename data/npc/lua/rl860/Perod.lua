-- Perod - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: default.lua

local npcType = Game.createNpcType("Perod")
npcType:outfit({lookType = 128, lookHead = 58, lookBody = 68, lookLegs = 12, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Perod")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, dear |PLAYERNAME|. What do you need? I sell general {equipment} and {distance} weapons."})

-- Ambient voices
handler:talk({{text = "Stop by before embarking on your great adventure! Distance weapons and general equipment on sale today!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares. If you're only interested in {distance} equipment or a {football}, let me know.")
trade:shop(1)

local shop = NpcShop("Perod", 1)
shop:addItem(1949, 5, 0) -- scroll
shop:addItem(1990, 10, 0) -- present
shop:addItem(2050, 2, 0) -- torch
shop:addItem(2120, 50, 0) -- rope
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2399, 42, 0) -- throwing star
shop:addItem(2420, 40, 0) -- machete
shop:addItem(2455, 500, 120) -- crossbow
shop:addItem(2456, 400, 100) -- bow
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow
shop:addItem(2547, 7, 0) -- power bolt
shop:addItem(2550, 50, 0) -- scythe
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 50, 0) -- shovel
shop:addItem(2580, 150, 0) -- fishing rod
shop:addItem(3939, 5, 0) -- camouflage bag
shop:addItem(3940, 20, 0) -- camouflage backpack
shop:addItem(3976, 1, 0) -- worm
shop:addItem(6091, 20, 0) -- watch
shop:addItem(6538, 30, 0) -- valentine's card
shop:addItem(7363, 5, 0) -- piercing bolt
shop:addItem(7364, 5, 0) -- sniper arrow
shop:addItem(7365, 7, 0) -- onyx arrow
shop:addItem(7378, 15, 0) -- royal spear
shop:addItem(7838, 5, 0) -- flash arrow
shop:addItem(7839, 5, 0) -- shiver arrow
shop:addItem(7840, 5, 0) -- flaming arrow
shop:addItem(7850, 5, 0) -- earth arrow

