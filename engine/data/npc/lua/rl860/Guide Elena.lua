-- Guide Elena - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Guide Elena.lua

local npcType = Game.createNpcType("Guide Elena")
npcType:outfit({lookType = 140, lookHead = 38, lookBody = 8, lookLegs = 13, lookFeet = 58, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Guide Elena")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye and enjoy your stay in Venore, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to Venore, |PLAYERNAME|! Would you like some {information} and a {map} guide?"})

greet:keyword({"information"}):respond("Currently, I can tell you all about the {town}, its {temple}, the {bank}, {shops} - well, {warehouses} - {spell} {trainers} and the {depot}.")
greet:keyword({"map"}):respond("Would you like me to mark locations like the warehouses, temple and depot on your map?")
greet:keyword({"job"}):respond("I will help you find your way in the buzzing city of Venore. I can {mark} important locations on your {map} and give you some {information} about the town.")
greet:keyword({"trade"}):respond("I'm not buying or selling anything, but I could tell you about the {shops} - or rather the {warehouses} - in town.")

-- Ambient voices
handler:talk({{text = " Hello, is this your first visit to Venore? I can show you around a little."}, {text = " Talk to me if you need directions."}}, 120000)

