-- Miraia - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Miraia.lua

local npcType = Game.createNpcType("Miraia")
npcType:outfit({lookType = 150, lookHead = 95, lookBody = 0, lookLegs = 7, lookFeet = 115, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Miraia")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|, to my tavern."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Miraia", 1)
shop:addItem(2012, 5, 0) -- mug of water
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2696, 6, 0) -- cheese

