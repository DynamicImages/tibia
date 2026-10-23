-- Ray - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Ray.lua

local npcType = Game.createNpcType("Ray")
npcType:outfit({lookType = 128, lookHead = 10, lookBody = 96, lookLegs = 106, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ray")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"I hope to see you back soon, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the mail system."})

-- Ambient voices
handler:talk({{text = "If you need help with letters or parcels, just ask me. I can explain everything."}, {text = "Stay in touch with your friends. Send a letter, let them know you care and such!"}, {text = "Welcome to the post office!"}, {text = "No, no, no, there IS no parcel bug, I'm telling you!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line and the name of the {city} in the second line.")
trade:shop(1)

local shop = NpcShop("Ray", 1)
shop:addItem(2595, 15, 0) -- parcel
shop:addItem(2597, 8, 0) -- letter
shop:addItem(2599, 1, 0) -- label

