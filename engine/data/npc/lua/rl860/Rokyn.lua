-- Rokyn - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Rokyn")
npcType:outfit({lookType = 160, lookHead = 58, lookBody = 87, lookLegs = 57, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rokyn")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Yeah, bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hiho, hiho, |PLAYERNAME|! Welcome to the {bank}! What can I do for you?"})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Don't run into the mines with too much money in your pockets. Better leave it here."}}, 120000)

