-- Odemara - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Odemara.lua

local npcType = Game.createNpcType("Odemara")
npcType:outfit({lookType = 138, lookHead = 22, lookBody = 99, lookLegs = 5, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Odemara")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Be greeted, dear |PLAYERNAME|. Have a look at our gems."})

-- Ambient voices
handler:talk({{text = "This is a good day for buying gems! Come and see how they sparkle!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here, take a look.")
trade:shop(1)

local shop = NpcShop("Odemara", 1)
shop:addItem(2121, 990, 100) -- wedding ring
shop:addItem(2143, 320, 160) -- white pearl
shop:addItem(2144, 560, 280) -- black pearl
shop:addItem(2145, 600, 300) -- small diamond
shop:addItem(2146, 500, 250) -- small sapphire
shop:addItem(2147, 500, 250) -- small ruby
shop:addItem(2149, 500, 250) -- small emerald
shop:addItem(2150, 400, 200) -- small amethyst
shop:addItem(5805, 5000, 0) -- golden goblet
shop:addItem(5806, 3000, 0) -- silver goblet
shop:addItem(5807, 2000, 0) -- bronze goblet
shop:addItem(7632, 0, 3000) -- giant green pearl
shop:addItem(7633, 0, 3000) -- giant brown pearl
shop:addItem(9970, 0, 200) -- small topaz
shop:addItem(9971, 0, 5000) -- gold ingot

