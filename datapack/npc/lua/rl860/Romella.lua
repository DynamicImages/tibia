-- Romella - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Romella.lua

local npcType = Game.createNpcType("Romella")
npcType:outfit({lookType = 139, lookHead = 79, lookBody = 39, lookLegs = 77, lookFeet = 115, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Romella")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Goodbye and please bring more gold next time. I mean, it would be nice to see you again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I welcome thee, |PLAYERNAME|! I suppose you are looking for a trade in fine weapons!"})

-- Ambient voices
handler:talk({{text = "Check out my good and sturdy weapons!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Romella", 1)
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
shop:addItem(2420, 35, 0) -- machete

