-- Captain Seahorse - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Seahorse.lua

local npcType = Game.createNpcType("Captain Seahorse")
npcType:outfit({lookType = 129, lookHead = 19, lookBody = 113, lookLegs = 95, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Seahorse")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Recommend us if you were satisfied with our service."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I {sail} you today?"})

greet:keyword({"name"}):respond("My name is Captain Seahorse from the Royal Tibia Line.")
greet:keyword({"edron"}):respond("This is Edron. Where do you want to go?")
greet:keyword({"yalahar"}):respond("I'm sorry, but we don't serve this route. However, I heard that Wyrdin here in Edron is looking for adventurers to go on a trip to Yalahar for him.")

-- Ambient voices
handler:talk({{text = "Passages to Thais, Carlin, Ab'Dendriel, Venore, Port Hope, Ankrahmun, Liberty Bay and the isle Cormaya."}}, 120000)

