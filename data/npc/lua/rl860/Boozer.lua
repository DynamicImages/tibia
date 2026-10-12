-- Boozer - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Boozer.lua

local npcType = Game.createNpcType("Boozer")
npcType:outfit({lookType = 128, lookHead = 76, lookBody = 20, lookLegs = 116, lookFeet = 76, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Boozer")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"You'll be back."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to the Hard Rock Racing Track, |PLAYERNAME|."})

-- Ambient voices
handler:talk({{text = "Come have a drink in the Hard Rock Racing Track."}}, 120000)

