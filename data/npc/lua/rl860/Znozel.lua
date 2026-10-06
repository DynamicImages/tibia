-- Znozel - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Znozel")
npcType:outfit({lookType = 297, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 1, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Znozel")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye, bye. You gold safe at here, |PLAYERNAME|. snickers!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there. Welcome to me gold storage called bank."})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "You gold safe at here! snickers!"}, {text = "Me take all gold! Good care! Give! Give!"}}, 120000)

