-- Mirabell - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Mirabell.lua

local npcType = Game.createNpcType("Mirabell")
npcType:outfit({lookType = 136, lookHead = 96, lookBody = 12, lookLegs = 87, lookFeet = 77, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Mirabell")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Come back soon, traveller."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Horn of Plenty, |PLAYERNAME|. Sit down, have a {drink} or some {food}!"})

-- Ambient voices
handler:talk({{text = "The Horn of Plenty is always open for tired adventurers."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, take a look at my tasty offers.")
trade:shop(1)

local shop = NpcShop("Mirabell", 1)
shop:addItem(2012, 2, 0) -- mug of beer
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2696, 6, 0) -- cheese

