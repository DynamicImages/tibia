-- Bradford - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Bradford.lua

local npcType = Game.createNpcType("Bradford")
npcType:outfit({lookType = 128, lookHead = 60, lookBody = 93, lookLegs = 82, lookFeet = 58, lookAddons = 2})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Bradford")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings, traveller |PLAYERNAME|."})

-- Ambient voices
handler:talk({{text = "Ahem. sings. Laaaaand of the twin suns, how beautiful you are..."}, {text = "Ahem. sings.Yo ho ho and a bottle of rum!"}, {text = "Ahem. sings. Love... and death... and romance... lalala... and so on."}, {text = "Ahem. sings. Ohhh Tibia, my one true love..."}, {text = "Ahem. sings. A stooory is told, adventures unfold..."}, {text = "Ahem. sings. It's brother against brother, steel against steel..."}, {text = "Ahem. sings. Demons dance in the hall of bones!"}, {text = "Okay, now I need some rum to keep my throat wet."}}, 120000)

