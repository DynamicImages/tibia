-- Norbert - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Norbert.lua

local npcType = Game.createNpcType("Norbert")
npcType:outfit({lookType = 128, lookHead = 6, lookBody = 79, lookLegs = 93, lookFeet = 14, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Norbert")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye, bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Wow! The great |PLAYERNAME| visiting our shop! LOOK PEOPLE, LOOK HERE!"})

-- Ambient voices
handler:talk({{text = "Wonderful and stylish clothes! Come and buy!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wonderful clothes.")
trade:shop(1)

local shop = NpcShop("Norbert", 1)
shop:addItem(2467, 25, 0) -- leather armor
shop:addItem(2484, 90, 0) -- studded armor
shop:addItem(2485, 16, 0) -- doublet
shop:addItem(2650, 12, 0) -- jacket
shop:addItem(2651, 8, 0) -- coat
shop:addItem(10503, 5000, 0) -- weeding outfit box

