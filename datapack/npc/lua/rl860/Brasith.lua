-- Brasith - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Brasith.lua

local npcType = Game.createNpcType("Brasith")
npcType:outfit({lookType = 159, lookHead = 60, lookBody = 94, lookLegs = 58, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Brasith")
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

local shop = NpcShop("Brasith", 1)
shop:addItem(2676, 2, 0) -- banana
shop:addItem(2679, 1, 0) -- carrot
shop:addItem(2680, 1, 0) -- carrot
shop:addItem(2681, 3, 0) -- carrot
shop:addItem(2682, 8, 0) -- carrot
shop:addItem(2683, 10, 0) -- carrot
shop:addItem(2684, 3, 0) -- carrot
shop:addItem(2686, 3, 0) -- carrot
shop:addItem(8838, 4, 0) -- carrot
shop:addItem(9114, 4, 0) -- bulb of garlic

