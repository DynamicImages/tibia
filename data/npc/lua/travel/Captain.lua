local npcType = Game.createNpcType("Captain")
npcType:outfit({lookType = 151, lookHead = 78, lookBody = 115, lookLegs = 85, lookFeet = 114, lookAddons = 2})
npcType:spawnRadius(4)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:defaultBehavior()

local handler = NpcsHandler("Captain")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Farewell, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome on board, |PLAYERNAME|."})
greet:keyword("captain"):respond("I am the captain of this sailing-ship.")

-- Destinations removed 2026-10-23: Classic City / Timberport / Sandstone /
-- Ice are on a foreign custom map absent from this world (same strip as the
-- live crystalserver twin). See readiness/VOID-DESTINATIONS.md.
-- This tree is the disabled "tfs" NPC dialect (config npcSystem = "crystal").