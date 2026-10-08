-- Miles, the guard - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: miles.lua

local npcType = Game.createNpcType("Miles, the guard")
npcType:outfit({lookType = 131, lookHead = 19, lookBody = 19, lookLegs = 19, lookFeet = 19, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Miles, the guard")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"LONG LIVE THE KING!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"LONG LIVE THE KING!"})

greet:keyword({"job"}):respond("It's my duty to protect the city.")

