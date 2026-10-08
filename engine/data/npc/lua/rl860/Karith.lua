-- Karith - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Karith.lua

local npcType = Game.createNpcType("Karith")
npcType:outfit({lookType = 159, lookHead = 79, lookBody = 3, lookLegs = 93, lookFeet = 1, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Karith")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello! Tell me what's on your mind. Time is money."})

greet:keyword({"name"}):respond("I'm Karith. I don't belong to a caste any longer, and only serve the Yalahari.")
greet:keyword({"yalahar"}):respond("The city was a marvel to behold. It is certain that it have been the many foreigners that ruined it.")

-- Ambient voices
handler:talk({{text = "This weather is killing me. If I only had enough money to retire."}}, 120000)

