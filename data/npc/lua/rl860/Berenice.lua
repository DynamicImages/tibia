-- Berenice - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Berenice.lua

local npcType = Game.createNpcType("Berenice")
npcType:outfit({lookType = 140, lookHead = 41, lookBody = 88, lookLegs = 11, lookFeet = 106, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Berenice")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, what can I do for you? If you're interested in the {explorer society}, just ask me."})

-- Ambient voices
handler:talk({{text = "Need orichalcum pearls or an atlas? Get those here."}, {text = "Hiring courageous explorers for a mission!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course.")
trade:shop(1)

local shop = NpcShop("Berenice", 1)
shop:addItem(5022, 80, 0) -- orichalcum pearl
shop:addItem(6087, 0, 100) -- music sheet
shop:addItem(6088, 0, 250) -- music sheet
shop:addItem(6089, 0, 400) -- music sheet
shop:addItem(6090, 0, 800) -- music sheet

