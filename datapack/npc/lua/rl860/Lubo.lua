-- Lubo - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Lubo.lua

local npcType = Game.createNpcType("Lubo")
npcType:outfit({lookType = 128, lookHead = 38, lookBody = 39, lookLegs = 96, lookFeet = 118, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Lubo")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Welcome to my adventurer shop, |PLAYERNAME|! What do you need?"})

greet:keyword({"job"}):respond("I am selling equipment for adventurers. If you need anything, let me know.")
greet:keyword({"dog"}):respond("This is Ruffy my dog, please don't do him any harm.")
greet:keyword({"offer"}):respond("I sell torches, fishing rods, worms, ropes, water hoses, backpacks, apples, and maps.")
greet:keyword({"name"}):respond("I am Lubo, the owner of this shop.")

-- Ambient voices
handler:talk({{text = "Stop by and rest a while, tired adventurer! Have a look at my wares!"}}, 120000)

local trade = greet:keyword({"trade"})
trade:respond("Of course, just browse through my offers.")
trade:shop(1)

local shop = NpcShop("Lubo", 1)
shop:addItem(1988, 25, 0) -- backpack
shop:addItem(2031, 10, 0) -- waterskin of water
shop:addItem(2050, 3, 0) -- torch
shop:addItem(2120, 60, 0) -- rope
shop:addItem(2416, 260, 0) -- crowbar
shop:addItem(2580, 175, 0) -- fishing rod
shop:addItem(2674, 3, 0) -- red apple
shop:addItem(3976, 1, 0) -- worm

