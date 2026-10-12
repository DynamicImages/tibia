-- Allen - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Allen.lua

local npcType = Game.createNpcType("Allen")
npcType:outfit({lookType = 128, lookHead = 76, lookBody = 43, lookLegs = 38, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Allen")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Plank and Treasurechest Market, |PLAYERNAME|! Best {trades} in town!"})

greet:keyword({"job"}):respond("I run this market and sell furniture.")
greet:keyword({"venore"}):respond("This is the best city in the whole world! We don't care about greedy kings or ambitious priests and the like ...")

-- Ambient voices
handler:talk({{text = "Hey, need some furniture for your house? Come to the Plank and Treasurechest Market!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Have a look. Most furniture comes in handy kits. Just use them in your house to assemble the furniture.")
trade:shop(1)

local shop = NpcShop("Allen", 1)
shop:addItem(3901, 15, 0) -- wooden chair kit
shop:addItem(3902, 55, 0) -- sofa chair kit
shop:addItem(3903, 40, 0) -- red cushioned chair kit
shop:addItem(3904, 40, 0) -- green cushioned chair kit
shop:addItem(3928, 25, 0) -- rocking chair kit
shop:addItem(7904, 80, 0) -- green bed kit
shop:addItem(7905, 80, 0) -- red bed kit
shop:addItem(7906, 80, 0) -- yellow bed kit
shop:addItem(7907, 80, 0) -- blue bed kit

