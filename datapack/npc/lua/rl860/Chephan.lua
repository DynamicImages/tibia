-- Chephan - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Chephan.lua

local npcType = Game.createNpcType("Chephan")
npcType:outfit({lookType = 128, lookHead = 2, lookBody = 26, lookLegs = 115, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Chephan")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"So long, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ah, looking for some cooking utensils today, |PLAYERNAME|? Welcome!"})

greet:keyword({"cooking"}):respond("I offer the best cooking utensils in town. If you like to see my offers, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Cooking utensils and kitchen equipment! For pros and starters!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Yes, here you are. Choose whatever you need.")
trade:shop(1)

local shop = NpcShop("Chephan", 1)
shop:addItem(2005, 1, 0) -- bucket
shop:addItem(2007, 1, 0) -- bottle
shop:addItem(2012, 1, 0) -- mug
shop:addItem(2013, 1, 0) -- cup
shop:addItem(2014, 10, 0) -- jug
shop:addItem(2035, 6, 0) -- plate
shop:addItem(2561, 20, 0) -- baking tray
shop:addItem(2562, 0, 0) -- pot
shop:addItem(2563, 20, 0) -- pan
shop:addItem(2564, 10, 0) -- fork
shop:addItem(2565, 10, 0) -- spoon
shop:addItem(2566, 10, 0) -- knife
shop:addItem(2567, 5, 0) -- wooden spoon
shop:addItem(2568, 15, 0) -- cleaver
shop:addItem(2569, 12, 0) -- oven spatula
shop:addItem(2570, 12, 0) -- rolling pin

