-- Addoner - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/addon.lua

local npcType = Game.createNpcType("Addoner")
npcType:outfit({lookType = 134, lookHead = 78, lookBody = 88, lookLegs = 0, lookFeet = 88, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Addoner")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings |PLAYERNAME|. I can sell you many nice addons and items! Just say 'addons' or 'trade'."})

local trade = greet:keyword({"trade"})
trade:respond("Here is what I offer.")
trade:shop(1)

local shop = NpcShop("Addoner", 1)
shop:addItem(2193, 2000, 0) -- Ankh
shop:addItem(4000, 5000, 0) -- Demonic Essence
shop:addItem(5876, 2000, 0) -- Lizard Leather
shop:addItem(5878, 1000, 0) -- Minotaur Leather
shop:addItem(5879, 4000, 0) -- Giant Spider Silk
shop:addItem(5880, 2000, 0) -- Iron Ore
shop:addItem(5881, 2000, 0) -- Lizard Scale
shop:addItem(5882, 2000, 0) -- Red Dragon Scale
shop:addItem(5883, 1000, 0) -- Ape Fur
shop:addItem(5886, 30000, 0) -- Spool of Yarn
shop:addItem(5890, 1000, 0) -- Chicken feather
shop:addItem(5893, 6000, 0) -- Perfect Behemoth Fang
shop:addItem(5894, 1000, 0) -- Bat Wing
shop:addItem(5895, 10000, 0) -- Fish Fin
shop:addItem(5896, 1000, 0) -- Bear Paw
shop:addItem(5897, 1000, 0) -- Wolf Paw
shop:addItem(5899, 1200, 0) -- Turtle Shell
shop:addItem(5902, 1000, 0) -- Honeycomb
shop:addItem(5904, 10000, 0) -- Magic Sulphur
shop:addItem(5905, 5000, 0) -- Vampire Dust
shop:addItem(5909, 1500, 0) -- White Piece of Cloth
shop:addItem(5910, 2000, 0) -- Green Piece of Cloth
shop:addItem(5911, 2000, 0) -- Red Piece of Cloth
shop:addItem(5912, 2000, 0) -- Blue Piece of Cloth
shop:addItem(5913, 1000, 0) -- Brown Piece of Cloth
shop:addItem(5914, 1000, 0) -- Yellow Piece of Cloth
shop:addItem(5922, 1500, 0) -- Holy Orchid
shop:addItem(5925, 2000, 0) -- Hardened Bone
shop:addItem(5930, 5000, 0) -- Behemoth Claw
shop:addItem(5948, 2000, 0) -- Red Dragon Leather
shop:addItem(5958, 50000, 0) -- Winning Lottery Ticket
shop:addItem(6097, 1000, 0) -- Hook
shop:addItem(6098, 1000, 0) -- Eye Patch
shop:addItem(6119, 100000, 0) -- Ticker Event
shop:addItem(6126, 1000, 0) -- Peg Leg

