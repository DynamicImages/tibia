-- Frodo - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Frodo.lua

local npcType = Game.createNpcType("Frodo")
npcType:outfit({lookType = 128, lookHead = 58, lookBody = 68, lookLegs = 109, lookFeet = 131, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Frodo")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|. I sell all kind of food, say {trade} to see what I got to offer!"})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Frodo", 1)
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2672, 20, 0) -- dragon ham
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2696, 4, 0) -- cheese
shop:addItem(2789, 10, 0) -- brown mushroom

