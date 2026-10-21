-- Soya - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: loot.lua

local npcType = Game.createNpcType("Soya")
npcType:outfit({lookType = 139, lookHead = 132, lookBody = 79, lookLegs = 97, lookFeet = 132, lookAddons = 0})
npcType:health(150)
npcType:maxHealth(150)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|. I buy swords, clubs, axes, helmets, boots, legs, shields and armors."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Soya", 1)
shop:addItem(2195, 0, 40000) -- boots of haste
shop:addItem(2376, 0, 25) -- sword
shop:addItem(2377, 0, 400) -- two handed sword
shop:addItem(2378, 0, 100) -- battle axe
shop:addItem(2381, 0, 200) -- halberd
shop:addItem(2383, 0, 800) -- spike sword
shop:addItem(2387, 0, 200) -- double axe
shop:addItem(2388, 0, 20) -- hatchet
shop:addItem(2390, 0, 150000) -- magic longsword
shop:addItem(2391, 0, 6000) -- war hammer
shop:addItem(2392, 0, 3000) -- fire sword
shop:addItem(2393, 0, 10000) -- giant sword
shop:addItem(2396, 0, 4000) -- ice rapier
shop:addItem(2398, 0, 30) -- mace
shop:addItem(2400, 0, 90000) -- magic sword
shop:addItem(2406, 0, 30) -- short sword
shop:addItem(2407, 0, 6000) -- bright sword
shop:addItem(2408, 0, 100000) -- warlord sword
shop:addItem(2409, 0, 1500) -- serpent sword
shop:addItem(2413, 0, 70) -- broad sword
shop:addItem(2414, 0, 10000) -- dragon lance
shop:addItem(2417, 0, 60) -- battle hammer
shop:addItem(2421, 0, 90000) -- thunder hammer
shop:addItem(2423, 0, 200) -- clerical mace
shop:addItem(2427, 0, 7500) -- guardian halberd
shop:addItem(2430, 0, 2000) -- knight axe
shop:addItem(2431, 0, 90000) -- stonecutter axe
shop:addItem(2432, 0, 10000) -- fire axe
shop:addItem(2434, 0, 2000) -- dragon hammer
shop:addItem(2436, 0, 6000) -- skull staff
shop:addItem(2438, 0, 8000) -- epee
shop:addItem(2458, 0, 35) -- chain helmet
shop:addItem(2459, 0, 30) -- iron helmet
shop:addItem(2462, 0, 4000) -- devil helmet
shop:addItem(2463, 0, 400) -- plate armor
shop:addItem(2464, 0, 100) -- chain armor
shop:addItem(2465, 0, 200) -- brass armor
shop:addItem(2466, 0, 30000) -- golden armor
shop:addItem(2470, 0, 80000) -- golden legs
shop:addItem(2472, 0, 100000) -- magic plate armor
shop:addItem(2475, 0, 6000) -- warrior helmet
shop:addItem(2476, 0, 5000) -- knight armor
shop:addItem(2477, 0, 6000) -- knight legs
shop:addItem(2478, 0, 100) -- brass legs
shop:addItem(2487, 0, 12000) -- crown armor
shop:addItem(2488, 0, 15000) -- crown legs
shop:addItem(2491, 0, 5000) -- crown helmet
shop:addItem(2492, 0, 60000) -- dragon scale mail
shop:addItem(2494, 0, 90000) -- demon armor
shop:addItem(2497, 0, 9000) -- crusader helmet
shop:addItem(2498, 0, 40000) -- royal helmet
shop:addItem(2500, 0, 2500) -- lady armor
shop:addItem(2514, 0, 80000) -- mastermind shield
shop:addItem(2515, 0, 200) -- guardian shield
shop:addItem(2518, 0, 1500) -- beholder shield
shop:addItem(2519, 0, 5000) -- crown shield
shop:addItem(2520, 0, 40000) -- demon shield
shop:addItem(2522, 0, 100000) -- great shield
shop:addItem(2523, 0, 150000) -- blessed shield
shop:addItem(2525, 0, 100) -- dwarven shield
shop:addItem(2528, 0, 4000) -- tower shield
shop:addItem(2534, 0, 25000) -- vampire shield
shop:addItem(2536, 0, 8000) -- medusa shield
shop:addItem(2537, 0, 4000) -- amazon shield
shop:addItem(2645, 0, 40000) -- steel boots
shop:addItem(2646, 0, 100000) -- golden boots
shop:addItem(2647, 0, 500) -- plate legs
shop:addItem(2656, 0, 15000) -- blue robe
shop:addItem(2663, 0, 500) -- mystic turban
shop:addItem(7402, 0, 15000) -- dragon slayer
shop:addItem(7407, 0, 8000) -- haunted blade
shop:addItem(7419, 0, 15000) -- dreaded cleaver
shop:addItem(7421, 0, 22000) -- onyx flail
shop:addItem(7428, 0, 10000) -- bonebreaker
shop:addItem(7430, 0, 3000) -- dragonbone staff
shop:addItem(7451, 0, 10000) -- shadow sceptre
shop:addItem(8871, 0, 6000) -- focus cape
shop:addItem(8878, 0, 18000) -- crystalline armor
shop:addItem(8880, 0, 18000) -- swamplair armor

