-- Tandros - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Tandros")
npcType:outfit({lookType = 132, lookHead = 78, lookBody = 79, lookLegs = 113, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Tandros")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. If you need magical equipment such as runes or wands, just ask me for a {trade}."})

greet:keyword({"job"}):respond("I'm sorcerer and trade with all kinds of magic items.")

-- Ambient voices
handler:talk({{text = "Potions, wands and runes for aspiring magicians."}}, 120000)

