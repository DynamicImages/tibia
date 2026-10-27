-- Gnomenezer — s2ward transcript port (Kazordoon/Gnomegate/Gnomenezer.txt), MODERN NpcsHandler style.
-- Gap: NO serving file (no XML, no scripts lua, no crystalserver lua) and NO
-- leak file (research-inputs/tibia-leak-npc/npc has no matching .npc). The
-- transcript is the ONLY source, so this file is the serving file.
-- Deliberate omissions, see npc-leak-program/specs/s2ward/<name>.md:
--   Greet/farewell aliases are transcript-silent unless listed below (OPEN,
--   not wired). No shop/travel/storage/items from transcripts (transcript-
--   silent = OPEN, never invented). Multi-line responses: callback returns
--   line 1, queues lines 2..N on NpcTalkQueue at 2000/3000/... ms (respond
--   with a table would pick ONE line at random and shred the response).
--   Outfit/health/walk values: transcript-silent (see below); outfit OPEN.

local npcType = Game.createNpcType("Gnomenezer")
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
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"Good bye and take care!"})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Hello Bigfoot. Be careful, it's dangerous downstairs. However, I can explain everything you need so don't fret."})

local name = greet:keyword("name")
name:respond("My name is Gnomenezer. I am the gnomish overseer of the golem facility. That is I WAS the overseer until that earthquake drove all the golems nuts. Now all I can do is to explain what is happening here to helpers such as you.")

local job = greet:keyword("job")
job:respond("I am the gnomish overseer of the golem facility. That is I WAS the overseer until that earthquake drove all the golems nuts. Now all I can do is to explain what is happening here to helpers such as you.")

local explain = greet:keyword("explain")
explain:respond("I would recommend you to go to Gnomeral first, to learn more about what you can do here.")

local bigfoot = greet:keyword("bigfoot")
bigfoot:respond("The bigfoot are our attempt to integrate foreigners into our war efforts.")

local dwarf = greet:keyword("dwarf")
dwarf:respond("I know that not all dwarfs serve those below but they still give me shivers.")

local those_below = greet:keyword("those below")
those_below:respond("All we know about them is what we learned from some war captives. Even they were not able or willing to provide us with more than some dubious threats.")

local gnome = greet:keyword("gnome")
gnome:respond("We gnomes are masters of growing and working crystals and we also mastered the raising of a variety of mushrooms for different purposes.")

local mushroom = greet:keyword("mushroom")
mushroom:respond("In the last century mushrooms have become more and more important for producing raw materials and tools and less important for sustenance.")

local crystal = greet:keyword("crystal")
function crystal:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "The crystals on the other hand have to be tended, carried around and so on. They have quite complicated personalities and are not easy to handle and very picky when it comes to breeding partners.", 2000)
    return true, "Crystal breeding is a complicated process. By far more complicated than breeding some mushrooms. The mushrooms almost do all the work on their own. ..."
end

local global_warming = greet:keyword("global warming")
global_warming:respond("Those below seem to enjoy heat and try to spread it all over the world.")

local thais = greet:keyword("thais")
thais:respond("A city of stone and wood as far as I heard. That has to be a wondrous sight for sure! Just imagine, no crystals, no mushrooms and it still does not just crumble.")

local surface = greet:keyword("surface")
surface:respond("For all I heard it has to be a place of incredible poverty! They say peole there are so poor, that they even are often out of doors!")

local sky = greet:keyword("sky")
sky:respond("Some say it looks almost as beautiful as some crystals.")

