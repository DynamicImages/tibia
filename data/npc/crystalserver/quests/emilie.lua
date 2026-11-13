-- Emilie — s2ward transcript port (Thais/Emilie.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Emilie")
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
handler:setGreetResponse({"Hello helpful citizen |PLAYERNAME|! Finally!"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Goodbye, I really hope we can do this right in time this year."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello helpful citizen |PLAYERNAME|! Finally!"})

local name = greet:keyword("name")
name:respond("I'm Emilie, proud representative of the Combined Magical Winterberry Society.")

local job = greet:keyword({"job", "helpful"})
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "AND we have an important mission for you - yes you. One that will influence practically all of Tibia.", 2000)
    return true, "We agents of the Combined Magical Winterberry Society try to ensure the harvesting and processing of winterberries into all sorts of useful, magical fluids. ..."
end

local news = greet:keyword("news")
news:respond("It's the Annual Autumn Vintage! What other news can there possibly be!")

local autumn = greet:keyword("autumn")
autumn:respond("The Annual Autumn Vintage is our chance to gather the rare and valuable winterberries. Our job is it to oversee the gathering and especially the treading of the berries which then will be used to refine all sorts of magical potions.")

local combined_magical_winterberry_society = greet:keyword("combined magical winterberry society")
function combined_magical_winterberry_society:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "It's our duty to ensure the harvesting and processing of winterberries to secure a steady flow of the appropriate magical resources for potions and other magical fluids in this world.", 2000)
    return true, "The Combined Magical Winterberry Society was founded more than one hundred years ago by mage Tolwyn Winter. ..."
end

local winterberries = greet:keyword({"winterberries", "berries"})
function winterberries:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Without them it is generally a little more difficult to create effective potions.", 2000)
    return true, "Winterberries are special berries only harvestable during a short time of the year. They are used to refine potions of all sorts. They can severely enhance their magical effects. ..."
end

local potions = greet:keyword("potions")
potions:respond("We oversee the treading of winterberries in all of Tibia. The processed berries will be used to refine magical potions such as health or mana potions.")

local king = greet:keyword("king")
king:respond("I sure hope he's gathering berries right now.")

local mission = greet:keyword("mission")
function mission:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "And that is why you are here now. To help us, yourself and everyone around you of course. Are you ready to join us and do you have at least 3 bunches of winterberries with you?", 2000)
    return true, "Ahem... WELCOME! The Combined Magical Winterberry Society is proud to have you on board... mumble... mmh... which thank you very much... in our humble opinion... is our duty to... mumble ..."
end

local mission_yes = mission:keyword("yes")
mission_yes:respond("Hmm... I'm sorry but I don't see any berries there. If you don't show me at least 3 berries, I'm unfortunately in no position to let you in.")

local mission_no = mission:keyword("no")
mission_no:respond("Please return to me as soon as you made up your undecisive mind.")

local status = greet:keyword("status")
status:respond("As of now, no berries have been processed. Try to find some winterberries and join the Winterberry Society in their everlasting struggle to provide even better potions for everyone!")

-- Idle/voice lines from the transcript (idle) block (wired, random + interval-gated):
handler:talk({
    {text = "Annual Autumn Vintaaage!"},
    {text = "It's this time of the year again - help us gathering winterberries!"},
    {text = "You have a fine taste? You feel in touch with nature? Forget about that and help us gathering winterberries in time for everyone to enjoy!"},
})
