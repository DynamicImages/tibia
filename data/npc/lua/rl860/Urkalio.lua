-- Urkalio - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Urkalio.lua

local npcType = Game.createNpcType("Urkalio")
npcType:outfit({lookType = 128, lookHead = 39, lookBody = 40, lookLegs = 118, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Urkalio")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Have a good fight, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the pits of the Hard Rock Tavern, Trunkillo. Want a {drink} or some {food}?"})

-- Ambient voices
handler:talk({{text = "Hello, hello! Put your feet up and relax in the Hard Rock Tavern."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Have any food or drinks you like.")
trade:shop(1)

local shop = NpcShop("Urkalio", 1)
shop:addItem(2012, 5, 0) -- mug of beer
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2687, 5, 0) -- cookie
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2696, 6, 0) -- cheese

