-- Julian - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Julian.lua

local npcType = Game.createNpcType("Julian")
npcType:outfit({lookType = 128, lookHead = 55, lookBody = 30, lookLegs = 23, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Julian")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, |PLAYERNAME|! May I help you? With some {instruments}, perhaps?"})

greet:keyword({"instruments"}):respond("You can buy a lyre, lute, drum, and simple fanfare. I also sell pianos and harps. If you'd like to see my offers, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "A customer? That's music in my ears!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just take a look at my instruments.")
trade:shop(1)

local shop = NpcShop("Julian", 1)
shop:addItem(2071, 120, 0) -- lyre
shop:addItem(2072, 195, 0) -- lute
shop:addItem(2073, 140, 0) -- drum
shop:addItem(2075, 150, 0) -- simple fanfare
shop:addItem(3917, 50, 0) -- harp kit
shop:addItem(3926, 200, 0) -- piano kit

