-- Eva - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Eva")
npcType:outfit({lookType = 136, lookHead = 96, lookBody = 60, lookLegs = 95, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Eva")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome |PLAYERNAME|! What business do you have in the Tibian bank today?"})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Better deposit your money in the bank where it's safe."}}, 120000)

