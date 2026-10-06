-- Rose - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: default.lua

local npcType = Game.createNpcType("Rose")
npcType:outfit({lookType = 136, lookHead = 79, lookBody = 77, lookLegs = 112, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rose")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to Crunor's finest warehouse, |PLAYERNAME|."})

greet:keyword({"job"}):respond("Here you may buy some of the most beautiful flowers.")

-- Ambient voices
handler:talk({{text = "Have a look at my beautiful flowers!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Rose", 1)
shop:addItem(2100, 5, 0) -- god flowers
shop:addItem(2102, 6, 0) -- flower bowl
shop:addItem(2103, 5, 0) -- honey flower
shop:addItem(2104, 5, 0) -- potted flower
shop:addItem(2107, 300, 0) -- exotic flowers
shop:addItem(3937, 8, 0) -- indoor plant kit

