-- Zaidal - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Zaidal.lua

local npcType = Game.createNpcType("Zaidal")
npcType:outfit({lookType = 128, lookHead = 76, lookBody = 43, lookLegs = 77, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Zaidal")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello Trunkillo and welcome to my {furniture} store."})

greet:keyword({"furniture"}):respond("If you'd like to see my offers in furniture, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Handmade furniture only available in the jungle. Don't miss it!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Zaidal", 1)
shop:addItem(3905, 25, 0) -- tusk chair kit
shop:addItem(3906, 25, 0) -- ivory chair kit
shop:addItem(3913, 30, 0) -- stone table kit
shop:addItem(3914, 25, 0) -- tusk table kit
shop:addItem(3919, 25, 0) -- bamboo table kit
shop:addItem(6372, 20, 0) -- trunk table kit
shop:addItem(7960, 20, 0) -- trunk chair kit
shop:addItem(8614, 0, 100) -- tusk

