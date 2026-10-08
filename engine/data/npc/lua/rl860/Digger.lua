-- Digger - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Digger.lua

local npcType = Game.createNpcType("Digger")
npcType:outfit({lookType = 9, lookHead = 4, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Digger")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Oh, |PLAYERNAME| is that you? You look inconveniently healthy."})

greet:keyword({"job"}):respond("I am selling some potions.")
greet:keyword({"digger"}):respond("So what?")
greet:keyword({"name"}):respond("They call me Digger, that's fine with me.")
greet:keyword({"frans"}):respond("I think the FRANS is bugged.")

-- Ambient voices
handler:talk({{text = "Selling potions for humans and poison for undead creatures."}}, 120000)

