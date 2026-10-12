-- Turvy - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Turvy.lua

local npcType = Game.createNpcType("Turvy")
npcType:outfit({lookType = 139, lookHead = 78, lookBody = 52, lookLegs = 64, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Turvy")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|. Do come again!."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, dear |PLAYERNAME|. Can I be of any assistance? Just tell me if you'd like to {trade} weapons or armor."})

-- Ambient voices
handler:talk({{text = "Courageous adventurers, come buy your weapons and armors here!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Turvy", 1)
shop:addItem(2376, 85, 25) -- sword
shop:addItem(2377, 0, 450) -- two handed sword
shop:addItem(2378, 0, 80) -- battle axe
shop:addItem(2379, 5, 2) -- dagger
shop:addItem(2380, 8, 4) -- hand axe
shop:addItem(2381, 0, 400) -- halberd
shop:addItem(2384, 15, 5) -- rapier
shop:addItem(2385, 35, 12) -- sabre
shop:addItem(2386, 20, 20) -- axe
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

