-- Spirit Speaker — s2ward transcript port (Venore/Spirit_Speaker.txt), MODERN NpcsHandler style.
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

local npcType = Game.createNpcType("Spirit Speaker")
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
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye"})
handler:setFarewellResponse({"May the spirits guide you."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Can you hear that...!? Oh, hello there. Have you come seeking wisdom...? A story perhaps?"})

local gift = greet:keyword("gift")
function gift:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "It helps me uncover important knowledge about our surroundings. Knowledge I then share with the people who visit this place to inspire them to explore the wonders this world has to offer.", 2000)
    return true, "The gift that has been bestowed upon me is the ability to communicate with the spirits and other ethereal entities who are among us. ..."
end

local god = greet:keyword("god")
function god:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Together they are one. Interesting, isn't it? Thought so.", 2000)
    return true, "Zathroth is the god that controls the Ruthless Seven and he is the God of Destruction, |PLAYERNAME|. He is the evil half of one of the elder god. The other half is Uman the Wise. ..."
end

local havoc = greet:keyword("havoc")
function havoc:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "They carried with them strong unique sets of armor, specifically crafted for that war. ...", 2000)
    queue:addToQueue(player, "They were recovered by the warriors who defeated them; but those ancient pieces of armor are rarely seen these days.", 3000)
    return true, "Many have tried to wreak havoc and destruction on various cities over the years. In days past our cities were raided by hordes of orcs, but they were defeated in their attempts to conquer our capital cities by the brave adventurers of those times. ..."
end

local hear = greet:keyword("hear")
function hear:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "This land is alive and every event we participate in has an impact on its people and on the environment. ...", 2000)
    queue:addToQueue(player, "So be ready and aid the world in its time of need. You may be greatly rewarded.", 3000)
    return true, "Yes.. nature speaks, this whole continent has a voice and it screams for help when changes are about to happen, it senses danger and warns us of evil presences and changes of the world. ..."
end

local horrors = greet:keyword("horrors")
function horrors:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Apocalypse, Ashfalor, Bazir, Infernatil, Pumin, Tafariel and Verminor. The Ruthless Seven, seven archdemons under the command of a god.", 2000)
    return true, "Do you want to know what horror is, young adventurer? Horror has a name in these lands... actually, seven names. ..."
end

local job = greet:keyword("job")
function job:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Now you may be wondering what I do with all that knowledge and the answer is simple - I share it.", 2000)
    return true, "Job? I am a spirit speaker and a traveller of these lands. I discover its mysteries and learn about its past... our past. ..."
end

local legend = greet:keyword("legend")
function legend:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "It is also said that they were buried with the pieces of an ancient magical helmet of great power. Legend holds that the pharaohs will not part from their treasures easily... even after death.", 2000)
    return true, "Ahh so you like legends, do you? Here's another one. It is said that the ancient pharaohs who ruled Ankrahmun in days long past, were mummified and buried with their most precious belongings in tombs beneath the sands of the desert. ..."
end

local mysteries = greet:keyword("mysteries")
function mysteries:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Or the tales of underwater kingdoms ruled by fish-like creatures. Or perhaps the legend surrounding a demonic tree on the Plains of Havoc. ...", 2000)
    queue:addToQueue(player, "Interesting, isn't it? And this is just a taste of what is out there for you to explore.", 3000)
    return true, "Mysteries! This world is full of them; take for instance the mysterious creature who lurks in the jungles of Port Hope which is said to carry one of the rarest plants known to botany! ..."
end

local name = greet:keyword("name")
name:respond("I do not have a proper name, for I am a child of nature. I was given the gift to communicate with ancient ethereal beings; that is where my name comes from: the 'Spirit Speaker'.")

local story = greet:keyword("story")
function story:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "Guarded by the most powerful of minotaur sorcerers! The sword is known as the Sword of Fury. Is the legend true? Who knows.", 2000)
    return true, "Here's a story worth telling, one that I'm sure will get your attention. There is a legend that says that in the small island of Rookgaard, where new adventurers start their journeys, there is a sword. ..."
end

local treasures = greet:keyword("treasures")
function treasures:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "There are many tasks around the world for experienced adventurers like you on the journey to the very Pits of Inferno! But beware! You never know what horrors stand between you and your desires.", 2000)
    return true, "There are many treasures out there for adventurers like you to claim, child. If you are brave enough to descend into hell itself! ..."
end

local wisdom = greet:keyword("wisdom")
function wisdom:callback(npc, player, message, handler)
    local queue = NpcTalkQueue(npc)
    queue:addToQueue(player, "But not everyone was born to possess great wisdom, especially when they intend to use it as a tool of destruction. Like Ferumbras for example, who used his immense power to call upon great demons to lay havoc on the city of Thais.", 2000)
    return true, "WISDOM! Such a desirable thing, isn't it? You have come to the right place, I have much knowledge to share about the world you live in, more than you could ever imagine. ..."
end
