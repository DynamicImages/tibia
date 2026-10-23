-- Pemaret - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Pemaret.lua

local npcType = Game.createNpcType("Pemaret")
npcType:outfit({lookType = 128, lookHead = 79, lookBody = 10, lookLegs = 127, lookFeet = 127, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Pemaret")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|. You are welcome."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings. Looking for a {passage} or some {fish}, |PLAYERNAME|?"})

greet:keyword({"passage"}):respond("My boat is ready to bring you to Edron.")
greet:keyword({"fish"}):respond("My fish is of the finest quality you could find. Ask me for a trade to check for yourself.")

-- Ambient voices
handler:talk({{text = "Passages to Kazordoon! Gotta try the beer there."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Pemaret", 1)
shop:addItem(2667, 5, 0) -- fish

