-- Ustan - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Ustan.lua

local npcType = Game.createNpcType("Ustan")
npcType:outfit({lookType = 144, lookHead = 0, lookBody = 24, lookLegs = 13, lookFeet = 76, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ustan")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my house, |PLAYERNAME|!"})

local trade = greet:keyword({"trade"})
trade:respond("I'm currently interested in these materials.")
trade:shop(1)

local shop = NpcShop("Ustan", 1)
shop:addItem(2129, 0, 100) -- minotaur leather
shop:addItem(5896, 0, 100) -- minotaur leather
shop:addItem(5897, 0, 70) -- minotaur leather

