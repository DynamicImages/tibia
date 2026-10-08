-- Buddel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Buddel Raider Camp.lua

local npcType = Game.createNpcType("Buddel Raider Camp")
npcType:outfit({lookType = 143, lookHead = 19, lookBody = 57, lookLegs = 22, lookFeet = 20, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Buddel Raider Camp")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ho ho, *HICKS*. Captain Buddel is always at your service!"})

-- Ambient voices
handler:talk({{text = "Oh geeze, where are we again? *HICKS*"}, {text = "*HICKS*"}, {text = " LALALALA ... an' a bottle of RUM !!!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Got any compasses for me?")
trade:shop(1)

local shop = NpcShop("Buddel Raider Camp", 1)
shop:addItem(11213, 0, 45) -- i

