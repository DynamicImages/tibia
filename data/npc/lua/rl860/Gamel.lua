-- Gamel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Gamel.lua

local npcType = Game.createNpcType("Gamel")
npcType:outfit({lookType = 129, lookHead = 79, lookBody = 132, lookLegs = 115, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Gamel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye. Tell others about... my little shop here."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Pssst! Be silent. Do you wish to {buy} something?"})

greet:keyword({"buy"}):respond("I sell maces, staffs, daggers and brass helmets. Ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Pssst!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Gamel", 1)
shop:addItem(2379, 5, 0) -- dagger
shop:addItem(2398, 90, 0) -- mace
shop:addItem(2401, 40, 0) -- staff
shop:addItem(2410, 25, 0) -- throwing knife
shop:addItem(2460, 120, 0) -- brass helmet

