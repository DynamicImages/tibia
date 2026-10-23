-- Captain Bluebear - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Bluebear.lua

local npcType = Game.createNpcType("Captain Bluebear")
npcType:outfit({lookType = 129, lookHead = 19, lookBody = 69, lookLegs = 107, lookFeet = 50, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Bluebear")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye. Recommend us if you were satisfied with our service."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I {sail} you today?"})

greet:keyword({"name"}):respond("My name is Captain Bluebear from the Royal Tibia Line.")

-- Ambient voices
handler:talk({{text = "Passages to Carlin, Ab\\'Dendriel, Edron, Venore, Port Hope, Liberty Bay, Yalahar, Thais, Svargrond."}}, 120000)

