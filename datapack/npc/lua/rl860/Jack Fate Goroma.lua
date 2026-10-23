-- Jack Fate - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Jack Fate Goroma.lua

local npcType = Game.createNpcType("Jack Fate Goroma")
npcType:outfit({lookType = 129, lookHead = 19, lookBody = 69, lookLegs = 107, lookFeet = 50, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Jack Fate Goroma")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"See you later."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello, Sir |PLAYERNAME|."})

greet:keyword({"name"}):respond("My name is Jack Fate from the Royal Tibia Line.")

-- Ambient voices
handler:talk({{text = "Oh, these unpredictable storms."}}, 120000)

