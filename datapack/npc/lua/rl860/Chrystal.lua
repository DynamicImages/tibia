-- Chrystal - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Chrystal.lua

local npcType = Game.createNpcType("Chrystal")
npcType:outfit({lookType = 136, lookHead = 116, lookBody = 79, lookLegs = 117, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Chrystal")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Who is next?"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"At your service |PLAYERNAME| and welcome to the post office."})

-- Ambient voices
handler:talk({{text = "If you need help with letters or parcels, just ask me. I can explain everything."}, {text = "Don't forget to include a label in your parcel!"}, {text = "Welcome to the post office!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Chrystal", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

