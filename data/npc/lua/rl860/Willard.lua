-- Willard - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Willard.lua

local npcType = Game.createNpcType("Willard")
npcType:outfit({lookType = 131, lookHead = 58, lookBody = 104, lookLegs = 19, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Willard")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings and Banor be with you, |PLAYERNAME|! May I interest you in a {trade} for weapons, ammunition or armor?"})

-- Ambient voices
handler:talk({{text = "Selling weapons, ammunition and armor. Special offers only available here, have a look!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares. If you're only interested in {distance} equipment, let me know.")
trade:shop(1)

local shop = NpcShop("Willard", 1)
shop:addItem(2376, 85, 25) -- sword
shop:addItem(2377, 0, 450) -- two handed sword
shop:addItem(2378, 0, 80) -- battle axe
shop:addItem(2379, 5, 2) -- dagger
shop:addItem(2380, 8, 4) -- hand axe
shop:addItem(2381, 0, 400) -- halberd
shop:addItem(2382, 0, 1) -- club
shop:addItem(2383, 0, 240) -- spike sword
shop:addItem(2384, 15, 5) -- rapier
shop:addItem(2385, 35, 15) -- sabre
shop:addItem(2386, 20, 7) -- axe
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2394, 0, 90) -- morning star
shop:addItem(2398, 90, 30) -- mace
shop:addItem(2399, 42, 0) -- throwing star
shop:addItem(2406, 0, 10) -- short sword
shop:addItem(2417, 350, 120) -- battle hammer
shop:addItem(2423, 540, 170) -- clerical mace
shop:addItem(2429, 590, 185) -- barbarian axe
shop:addItem(2455, 500, 120) -- crossbow
shop:addItem(2456, 400, 100) -- bow
shop:addItem(2457, 0, 190) -- steel helmet
shop:addItem(2458, 52, 17) -- chain helmet
shop:addItem(2459, 0, 150) -- iron helmet
shop:addItem(2461, 12, 4) -- leather helmet
shop:addItem(2463, 0, 400) -- plate armor
shop:addItem(2464, 200, 70) -- chain armor
shop:addItem(2465, 450, 150) -- brass armor
shop:addItem(2467, 35, 12) -- leather armor
shop:addItem(2509, 240, 80) -- steel shield
shop:addItem(2512, 15, 5) -- wooden shield
shop:addItem(2513, 0, 95) -- battle shield
shop:addItem(2531, 260, 85) -- viking shield
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow
shop:addItem(2547, 7, 0) -- power bolt
shop:addItem(2648, 80, 25) -- chain legs
shop:addItem(7363, 5, 0) -- piercing bolt
shop:addItem(7364, 5, 0) -- sniper arrow
shop:addItem(7365, 7, 0) -- onyx arrow
shop:addItem(7378, 15, 0) -- royal spear
shop:addItem(7385, 610, 0) -- crimson sword
shop:addItem(7838, 5, 0) -- flash arrow
shop:addItem(7839, 5, 0) -- shiver arrow
shop:addItem(7840, 5, 0) -- flaming arrow
shop:addItem(7850, 5, 0) -- earth arrow

