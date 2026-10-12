-- Sam - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Sam")
npcType:outfit({lookType = 131, lookHead = 57, lookBody = 112, lookLegs = 48, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Sam")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my shop, adventurer |PLAYERNAME|! I {trade} with weapons and armor."})

greet:keyword({"job"}):respond("I am the blacksmith. If you need weapons or armor - just ask me.")

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Sam", 1)
shop:addItem(2376, 85, 25) -- sword
shop:addItem(2377, 0, 450) -- two handed sword
shop:addItem(2378, 0, 80) -- battle axe
shop:addItem(2379, 5, 2) -- dagger
shop:addItem(2380, 8, 4) -- hand axe
shop:addItem(2381, 0, 400) -- halberd
shop:addItem(2384, 15, 5) -- rapier
shop:addItem(2385, 35, 12) -- sabre
shop:addItem(2386, 20, 7) -- axe
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2394, 0, 90) -- morning star
shop:addItem(2398, 90, 30) -- mace
shop:addItem(2406, 0, 10) -- short sword
shop:addItem(2410, 25, 0) -- throwing knife
shop:addItem(2417, 350, 120) -- battle hammer
shop:addItem(2457, 0, 190) -- steel helmet
shop:addItem(2458, 52, 17) -- chain helmet
shop:addItem(2461, 12, 4) -- leather helmet
shop:addItem(2463, 0, 400) -- plate armor
shop:addItem(2464, 200, 70) -- chain armor
shop:addItem(2465, 450, 150) -- brass armor
shop:addItem(2467, 35, 12) -- leather armor
shop:addItem(2509, 240, 80) -- steel shield
shop:addItem(2512, 15, 5) -- wooden shield
shop:addItem(2513, 0, 95) -- battle shield
shop:addItem(2648, 80, 25) -- chain legs

