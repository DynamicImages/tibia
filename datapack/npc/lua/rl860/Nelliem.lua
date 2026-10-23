-- Nelliem - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Nelliem.lua

local npcType = Game.createNpcType("Nelliem")
npcType:outfit({lookType = 160, lookHead = 115, lookBody = 100, lookLegs = 105, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Nelliem")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Go...! Learn the secret of green thumbs and may Crunor bless you..."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, |PLAYERNAME|, traveller from afar... if you need gardening tools, just ask me for a {trade}."})

-- Ambient voices
handler:talk({{text = "The right tools are the secret of a green thumb."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Nelliem", 1)
shop:addItem(2120, 50, 0) -- rope
shop:addItem(2324, 12, 0) -- broom
shop:addItem(2416, 260, 0) -- crowbar
shop:addItem(2420, 35, 0) -- machete
shop:addItem(2548, 25, 0) -- pitchfork
shop:addItem(2549, 20, 0) -- rake
shop:addItem(2550, 25, 0) -- scythe
shop:addItem(2552, 15, 0) -- hoe
shop:addItem(2553, 50, 0) -- pick
shop:addItem(2554, 20, 0) -- shovel
shop:addItem(2557, 80, 0) -- hammer
shop:addItem(2558, 95, 0) -- saw
shop:addItem(2580, 150, 0) -- fishing rod
shop:addItem(3976, 1, 0) -- worm
shop:addItem(7734, 50, 0) -- watering can

