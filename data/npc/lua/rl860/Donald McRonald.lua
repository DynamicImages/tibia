-- Donald McRonald - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Donald McRonald.lua

local npcType = Game.createNpcType("Donald McRonald")
npcType:outfit({lookType = 128, lookHead = 41, lookBody = 94, lookLegs = 79, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Donald McRonald")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Yes, bye!."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hmmm, well, hello |PLAYERNAME|."})

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Donald McRonald", 1)
shop:addItem(2684, 3, 0) -- carrot
shop:addItem(2686, 3, 0) -- corncob
shop:addItem(2694, 1, 0) -- bunch of wheat
shop:addItem(2696, 5, 0) -- cheese
shop:addItem(2807, 0, 2) -- dead spider
shop:addItem(7245, 3, 0) -- cucumber
shop:addItem(8845, 2, 0) -- beetroot

