-- Nah'Bob - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Nah'Bob")
npcType:outfit({lookType = 80, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Nah'Bob")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"What do you want from me, |PLAYERNAME|?"})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Nah'Bob", 1)
shop:addItem(2195, 0, 30000) -- Boots of haste
shop:addItem(2383, 8000, 1000) -- Spike sword
shop:addItem(2391, 10000, 1200) -- War hammer
shop:addItem(2392, 0, 4000) -- Fire sword
shop:addItem(2396, 0, 1000) -- Ice rapier
shop:addItem(2413, 0, 500) -- Broad sword
shop:addItem(2414, 0, 9000) -- Dragon lance
shop:addItem(2425, 0, 500) -- Obsidian lance
shop:addItem(2432, 0, 8000) -- Fire axe
shop:addItem(2486, 8000, 900) -- Noble armor
shop:addItem(2487, 0, 12000) -- Crown armor
shop:addItem(2488, 0, 12000) -- Crown legs
shop:addItem(2491, 0, 2500) -- Crown helmet
shop:addItem(2497, 0, 6000) -- Crusader helmet
shop:addItem(2498, 0, 30000) -- Royal helmet
shop:addItem(2515, 0, 2000) -- Guardian shield
shop:addItem(2516, 0, 4000) -- Dragon shield
shop:addItem(2518, 7000, 1200) -- Beholder shield
shop:addItem(2519, 0, 8000) -- Crown shield
shop:addItem(2539, 0, 16000) -- Phoenix shield
shop:addItem(2656, 0, 10000) -- Blue robe
shop:addItem(7410, 0, 10000) -- Crown legs

