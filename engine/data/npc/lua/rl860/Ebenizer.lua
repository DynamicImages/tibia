-- Ebenizer - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: Naji.lua

local npcType = Game.createNpcType("Ebenizer")
npcType:outfit({lookType = 128, lookHead = 59, lookBody = 95, lookLegs = 87, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ebenizer")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Have a nice day."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?"})

greet:keyword({"bank"}):respond("We can change money for you. You can also access your bank account.")

-- Ambient voices
handler:talk({{text = "Don't forget to deposit your money here in the Tibian Bank before you head out for adventure."}}, 120000)

