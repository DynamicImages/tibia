-- Wally - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Wally.lua

local npcType = Game.createNpcType("Wally")
npcType:outfit({lookType = 129, lookHead = 96, lookBody = 113, lookLegs = 95, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Wally")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"t was a pleasure to help you, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, traveller |PLAYERNAME| and welcome to the {post} office of the main quarter. Do you need anything?"})

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Wally", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

