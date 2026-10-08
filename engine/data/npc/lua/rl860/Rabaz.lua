-- Rabaz - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Rabaz")
npcType:outfit({lookType = 130, lookHead = 39, lookBody = 38, lookLegs = 1, lookFeet = 1, lookAddons = 0})
npcType:health(185)
npcType:maxHealth(185)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Rabaz")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Yeah, bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there and welcome to my little {magic} shop."})

-- Ambient voices
handler:talk({{text = "Potions, runes, wands and rods, all here in the great Malunga's house."}}, 120000)

