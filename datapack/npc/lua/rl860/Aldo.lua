-- Aldo - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Aldo.lua

local npcType = Game.createNpcType("Aldo")
npcType:outfit({lookType = 128, lookHead = 40, lookBody = 37, lookLegs = 116, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Aldo")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"That's music in my ears."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Just great, another ... 'customer'. Hello, |PLAYERNAME|. If you want to {trade}, let's get it over with."})

-- Ambient voices
handler:talk({{text = "Grmbl."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Yeah, buy something.")
trade:shop(1)

local shop = NpcShop("Aldo", 1)
shop:addItem(2461, 12, 0) -- leather helmet
shop:addItem(2468, 60, 0) -- studded legs
shop:addItem(2482, 63, 0) -- studded helmet
shop:addItem(2642, 2, 0) -- sandals
shop:addItem(2643, 2, 0) -- leather boots
shop:addItem(2649, 10, 0) -- leather legs

