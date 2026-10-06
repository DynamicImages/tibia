-- Tothdral - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Tothdral.lua

local npcType = Game.createNpcType("Tothdral")
npcType:outfit({lookType = 65, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Tothdral")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|!"})

local trade = greet:keyword({"trade"})
trade:respond("I'm currently interested in these materials.")
trade:shop(1)

local shop = NpcShop("Tothdral", 1)
shop:addItem(10551, 0, 45) -- i
shop:addItem(10554, 0, 280) -- i
shop:addItem(10555, 0, 150) -- i
shop:addItem(10561, 0, 190) -- i
shop:addItem(10562, 0, 120) -- i
shop:addItem(10568, 0, 60) -- i
shop:addItem(11214, 0, 48) -- i
shop:addItem(11227, 0, 480) -- i
shop:addItem(11231, 0, 180) -- i

