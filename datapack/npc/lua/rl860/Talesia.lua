-- Talesia - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Talesia.lua

local npcType = Game.createNpcType("Talesia")
npcType:outfit({lookType = 138, lookHead = 114, lookBody = 78, lookLegs = 77, lookFeet = 116, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Talesia")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Fare thee well, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Salutation, |PLAYERNAME|!"})

greet:keyword({"name"}):respond("I am Talesia De'Mir, owner of Crunor's Finest Warehouse.")
greet:keyword({"warehouse"}):respond("My warehouse is only one of many. We merchants hold this city together and lead it to prosperity.")
greet:keyword({"thais"}):respond("I hope they live well from our taxes...")
greet:keyword({"king tibianus"}):respond("We pay this man enough to live here undisturbed of major interventions.")
greet:keyword({"king"}):respond("We pay this man enough to live here undisturbed of major interventions.")

