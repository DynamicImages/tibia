-- Frederik - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Frederik")
npcType:outfit({lookType = 128, lookHead = 97, lookBody = 85, lookLegs = 77, lookFeet = 93, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Frederik")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. If you need magical equipment such as runes or wands, just ask me for a {trade}."})

greet:keyword({"job"}):respond("I'm sorcerer and trade with all kinds of magic items.")

-- Ambient voices
handler:talk({{text = "Potions, runes, wands and rods, all here in the great Malunga's house."}}, 120000)

