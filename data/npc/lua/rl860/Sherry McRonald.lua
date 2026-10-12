-- Sherry McRonald - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Sherry McRonald.lua

local npcType = Game.createNpcType("Sherry McRonald")
npcType:outfit({lookType = 136, lookHead = 78, lookBody = 94, lookLegs = 38, lookFeet = 58, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Sherry McRonald")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Grace our home with another visit soon, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|! Welcome to our humble farm. If you need food, just ask me for a {trade}."})

-- Ambient voices
handler:talk({{text = "Isn't this a beautiful day? Perfect for farming."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Sherry McRonald", 1)
shop:addItem(2679, 5, 0) -- cherry
shop:addItem(2682, 8, 0) -- melon
shop:addItem(2683, 10, 0) -- pumpkin
shop:addItem(2689, 0, 2) -- bread
shop:addItem(2696, 5, 0) -- cheese

