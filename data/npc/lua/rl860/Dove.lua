-- Dove - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Dove.lua

local npcType = Game.createNpcType("Dove")
npcType:outfit({lookType = 136, lookHead = 59, lookBody = 86, lookLegs = 106, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Dove")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Come back soon, noble |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, noble |PLAYERNAME| and welcome to the post office."})

-- Ambient voices
handler:talk({{text = "If you need help with letters or parcels, just ask me. I can explain everything."}, {text = "Hey, send a letter to your friend now and then. Keep in touch, you know."}, {text = "Welcome to the post office!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Dove", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

