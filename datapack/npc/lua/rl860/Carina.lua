-- Carina - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Carina.lua

local npcType = Game.createNpcType("Carina")
npcType:outfit({lookType = 138, lookHead = 97, lookBody = 70, lookLegs = 94, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Carina")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|. I'm looking forward to {trade} with you."})

-- Ambient voices
handler:talk({{text = "Fine jewels, rings and amulets!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course.")
trade:shop(1)

local shop = NpcShop("Carina", 1)
shop:addItem(2121, 990, 100) -- weeding ring
shop:addItem(2130, 6600, 0) -- golden amulet
shop:addItem(2133, 3560, 0) -- ruby necklace

