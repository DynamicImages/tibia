-- Tamoril - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Tamoril.lua

local npcType = Game.createNpcType("Tamoril")
npcType:outfit({lookType = 39, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 1, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Tamoril")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Goodbye and please bring more gold next time. I mean, it would be nice to see you again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I welcome thee, |PLAYERNAME|! I suppose you are looking for a trade in fine jewelery!"})

-- Ambient voices
handler:talk({{text = "Grrrrr"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course.")
trade:shop(1)

local shop = NpcShop("Tamoril", 1)
shop:addItem(2033, 0, 250) -- axe
shop:addItem(2153, 0, 10000) -- xe
shop:addItem(2154, 0, 1000) -- xe
shop:addItem(2155, 0, 5000) -- xe
shop:addItem(2156, 0, 1000) -- xe
shop:addItem(2158, 0, 5000) -- xe

