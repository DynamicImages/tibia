-- Lurik - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Lurik.lua

local npcType = Game.createNpcType("Lurik")
npcType:outfit({lookType = 133, lookHead = 19, lookBody = 96, lookLegs = 78, lookFeet = 39, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Lurik")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, what can I do for you? If you're interested in the {explorer society}, just ask me."})

local trade = greet:keyword({"trade"})
trade:respond("Of course.")
trade:shop(1)

local shop = NpcShop("Lurik", 1)
shop:addItem(5022, 80, 0) -- orichalcum pearl

