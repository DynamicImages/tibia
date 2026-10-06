-- Ferryman Kamil - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Ferryman Kamil Meluna.lua

local npcType = Game.createNpcType("Ferryman Kamil Meluna")
npcType:outfit({lookType = 132, lookHead = 0, lookBody = 71, lookLegs = 76, lookFeet = 115, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ferryman Kamil Meluna")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May the Goddess of Love watch over you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello |PLAYERNAME|. If you're a newly wed I'll transport you and your spouse back to {Fibula} free of charge."})

-- Ambient voices
handler:talk({{text = "Leaving for Fibula Island soon!"}, {text = "Passage for newly weds only."}}, 120000)

