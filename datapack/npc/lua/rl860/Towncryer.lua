-- Towncryer - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Towncryer.lua

local npcType = Game.createNpcType("Towncryer")
npcType:outfit({lookType = 131, lookHead = 95, lookBody = 86, lookLegs = 10, lookFeet = 114, lookAddons = 1})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Towncryer")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Sorry, I'm busy!"})

-- Ambient voices
handler:talk({{text = "Hear me! Hear me! The mage Wyrdin in the Edron academy is looking for brave adventurers to undertake a task!"}, {text = "Hear me! Hear me! The postmaster's guild has open spots for aspiring postmen! Contact Kevin Postner at the post office in the plains south of Kazordoon!"}, {text = "Hear me! Hear me! The inquisition is looking for daring people to fight evil! Apply at the inquisition headquarters next to the Thaian jail!"}}, 120000)

