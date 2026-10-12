-- Herbert - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Herbert.lua

local npcType = Game.createNpcType("Herbert")
npcType:outfit({lookType = 132, lookHead = 78, lookBody = 93, lookLegs = 16, lookFeet = 113, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Herbert")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Thank you! Thank you! Sorry, no autographs today!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"At last! The audience arrives!"})

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Herbert", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

