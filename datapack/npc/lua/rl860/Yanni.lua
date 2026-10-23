-- Yanni - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Yanni.lua

local npcType = Game.createNpcType("Yanni")
npcType:outfit({lookType = 131, lookHead = 22, lookBody = 22, lookLegs = 22, lookFeet = 57, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Yanni")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Thanks for doing business with us, traveller |PLAYERNAME|!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Salutations, |PLAYERNAME|. Welcome to the Ironhouse, {warehouse} of Abran Ironeye."})

-- Ambient voices
handler:talk({{text = "Armors, helmets, shields and legs. All sizes!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Yanni", 1)
shop:addItem(2457, 0, 190) -- steel helmet
shop:addItem(2458, 58, 17) -- chain helmet
shop:addItem(2461, 0, 2) -- leather helmet
shop:addItem(2463, 0, 400) -- plate armor
shop:addItem(2464, 200, 70) -- chain armor
shop:addItem(2465, 450, 150) -- brass armor
shop:addItem(2467, 0, 12) -- leather armor
shop:addItem(2509, 240, 80) -- steel shield
shop:addItem(2512, 15, 5) -- wooden shield
shop:addItem(2513, 0, 95) -- battle shield
shop:addItem(2648, 80, 25) -- chain legs

