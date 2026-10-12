-- Nelly - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Nelly")
npcType:outfit({lookType = 138, lookHead = 116, lookBody = 3, lookLegs = 2, lookFeet = 15, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Nelly")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and come again."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, please come in, |PLAYERNAME|. If you need magical equipment such as runes or wands, just ask me for a {trade}."})

greet:keyword({"job"}):respond("I'm sorcerer and trade with all kinds of magic items.")

-- Ambient voices
handler:talk({{text = "If you need help with letters or parcels, just ask me. I can explain everything."}, {text = "Also selling runes, potions and magical equipment!"}, {text = "Welcome to the post office!"}}, 120000)

