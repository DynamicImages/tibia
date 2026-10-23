-- Maria - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Maria.lua

local npcType = Game.createNpcType("Maria")
npcType:outfit({lookType = 136, lookHead = 77, lookBody = 79, lookLegs = 61, lookFeet = 131, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Maria")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|. Tell your friends about us and visit us again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"The Hard Rock Tavern greets you, |PLAYERNAME|. Sit down, have some {food} and a {drink}!"})

-- Ambient voices
handler:talk({{text = "Hello, hello! Put your feet up and relax in the Hard Rock Tavern."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Sure, browse through my offers.")
trade:shop(1)

local shop = NpcShop("Maria", 1)
shop:addItem(2012, 5, 0) -- mug of beer
shop:addItem(2666, 5, 0) -- meat
shop:addItem(2671, 8, 0) -- ham
shop:addItem(2685, 5, 0) -- tomato
shop:addItem(2687, 5, 0) -- cookie
shop:addItem(2689, 4, 0) -- bread
shop:addItem(2695, 2, 0) -- egg
shop:addItem(2696, 6, 0) -- cheese
shop:addItem(6393, 100, 0) -- valentine's cake

