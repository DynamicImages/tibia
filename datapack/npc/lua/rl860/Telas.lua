-- Telas - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Telas.lua

local npcType = Game.createNpcType("Telas")
npcType:outfit({lookType = 133, lookHead = 97, lookBody = 0, lookLegs = 38, lookFeet = 97, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Telas")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Here, take a look at my offer.")
trade:shop(1)

local shop = NpcShop("Telas", 1)
shop:addItem(5887, 0, 10000) -- acorn
shop:addItem(5888, 0, 500) -- acorn
shop:addItem(5889, 0, 3000) -- acorn
shop:addItem(5892, 0, 15000) -- acorn
shop:addItem(9941, 0, 2000) -- acorn
shop:addItem(9942, 0, 1000) -- acorn
shop:addItem(9978, 0, 500) -- acorn
shop:addItem(9980, 0, 3000) -- acorn
shop:addItem(10548, 0, 200) -- acorn
shop:addItem(10570, 0, 460) -- acorn
shop:addItem(10571, 0, 200) -- acorn
shop:addItem(10572, 0, 180) -- acorn
shop:addItem(10580, 0, 550) -- acorn
shop:addItem(11209, 0, 320) -- acorn
shop:addItem(11221, 0, 500) -- acorn
shop:addItem(11226, 0, 100) -- acorn

