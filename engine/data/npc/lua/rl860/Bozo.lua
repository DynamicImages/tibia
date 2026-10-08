-- Bozo - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Bozo.lua

local npcType = Game.createNpcType("Bozo")
npcType:outfit({lookType = 273, lookHead = 0, lookBody = 77, lookLegs = 80, lookFeet = 79, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Bozo")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"A joke a day keeps the ghouls away!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hi there, how's it hanging, |PLAYERNAME|!"})

-- Ambient voices
handler:talk({{text = "Do you know the one with the dragon? Where - and then ... hahahaha! Oh no, I guess I ruined it."}, {text = "The fools' guild? Are you serious? No, of course not! Hahaha!"}, {text = "Welcome, welcome, step closer!"}}, 120000)

