-- Charles - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Charles.lua

local npcType = Game.createNpcType("Charles")
npcType:outfit({lookType = 134, lookHead = 57, lookBody = 29, lookLegs = 95, lookFeet = 98, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Charles")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ahoy. Where can I sail you today?"})

greet:keyword({"name"}):respond("It's Charles.")
greet:keyword({"svargrond"}):respond("I'm sorry, but we don't serve the routes to the Ice Islands.")

-- Ambient voices
handler:talk({{text = "Passages to Thais, Darashia, Edron, Venore, Ankrahmun, Liberty Bay and Yalahar."}}, 120000)

