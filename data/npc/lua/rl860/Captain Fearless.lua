-- Captain Fearless - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Fearless.lua

local npcType = Game.createNpcType("Captain Fearless")
npcType:outfit({lookType = 129, lookHead = 19, lookBody = 113, lookLegs = 95, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Fearless")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Recommend us if you were satisfied with our service."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I {sail} you today?"})

greet:keyword({"name"}):respond("My name is Captain Fearless from the Royal Tibia Line.")
greet:keyword({"venore"}):respond("This is Venore. Where do you want to go?")

-- Ambient voices
handler:talk({{text = "Passages to Thais, Carlin, Ab'Dendriel, Port Hope, Edron, Darashia, Liberty Bay, Svargrond, Yalahar and Ankrahmun."}}, 120000)

