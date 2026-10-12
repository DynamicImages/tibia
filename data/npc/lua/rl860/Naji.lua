-- Naji - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Naji")
npcType:outfit({lookType = 129, lookHead = 57, lookBody = 113, lookLegs = 76, lookFeet = 113, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(1000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Naji")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Tibian {bank}, Testius! What can I do for you?"})

-- Ambient voices
handler:talk({{text = "It's a wise idea to store your money in your bank account."}}, 120000)

