-- Sandra - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Sandra.lua

local npcType = Game.createNpcType("Sandra")
npcType:outfit({lookType = 140, lookHead = 115, lookBody = 95, lookLegs = 127, lookFeet = 76, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Sandra")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|, please come back soon."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|, welcome to the fluid and potion shop of Edron."})

-- Ambient voices
handler:talk({{text = "Great spirit potions as well as health and mana potions in different sizes!"}, {text = "If you need alchemical fluids like slime and blood, get them here."}}, 120000)

