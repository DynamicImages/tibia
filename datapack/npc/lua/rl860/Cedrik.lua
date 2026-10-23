-- Cedrik - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Cedrik.lua

local npcType = Game.createNpcType("Cedrik")
npcType:outfit({lookType = 134, lookHead = 58, lookBody = 57, lookLegs = 116, lookFeet = 40, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Cedrik")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|. Have a look at my {wares}."})

greet:keyword({"wares"}):respond("My offers are weapons, ammunition, armors, helmets, legs, and shields. If you'd like to see my offers, ask me for a {trade}.")

-- Ambient voices
handler:talk({{text = "Support your local weapon dealer!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares. If you're only interested in {distance} equipment, let me know.")
trade:shop(1)

local shop = NpcShop("Cedrik", 1)
shop:addItem(2376, 85, 25) -- sword
shop:addItem(2377, 0, 450) -- two handed sword
shop:addItem(2378, 0, 80) -- battle axe
shop:addItem(2379, 5, 2) -- dagger
shop:addItem(2380, 8, 4) -- hand axe
shop:addItem(2381, 0, 400) -- halberd
shop:addItem(2384, 15, 5) -- rapier
shop:addItem(2385, 35, 15) -- sabre
shop:addItem(2386, 20, 7) -- axe
shop:addItem(2389, 10, 3) -- spear
shop:addItem(2394, 0, 90) -- morning star
shop:addItem(2398, 90, 30) -- mace
shop:addItem(2399, 42, 0) -- throwing star
shop:addItem(2406, 0, 10) -- short sword
shop:addItem(2410, 25, 0) -- throwing knife
shop:addItem(2417, 350, 120) -- battle hammer
shop:addItem(2455, 500, 120) -- crossbow
shop:addItem(2456, 400, 100) -- bow
shop:addItem(2457, 0, 190) -- steel helmet
shop:addItem(2458, 52, 17) -- chain helmet
shop:addItem(2461, 12, 4) -- leather helmet
shop:addItem(2463, 0, 400) -- plate armor
shop:addItem(2464, 200, 70) -- chain armor
shop:addItem(2465, 450, 150) -- brass armor
shop:addItem(2467, 35, 12) -- leather armor
shop:addItem(2472, 0, 1600) -- magic plate armor
shop:addItem(2509, 240, 80) -- steel shield
shop:addItem(2512, 15, 5) -- wooden shield
shop:addItem(2513, 0, 95) -- battle shield
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow
shop:addItem(2547, 7, 0) -- power bolt
shop:addItem(2648, 80, 25) -- chain legs
shop:addItem(7363, 5, 0) -- piercing bolt
shop:addItem(7364, 5, 0) -- sniper arrow
shop:addItem(7365, 7, 0) -- onyx arrow
shop:addItem(7378, 15, 0) -- royal spear
shop:addItem(7838, 5, 0) -- flash arrow
shop:addItem(7839, 5, 0) -- shiver arrow
shop:addItem(7840, 5, 0) -- flaming arrow
shop:addItem(7850, 5, 0) -- earth arrow

