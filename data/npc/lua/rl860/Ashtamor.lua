-- Ashtamor - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Ashtamor.lua

local npcType = Game.createNpcType("Ashtamor")
npcType:outfit({lookType = 130, lookHead = 19, lookBody = 114, lookLegs = 76, lookFeet = 114, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Ashtamor")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"See you again, |PLAYERNAME| ... sooner or later, more or less alive."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome, |PLAYERNAME|, wanderer between the worlds."})

-- Ambient voices
handler:talk({{text = "The passage to the afterlife is filled with obstacles, but I can help you with my wares."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Yes, it's a wise idea not to leave the choice of your future vessel to chance. Have a look.")
trade:shop(1)

local shop = NpcShop("Ashtamor", 1)
shop:addItem(2008, 3, 0) -- vase
shop:addItem(2023, 4, 0) -- amphora

