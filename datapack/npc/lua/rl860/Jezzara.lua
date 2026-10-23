-- Jezzara - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Jezzara.lua

local npcType = Game.createNpcType("Jezzara")
npcType:outfit({lookType = 138, lookHead = 3, lookBody = 43, lookLegs = 91, lookFeet = 97, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Jezzara")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May enlightenment be your path."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be mourned pilgrim in flesh. Talking of flesh, maybe you'd enjoy some {food}?"})

greet:keyword({"food"}):respond("I can offer you meat, ham, salmon, fish, fruits and vegetables. If you'd like to see my offers, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Food of various kinds, have a look."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Sure, take a look at my offers.")
trade:shop(1)

local shop = NpcShop("Jezzara", 1)
shop:addItem(2667, 2, 0) -- fish
shop:addItem(2668, 7, 0) -- salmon
shop:addItem(2671, 15, 0) -- ham
shop:addItem(2672, 25, 0) -- dragon ham
shop:addItem(2675, 9, 0) -- orange
shop:addItem(2676, 5, 0) -- banana
shop:addItem(2681, 8, 0) -- grape
shop:addItem(2682, 13, 0) -- melon
shop:addItem(2683, 6, 0) -- pumpkin
shop:addItem(2684, 8, 0) -- carrot
shop:addItem(2685, 10, 0) -- tomato
shop:addItem(8843, 2, 0) -- onion
shop:addItem(8844, 2, 0) -- jalapeno pepper
shop:addItem(9114, 3, 0) -- bulb of garlic

