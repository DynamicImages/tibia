-- Lailene - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Lailene.lua

local npcType = Game.createNpcType("Lailene")
npcType:outfit({lookType = 279, lookHead = 114, lookBody = 94, lookLegs = 113, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Lailene")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"See ya, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"What do you want in my magical robe store? I doubt I have anything that's of interest to you."})

local trade = greet:keyword({"trade"})
trade:respond("Here.")
trade:shop(1)

local shop = NpcShop("Lailene", 1)
shop:addItem(8819, 450, 0) -- robe
shop:addItem(8870, 1000, 350) -- spirit cloak
shop:addItem(8871, 0, 6000) -- focus cape
shop:addItem(8892, 750, 200) -- ethno coat
shop:addItem(10016, 0, 8000) -- batwing hat
shop:addItem(11349, 0, 12000) -- spirit cloak
shop:addItem(11350, 0, 12000) -- spirit cloak
shop:addItem(11362, 0, 9000) -- spirit cloak

