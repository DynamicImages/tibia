-- Rudolph - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Rudolph.lua

local npcType = Game.createNpcType("Rudolph")
npcType:outfit({lookType = 128, lookHead = 41, lookBody = 29, lookLegs = 78, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rudolph")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Oh, good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, a customer. Hello |PLAYERNAME|. If you'd like to see my wonderful self-tailored clothes, ask me for a {trade}."})

-- Ambient voices
handler:talk({{text = "The Horn of Plenty is always open for tired adventurers."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Rudolph", 1)
shop:addItem(2642, 2, 0) -- sandals
shop:addItem(2643, 2, 0) -- leather boots
shop:addItem(2649, 10, 0) -- leather legs
shop:addItem(2650, 12, 0) -- jacket
shop:addItem(2652, 25, 0) -- green tunic
shop:addItem(2654, 9, 0) -- cape
shop:addItem(2660, 550, 0) -- rangers cloak
shop:addItem(2661, 15, 0) -- scarf
shop:addItem(8872, 1300, 500) -- belted cape

