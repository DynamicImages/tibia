-- Xed - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Xed.lua

local npcType = Game.createNpcType("Xed")
npcType:outfit({lookType = 129, lookHead = 78, lookBody = 36, lookLegs = 57, lookFeet = 97, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Xed")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Goodbye |PLAYERNAME|, and may the gods be with you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, |PLAYERNAME|. Welcome to the distance fighting booth of the Ironhouse where you can buy bows, crossbows and ammunition."})

-- Ambient voices
handler:talk({{text = "Selling bows, crossbows and ammunition!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Xed", 1)
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2455, 500, 0) -- crossbow
shop:addItem(2456, 400, 0) -- bow
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow

