-- Atrad - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Atrad.lua

local npcType = Game.createNpcType("Atrad")
npcType:outfit({lookType = 152, lookHead = 77, lookBody = 113, lookLegs = 132, lookFeet = 94, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Atrad")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. What do you need? Distance weapons? I sell lots of them."})

local trade = greet:keyword({"trade"})
trade:respond("There you go !")
trade:shop(1)

local shop = NpcShop("Atrad", 1)
shop:addItem(7368, 100, 0) -- assassin star

