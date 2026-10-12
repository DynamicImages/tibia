-- Mugluf - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Mugluf.lua

local npcType = Game.createNpcType("Mugluf")
npcType:outfit({lookType = 146, lookHead = 95, lookBody = 0, lookLegs = 0, lookFeet = 96, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Mugluf")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Mugluf", 1)
shop:addItem(2666, 7, 0) -- meat
shop:addItem(2668, 6, 0) -- meat
shop:addItem(2671, 10, 0) -- ham

