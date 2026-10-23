-- Captain Breezelda - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Captain Breezelda.lua

local npcType = Game.createNpcType("Captain Breezelda")
npcType:outfit({lookType = 142, lookHead = 97, lookBody = 23, lookLegs = 28, lookFeet = 76, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain Breezelda")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|. Where may I {sail} you today?"})

greet:keyword({"name"}):respond("My name is Breezelda.")
greet:keyword({"svargrond"}):respond("Other captains rarely visit this city.")
greet:keyword({"darashia"}):respond("I'm sorry. We only sail to Thais, Carlin and Venore.")

-- Ambient voices
handler:talk({{text = "Passages to Carlin, Venore and Thais."}}, 120000)

