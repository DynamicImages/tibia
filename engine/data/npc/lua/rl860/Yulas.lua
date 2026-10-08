-- Yulas - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Yulas.lua

local npcType = Game.createNpcType("Yulas")
npcType:outfit({lookType = 128, lookHead = 58, lookBody = 43, lookLegs = 38, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Yulas")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Plank and Treasurechest Market, |PLAYERNAME|! Looking for {furniture}, I hope."})

-- Ambient voices
handler:talk({{text = "Every home needs at least one table. Come get yours here."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Have a look. Most furniture comes in handy kits. Just use them in your house to assemble the furniture.")
trade:shop(1)

local shop = NpcShop("Yulas", 1)
shop:addItem(3909, 35, 0) -- big table kit
shop:addItem(3910, 25, 0) -- square table kit
shop:addItem(3911, 25, 0) -- round table kit
shop:addItem(3912, 20, 0) -- small table kit
shop:addItem(7936, 50, 0) -- trophy stand

