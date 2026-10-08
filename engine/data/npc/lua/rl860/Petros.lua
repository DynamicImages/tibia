-- Petros - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Petros.lua

local npcType = Game.createNpcType("Petros")
npcType:outfit({lookType = 128, lookHead = 79, lookBody = 10, lookLegs = 127, lookFeet = 127, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Petros")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Recommend us if you were satisfied with our service."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I sail you today?"})

greet:keyword({"name"}):respond("My name is Petros from the Royal Tibia Line.")
greet:keyword({"darashia"}):respond("This is Darashia. Where do you want to go?")

-- Ambient voices
handler:talk({{text = "Passages to Venore, Port Hope, Liberty Bay and Ankrahmun."}}, 120000)

