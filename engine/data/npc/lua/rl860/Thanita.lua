-- Thanita - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Thanita.lua

local npcType = Game.createNpcType("Thanita")
npcType:outfit({lookType = 139, lookHead = 78, lookBody = 52, lookLegs = 64, lookFeet = 52, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Thanita")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Take good care of yourself traveler. Would be a shame to lose such a courageous wanderer to those green monsters."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"How could you sneak up on me like this? I thought you were one of THEM! Well, since you are not, what brings you to this wilderness?"})

