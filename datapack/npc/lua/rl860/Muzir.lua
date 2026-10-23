-- Muzir - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Muzir")
npcType:outfit({lookType = 146, lookHead = 95, lookBody = 4, lookLegs = 11, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Muzir")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Daraman's blessings."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Tibian Bank, |PLAYERNAME|! Daraman's blessings."})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Leave your money in the bank during your hunt - trust me, it's safer that way."}}, 120000)

