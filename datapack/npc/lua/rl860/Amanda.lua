-- Amanda - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Amanda.lua

local npcType = Game.createNpcType("Amanda")
npcType:outfit({lookType = 138, lookHead = 96, lookBody = 95, lookLegs = 0, lookFeet = 95, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Amanda")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"May the gods be with you, |PLAYERNAME|!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, adventurer |PLAYERNAME|. If you are new in Tibia, ask me for help. If you need {healing} or {blessings} I can help you with that."})

