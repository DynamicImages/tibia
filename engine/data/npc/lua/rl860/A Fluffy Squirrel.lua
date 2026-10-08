-- A Fluffy Squirrel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/a fluffy squirrel.lua

local npcType = Game.createNpcType("A Fluffy Squirrel")
npcType:outfit({lookType = 274, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("A Fluffy Squirrel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Chh..."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Chhchh?"})

local trade = greet:keyword({"trade"})
trade:respond("Chchch. Chh! you're not sure, but it seems that squirrel wants to trade your valuable acorns for useless stones that it found and considered uneatable")
trade:shop(1)

local shop = NpcShop("A Fluffy Squirrel", 1)
shop:addItem(11207, 0, 10) -- acorn

