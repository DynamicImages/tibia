-- Rodney - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Rodney.lua

local npcType = Game.createNpcType("Rodney")
npcType:outfit({lookType = 128, lookHead = 95, lookBody = 100, lookLegs = 116, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rodney")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, |PLAYERNAME|. If you're looking for {fruits}, you've come to the right place."})

greet:keyword({"fruits"}):respond("I have apples, cherries, grapes, plums, raspberries and pears. Ask me for a {trade} if you're interested.")
greet:keyword({"job"}):respond("I sell some local fruits.")
greet:keyword({"name"}):respond("My name is Rodney.")

-- Ambient voices
handler:talk({{text = "Apples, cherries, grapes and pears! All fresh, all tasty!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Rodney", 1)
shop:addItem(2673, 4, 0) -- pear
shop:addItem(2674, 3, 0) -- red apple
shop:addItem(2679, 1, 0) -- cherry
shop:addItem(2681, 3, 0) -- grapes
shop:addItem(4849, 200, 0) -- sample of venorean spice
shop:addItem(8839, 3, 0) -- plum
shop:addItem(8840, 1, 0) -- raspberry

