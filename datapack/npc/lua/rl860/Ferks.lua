-- Ferks - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Ferks")
npcType:outfit({lookType = 128, lookHead = 78, lookBody = 52, lookLegs = 118, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ferks")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"A good day to you, |PLAYERNAME|, and welcome to the Tibian Bank."})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Entrust us with your money and we will keep it safe in the bank."}}, 120000)

