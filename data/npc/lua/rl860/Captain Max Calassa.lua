-- Captain Max - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Max Calassa.lua

local npcType = Game.createNpcType("Captain Max Calassa")
npcType:outfit({lookType = 134, lookHead = 95, lookBody = 10, lookLegs = 56, lookFeet = 77, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Max Calassa")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ahoy, |PLAYERNAME|. On a mission for the explorer society, eh?"})

greet:keyword({"passage"}):respond("Welcome on board, noble |PLAYERNAME|. I can bring you back to {Liberty Bay}. Do you want me to do it?")

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Captain Max", 1)
shop:addItem(5461, 5000, 0) -- helmet of the deep

