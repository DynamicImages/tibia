-- Suzy - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Suzy")
npcType:outfit({lookType = 136, lookHead = 78, lookBody = 10, lookLegs = 96, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Suzy")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Tibian {bank}, |PLAYERNAME|! What can I do for you?"})

greet:keyword({"job"}):respond("I work in this bank. I can change money for you and help you with your bank account.")
greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Yes indeed, it's a wise idea to store your money in your bank account."}}, 120000)

