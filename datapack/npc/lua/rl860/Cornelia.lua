-- Cornelia - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Cornelia.lua

local npcType = Game.createNpcType("Cornelia")
npcType:outfit({lookType = 139, lookHead = 95, lookBody = 57, lookLegs = 102, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Cornelia")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Come back soon."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the finest {armor} shop in the land, |PLAYERNAME|!"})

greet:keyword({"armor"}):respond("I'm selling leather armor, chain armor, and brass armor. Ask me for a {trade} if you like to take a look.")

-- Ambient voices
handler:talk({{text = "Quality armors for sale!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Sure. Take your time.")
trade:shop(1)

local shop = NpcShop("Cornelia", 1)
shop:addItem(2457, 0, 293) -- letter
shop:addItem(2458, 52, 12) -- letter
shop:addItem(2460, 120, 30) -- letter
shop:addItem(2461, 12, 3) -- letter
shop:addItem(2463, 0, 240) -- letter
shop:addItem(2464, 200, 40) -- parcel
shop:addItem(2465, 450, 112) -- letter
shop:addItem(2467, 35, 5) -- label
shop:addItem(2473, 265, 66) -- letter
shop:addItem(2478, 195, 49) -- letter
shop:addItem(2510, 125, 45) -- letter
shop:addItem(2511, 65, 16) -- letter
shop:addItem(2512, 15, 3) -- letter
shop:addItem(2513, 0, 60) -- letter
shop:addItem(2648, 80, 20) -- letter

