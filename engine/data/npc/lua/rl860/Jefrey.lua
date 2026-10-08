-- Jefrey - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Jefrey")
npcType:outfit({lookType = 132, lookHead = 57, lookBody = 63, lookLegs = 5, lookFeet = 81, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Jefrey")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, what can I do for you? Welcome to the Tibian {Bank}."})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "You'll sleep much better after a hunt once you have sold your loot and brought your money to our bank."}}, 120000)

