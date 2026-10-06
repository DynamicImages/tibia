-- Gorn - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Gorn.lua

local npcType = Game.createNpcType("Gorn")
npcType:outfit({lookType = 129, lookHead = 58, lookBody = 68, lookLegs = 101, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Gorn")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. What sort of {goods} do you need?"})

greet:keyword({"goods"}):respond("My inventory of general goods and paperware is large, ask me for a {trade} to take a look.")

-- Ambient voices
handler:talk({{text = "General goods and paperware for sale!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Gorn", 1)
shop:addItem(1948, 8, 0) -- parchment
shop:addItem(1949, 5, 0) -- scroll
shop:addItem(1950, 15, 0) -- book
shop:addItem(1952, 12, 0) -- document
shop:addItem(1955, 15, 0) -- book
shop:addItem(1958, 15, 0) -- book
shop:addItem(1987, 5, 0) -- bag
shop:addItem(1988, 20, 0) -- backpack
shop:addItem(1990, 10, 0) -- present box
shop:addItem(2007, 3, 0) -- bottle
shop:addItem(2035, 6, 0) -- plate
shop:addItem(2036, 20, 0) -- watch
shop:addItem(2050, 2, 0) -- torch
shop:addItem(2120, 50, 0) -- rope
shop:addItem(2420, 40, 0) -- machete
shop:addItem(2550, 50, 0) -- scythe
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 50, 0) -- shovel
shop:addItem(2580, 150, 0) -- fishing rod
shop:addItem(3976, 1, 0) -- worm
shop:addItem(5908, 10000, 0) -- obsidian knife
shop:addItem(5942, 10000, 0) -- blessed wooden stake
shop:addItem(6538, 30, 0) -- valentines card
shop:addItem(9930, 100, 0) -- rust remover
shop:addItem(10223, 1000, 0) -- crowbar
shop:addItem(10511, 10000, 0) -- scyzoryk
shop:addItem(10513, 10000, 0) -- scyzoryk
shop:addItem(10516, 10000, 0) -- scyzoryk
shop:addItem(10519, 20, 0) -- orange backpack
shop:addItem(10520, 5, 0) -- orange bag

