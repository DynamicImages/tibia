-- Rowenna - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Rowenna.lua

local npcType = Game.createNpcType("Rowenna")
npcType:outfit({lookType = 139, lookHead = 132, lookBody = 38, lookLegs = 76, lookFeet = 38, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rowenna")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Come back soon."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the finest weaponshop in the land, |PLAYERNAME|! Tell me if you're looking for a good {trade}."})

-- Ambient voices
handler:talk({{text = "Selling and buying fine weapons!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Rowenna", 1)
shop:addItem(2376, 15, 15) -- sword
shop:addItem(2377, 950, 190) -- two handed sword
shop:addItem(2378, 235, 75) -- battle axe
shop:addItem(2379, 1, 1) -- dagger
shop:addItem(2381, 0, 310) -- halberd
shop:addItem(2382, 5, 0) -- club
shop:addItem(2384, 3, 3) -- rapier
shop:addItem(2385, 5, 5) -- sabre
shop:addItem(2387, 0, 260) -- double axe
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2391, 0, 470) -- spear
shop:addItem(2394, 430, 100) -- morning star
shop:addItem(2395, 473, 118) -- carlin
shop:addItem(2397, 0, 51) -- spear
shop:addItem(2398, 90, 23) -- mace
shop:addItem(2406, 0, 8) -- short sword
shop:addItem(2410, 25, 0) -- two handed sword
shop:addItem(2417, 350, 50) -- battle hammer

