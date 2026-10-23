-- Angus - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Angus.lua

local npcType = Game.createNpcType("Angus")
npcType:outfit({lookType = 133, lookHead = 57, lookBody = 113, lookLegs = 95, lookFeet = 113, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Angus")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Come back soon, noble |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, noble |PLAYERNAME| and welcome to the Explorer Society."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Angus", 1)
shop:addItem(2321, 0, 250) -- parcel
shop:addItem(4842, 0, 500) -- parcel
shop:addItem(4850, 0, 500) -- label
shop:addItem(4863, 750, 0) -- label
shop:addItem(4869, 500, 0) -- parcel
shop:addItem(5022, 80, 0) -- letter
shop:addItem(7704, 150, 0) -- letter
shop:addItem(10522, 800, 0) -- letter

