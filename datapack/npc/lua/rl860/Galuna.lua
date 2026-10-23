-- Galuna - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Galuna.lua

local npcType = Game.createNpcType("Galuna")
npcType:outfit({lookType = 137, lookHead = 40, lookBody = 96, lookLegs = 95, lookFeet = 96, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Galuna")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. What do you need? Distance weapons? I sell lots of them."})

local trade = greet:keyword({"trade"})
trade:respond("Here you go.")
trade:shop(1)

local shop = NpcShop("Galuna", 1)
shop:addItem(1294, 3, 0) -- small stone
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2455, 500, 0) -- crossbow
shop:addItem(2456, 400, 0) -- bow
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow

