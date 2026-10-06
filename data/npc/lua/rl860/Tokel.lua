-- Tokel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Tokel.lua

local npcType = Game.createNpcType("Tokel")
npcType:outfit({lookType = 128, lookHead = 78, lookBody = 96, lookLegs = 30, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Tokel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Of course, take a look at my tasty offers.")
trade:shop(1)

local shop = NpcShop("Tokel", 1)
shop:addItem(2666, 5, 0) -- carrot
shop:addItem(2671, 8, 0) -- carrot
shop:addItem(2689, 3, 0) -- carrot
shop:addItem(2696, 5, 0) -- carrot

