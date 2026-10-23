-- Esrik - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Esrik")
npcType:outfit({lookType = 71, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(185)
npcType:maxHealth(185)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Esrik")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, to sell zaoan items say {trade} see i pay good."})

greet:keyword({"goods"}):respond("Hello, to sell zaoan items say {trade} see i pay good.")

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Esrik", 1)
shop:addItem(11234, 0, 35000) -- obsidian knife
shop:addItem(11295, 0, 14000) -- rope
shop:addItem(11296, 0, 45000) -- scyzoryk
shop:addItem(11297, 0, 5000) -- orange bag
shop:addItem(11298, 0, 14000) -- machete
shop:addItem(11299, 0, 10000) -- orange backpack
shop:addItem(11300, 0, 16500) -- fishing rod
shop:addItem(11301, 0, 30000) -- shovel
shop:addItem(11302, 0, 10000) -- bag
shop:addItem(11319, 0, 100) -- scyzoryk
shop:addItem(12568, 0, 50000) -- scyzoryk
shop:addItem(12574, 0, 28000) -- backpack
shop:addItem(12621, 0, 40000) -- scyzoryk

