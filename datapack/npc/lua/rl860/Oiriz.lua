-- Oiriz - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: default.lua

local npcType = Game.createNpcType("Oiriz")
npcType:outfit({lookType = 66, lookHead = 60, lookBody = 100, lookLegs = 82, lookFeet = 114, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Oiriz")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Salutations, |PLAYERNAME|! I trade with various rare gems."})

-- Ambient voices
handler:talk({{text = "Gems and precious jewellery for sale!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Oiriz", 1)
shop:addItem(2121, 990, 100) -- wedding ring
shop:addItem(2130, 6600, 0) -- golden amulet
shop:addItem(2133, 3560, 0) -- ruby necklace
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
shop:addItem(9970, 0, 200) -- small topaz
shop:addItem(9971, 0, 5000) -- gold ingot

