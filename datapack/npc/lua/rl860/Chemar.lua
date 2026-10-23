-- Chemar - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Chemar.lua

local npcType = Game.createNpcType("Chemar")
npcType:outfit({lookType = 130, lookHead = 95, lookBody = 3, lookLegs = 14, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Chemar")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Daraman's blessings!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ah, the wind brings in another visitor. Feel welcome |PLAYERNAME|. Where do you want me to {fly} you? Or do you need my {mail} service?"})

greet:keyword({"fly"}):respond("I can fly you to the Femor Hills, to Edron, to Farmine, to Darashia, to Megalopole and to Svargrond if you like. Where do you want to go?")

-- Ambient voices
handler:talk({{text = "Ask me if you need letters or parcels. I'll deliver them via airmail, of course!"}, {text = "Feel the wind in your hair during one of my carpet rides!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Chemar", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

