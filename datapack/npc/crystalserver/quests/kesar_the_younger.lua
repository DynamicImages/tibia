-- Kesar the Younger — s2ward transcript port (Liberty_Bay/Bounac/Kesar_the_Younger.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   "hello"/"farewell" aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Kesar the Younger")
-- Outfit: UNSOURCED from the transcript (no lookType in s2ward text
-- or metadata). Deliberately NOT invented here: outfit is OPEN and must
-- be filled from a pack/wiki source before live use. Engine default applies.
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi"})
handler:setGreetResponse({"Hail, what can I do for the hero of Bounac? The siege is finally under control, thanks to you."})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Farewell then, traveller."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hail, what can I do for the hero of Bounac? The siege is finally under control, thanks to you."})

local name = greet:keyword("name")
name:respond("My name is Kesar the Younger. You are welcome.")

local job = greet:keyword("job")
job:respond("I take care of these humble lands and its inhabitants, helping to organise life on this island in every way I can.")

local king = greet:keyword("king")
king:respond("Many a king and queen have ruled the lands of Tibia. I do not consider myself one of them.")

local bounac = greet:keyword("bounac")
function bounac:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "They settled down here to found what is now know as Bounac.", 2000)
    return true, "Our ancestors came to Bounac centuries ago. As part of the Order of the Lion, they journeyed across the lands to bring peace, knightly virtues and prosperity to the known world. ..."
end

local siege = greet:keyword("siege")
function siege:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "You stood tall against the enemy forces and helped our cause wherever you could. ...", 2000)
    queue:addToQueue(player, "I therefore announced you the 'Hero of Bounac'. You are honourable citizen of this town now. ...", 3000)
    queue:addToQueue(player, "Feel free to roam Bounac as you please. This also means certain benefits when trading with our court trader Augustin. ...", 4000)
    queue:addToQueue(player, "Whenever you're here for a visit, the large house to the south of Bounac is now completely at your disposal. ...", 5000)
    queue:addToQueue(player, "And if we can persuade you into a longer stay perhaps, there is a small house further to the south of the island which may pique your interest. ...", 6000)
    queue:addToQueue(player, "Thank you for your service to Bounac, Hero.", 7000)
    return true, "It is done. Drume's forces lie broken on the battlefield. You witnessed the fall of a great enemy of the Order of the Lion. ..."
end

local yselda = greet:keyword("yselda")
yselda:respond("Yselda... my Yselda. What do you know about her, hero of Bounac?")

