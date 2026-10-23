-- Frans - ported from otservme/global860 (TFS 0.4) to RevScript (TFS 1.8)
-- Original script: data/npc/scripts/Asima.lua

local npcType = Game.createNpcType("Frans")
npcType:outfit({lookTypeEx = 2229})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler("Frans")
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Bye."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Beeee Greeeeted |PLAYERNAME|. What is your neeeed?"})

greet:keyword({"job"}):respond("I am selliiiing ruuuunes, wands, roooods and spellbooooooks.")
greet:keyword({"frans"}):respond("Floating ReeeeAnimated Necromantic Seeeervant ... FRANS.")
greet:keyword({"name"}):respond("I am a FRANS.")
greet:keyword({"runes"}):respond("Heeeeeeeeere. Also loooooook at {wands}.")
greet:keyword({"wands"}):respond("Heeeeeeeeere. Also loooooook at {runes}.")
greet:keyword({"offer"}):respond("What do youuuu think I am? A lousy barberrrr? I'm selliiiing ruuuunes, waaaaaands, roooods and spellbooks if youuuuu neeeeed a {trader}.")

-- Ambient voices
handler:talk({{text = "Aaaaah... ruuunes... waaaaaands... rooooods... spellboooooks..."}}, 120000)

