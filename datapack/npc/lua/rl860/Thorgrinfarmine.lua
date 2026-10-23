-- Thorgrin - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Thorgrinfarmine.lua

local npcType = Game.createNpcType("Thorgrinfarmine")
npcType:outfit({lookType = 66, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0})
npcType:health(185)
npcType:maxHealth(185)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Thorgrinfarmine")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|! May earth protect you on the rocky grounds. If you need a {passage} back, I can help you."})

greet:keyword({"passage"}):respond("Do you want me take you to {Cormaya} or {Kazordoon}?")

-- Ambient voices
handler:talk({{text = "Ask me for a passage..."}}, 120000)

