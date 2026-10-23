-- Dario - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Dario.lua

local npcType = Game.createNpcType("Dario")
npcType:outfit({lookType = 159, lookHead = 3, lookBody = 58, lookLegs = 41, lookFeet = 115, lookAddons = 0})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Dario")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Asha Thrazi, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Ashari |PLAYERNAME|. If you're a distance fighter, you might want to have a look at my wares and spells."})

-- Ambient voices
handler:talk({{text = "Increase your knowledge of spells here, young paladin."}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my wares.")
trade:shop(1)

local shop = NpcShop("Dario", 1)
shop:addItem(2389, 10, 0) -- spear
shop:addItem(2399, 42, 0) -- throwing star
shop:addItem(2455, 500, 120) -- crossbow
shop:addItem(2456, 400, 100) -- bow
shop:addItem(2543, 4, 0) -- bolt
shop:addItem(2544, 3, 0) -- arrow
shop:addItem(2547, 7, 0) -- power bolt
shop:addItem(7363, 5, 0) -- piercing bolt
shop:addItem(7364, 5, 0) -- sniper arrow
shop:addItem(7365, 7, 0) -- onyx arrow
shop:addItem(7378, 15, 0) -- royal spear
shop:addItem(7838, 5, 0) -- flash arrow
shop:addItem(7839, 5, 0) -- shiver arrow
shop:addItem(7840, 5, 0) -- flaming arrow
shop:addItem(7850, 5, 0) -- earth arrow

