-- Alesar - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Alesar")
npcType:outfit({lookType = 80, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Alesar")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"What do you want from me, |PLAYERNAME|?"})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Alesar", 1)
shop:addItem(2393, 0, 17000) -- Giant sword
shop:addItem(2396, 5000, 0) -- Ice rapier
shop:addItem(2409, 6000, 900) -- Serpent sword
shop:addItem(2411, 0, 50) -- Poison dagger
shop:addItem(2419, 0, 150) -- Scimitar
shop:addItem(2430, 0, 2000) -- Knight axe
shop:addItem(2434, 0, 2000) -- Dragon hammer
shop:addItem(2436, 0, 6000) -- Skull staff
shop:addItem(2475, 0, 5000) -- Warrior helmet
shop:addItem(2476, 0, 5000) -- Knight armor
shop:addItem(2477, 0, 5000) -- Knight legs
shop:addItem(2479, 0, 500) -- Strange helmet
shop:addItem(2489, 1500, 400) -- Dark armor
shop:addItem(2490, 1000, 250) -- Dark helmet
shop:addItem(2528, 0, 8000) -- Tower shield
shop:addItem(2529, 0, 800) -- Black shield
shop:addItem(2532, 5000, 900) -- Ancient shield
shop:addItem(2534, 0, 15000) -- Vampire shield
shop:addItem(2663, 0, 150) -- Mystic turban
shop:addItem(7407, 0, 8000) -- haunted
shop:addItem(7411, 0, 20000) -- Ornamented Axe
shop:addItem(7413, 0, 4000) -- haunted
shop:addItem(7419, 0, 15000) -- dreaded clever
shop:addItem(7421, 0, 22000) -- onyx
shop:addItem(7428, 0, 10000) -- dreaded clever

