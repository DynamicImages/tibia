-- Imalas - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Imalas.lua

local npcType = Game.createNpcType("Imalas")
npcType:outfit({lookType = 128, lookHead = 115, lookBody = 10, lookLegs = 39, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Imalas")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|! What do you need? If it's {food}, you've come to the right place."})

greet:keyword({"food"}):respond("I offer quite a lot of food. Ask me for a {trade} if you're hungry.")

-- Ambient voices
handler:talk({{text = "Fresh food! Finest quality!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Yep, take a good look.")
trade:shop(1)

local shop = NpcShop("Imalas", 1)
shop:addItem(2676, 2, 0) -- banana
shop:addItem(2679, 1, 0) -- cherry
shop:addItem(2681, 3, 0) -- grapes
shop:addItem(2682, 8, 0) -- melon
shop:addItem(2683, 10, 0) -- pumpkin
shop:addItem(2684, 2, 0) -- carrot
shop:addItem(2687, 2, 0) -- cookie
shop:addItem(2690, 2, 0) -- roll
shop:addItem(2691, 3, 0) -- brown bread
shop:addItem(2695, 2, 0) -- egg
shop:addItem(2696, 5, 0) -- cheese

