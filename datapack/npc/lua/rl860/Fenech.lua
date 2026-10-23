-- Fenech - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Fenech")
npcType:outfit({lookType = 132, lookHead = 76, lookBody = 40, lookLegs = 49, lookFeet = 117, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(0)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Fenech")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. If you need magical equipment such as runes or wands, just ask me for a {trade}."})

greet:keyword({"job"}):respond("I'm sorcerer and trade with all kinds of magic items.")

-- Ambient voices
handler:talk({{text = "Offering all sorts of magic equipment."}}, 120000)

