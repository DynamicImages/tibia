-- Hardek - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Hardek.lua

local npcType = Game.createNpcType("Hardek")
npcType:outfit({lookType = 129, lookHead = 96, lookBody = 86, lookLegs = 63, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Hardek")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|. Visit me whenever you want to sell something."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|! Do you need my services? I buy some {weapons} and {armor}."})

greet:keyword({"weapons"}):respond("I don't have anything for sale, but if you want to sell something, ask me for a {trade} and see if I buy it from you.")
greet:keyword({"armor"}):respond("I don't have anything for sale, but if you want to sell something, ask me for a {trade} and see if I buy it from you.")

-- Ambient voices
handler:talk({{text = "Buying all sorts of weapons and armors!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Hardek", 1)
shop:addItem(2379, 0, 1) -- dagger
shop:addItem(2383, 0, 225) -- spike sword
shop:addItem(2392, 0, 1000) -- fire sword
shop:addItem(2397, 0, 51) -- longsword
shop:addItem(2398, 0, 23) -- mace
shop:addItem(2459, 0, 145) -- iron helmet
shop:addItem(2460, 0, 30) -- brass helmet
shop:addItem(2462, 0, 450) -- devil helmet
shop:addItem(2465, 0, 112) -- brass armor
shop:addItem(2466, 0, 1500) -- golden armor
shop:addItem(2473, 0, 66) -- viking helmet
shop:addItem(2475, 0, 696) -- warrior helmet
shop:addItem(2476, 0, 875) -- knight armor
shop:addItem(2477, 0, 375) -- knight legs
shop:addItem(2478, 0, 49) -- brass legs
shop:addItem(2510, 0, 31) -- plate shield
shop:addItem(2511, 0, 15) -- brass shield
shop:addItem(2513, 0, 95) -- battle shield
shop:addItem(2515, 0, 180) -- guardian shield
shop:addItem(2516, 0, 360) -- dragon shield
shop:addItem(2647, 0, 115) -- plate legs
shop:addItem(2648, 0, 20) -- chain legs
shop:addItem(2649, 0, 1) -- leather legs
shop:addItem(2650, 0, 1) -- jacket
shop:addItem(2651, 0, 1) -- coat

