-- Luna - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Luna.lua

local npcType = Game.createNpcType("Luna")
npcType:outfit({lookType = 137, lookHead = 0, lookBody = 118, lookLegs = 100, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Luna")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Goodbye, traveller."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, traveller. Maybe you'd like to take a look at my {offers}..."})

greet:keyword({"offers"}):respond("I'm selling various herbs, mushrooms, and flowers. If you'd like to see my offers, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Selling herbs, mushrooms and flowers, all picked under the light of the full moon!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Luna", 1)
shop:addItem(2744, 11, 0) -- red rose
shop:addItem(2754, 9, 0) -- tulip
shop:addItem(2787, 6, 0) -- white mushroom
shop:addItem(2788, 12, 0) -- red mushroom
shop:addItem(2789, 10, 0) -- brown mushroom
shop:addItem(2799, 28, 0) -- stone herb
shop:addItem(2800, 21, 0) -- star herb
shop:addItem(2801, 24, 0) -- fern
shop:addItem(10602, 0, 20) -- i
shop:addItem(10604, 0, 800) -- i
shop:addItem(10608, 0, 10) -- i
shop:addItem(11211, 0, 50) -- i
shop:addItem(11216, 0, 130) -- i
shop:addItem(11225, 0, 75) -- i

