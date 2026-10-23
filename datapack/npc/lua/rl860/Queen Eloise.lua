-- Queen Eloise - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/default.lua

local npcType = Game.createNpcType("Queen Eloise")
npcType:outfit({lookType = 331, lookHead = 96, lookBody = 94, lookLegs = 79, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Queen Eloise")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, |PLAYERNAME|"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"I greet thee, my loyal subject."})

greet:keyword({"job"}):respond("I am Queen Eloise. It is my duty to reign over this marvellous city and the lands of the north.")
greet:keyword({"king"}):respond("I am the Queen, the only rightful ruler on the continent!")

