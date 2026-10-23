-- Yaman The Wayfarer - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/wrathofemperoraddon.lua

local npcType = Game.createNpcType("Yaman The Wayfarer")
npcType:outfit({lookType = 367, lookHead = 116, lookBody = 95, lookLegs = 0, lookFeet = 114, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Yaman The Wayfarer")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ola |PLAYERNAME|. Para voce achar minha sala secreta, voce teve de enfrentar e vencer terriveis missoes, entao voce merece uma vestimenta de recompensa para provar para os demais que voce e um bravo 'WAYFARER'."})

