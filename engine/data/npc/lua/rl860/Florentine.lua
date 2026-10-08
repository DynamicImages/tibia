-- Florentine - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Florentine.lua

local npcType = Game.createNpcType("Florentine")
npcType:outfit({lookType = 140, lookHead = 3, lookBody = 91, lookLegs = 38, lookFeet = 2, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Florentine")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|. What can I do for you?"})

-- Ambient voices
handler:talk({{text = "Embellish your home with flowers!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Florentine", 1)
shop:addItem(2100, 5, 0) -- god flowers
shop:addItem(2102, 6, 0) -- flower bowl
shop:addItem(2103, 5, 0) -- honey flower
shop:addItem(2104, 5, 0) -- potted flower
shop:addItem(3929, 8, 0) -- indoor plant kit

