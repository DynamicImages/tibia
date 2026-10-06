-- Captain Sinbeard - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Sinbeard.lua

local npcType = Game.createNpcType("Captain Sinbeard")
npcType:outfit({lookType = 134, lookHead = 95, lookBody = 10, lookLegs = 56, lookFeet = 77, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Sinbeard")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Recommend us if you were satisfied with our service."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I {sail} you today?"})

greet:keyword({"name"}):respond("I'm known all over the world as Captain Sinbeard.")
greet:keyword({"ankrahmun"}):respond("That's where we are.")

-- Ambient voices
handler:talk({{text = "Passages to Darashia, Venore, Liberty Bay, Port Hope, Yalahar and Edron."}}, 120000)

