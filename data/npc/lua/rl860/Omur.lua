-- Omur - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Omur.lua

local npcType = Game.createNpcType("Omur")
npcType:outfit({lookType = 146, lookHead = 95, lookBody = 0, lookLegs = 6, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Omur")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Omur", 1)
shop:addItem(2675, 7, 0) -- meat
shop:addItem(2676, 3, 0) -- ham
shop:addItem(2681, 5, 0) -- meat
shop:addItem(2682, 10, 0) -- meat
shop:addItem(2683, 10, 0) -- meat
shop:addItem(2684, 4, 0) -- meat
shop:addItem(2685, 5, 0) -- meat

