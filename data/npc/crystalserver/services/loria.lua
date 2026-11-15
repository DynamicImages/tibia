local internalNpcName = "Loria"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 138,
	lookHead = 96,
	lookBody = 118,
	lookLegs = 81,
	lookFeet = 95,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am studying the {power} of {magic} all the {time}." })
keywordHandler:addKeyword({ "lake" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I hope you like it. It is named like my master, {Alatar}, the Sage" })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am Loria, a former apprentice of {Alatar}, the Sage." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Time} means nothing to me." })
keywordHandler:addKeyword({ "buy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I don't care for money, I care for {magic}." })
keywordHandler:addKeyword({ "power" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Although your attack {spells} get stronger with your usage of {magic}, real {power} is gained by finding strategies to properly use your {magic} abilities." })
keywordHandler:addKeyword({ "mana" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Mana} is the source of all {magic}. If you use {spells}, it will drain {mana} from your energy pool. This {mana} regenerates slowly, if you eat, or if you drink those {mana} fluids you can {buy} at {Xodet}'s." })
keywordHandler:addKeyword({ "gorn" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He runs an equipment shop close to the north gate of the city." })
keywordHandler:addKeyword({ "xodet" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He runs a {magic} shop in the main road." })
keywordHandler:addKeyword({ "praise" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I {praise} my master {Alatar}." })
keywordHandler:addKeyword({ "alatar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Well, he was my great master. He taught me all these fantastic things about {magic}. I really miss him." })
keywordHandler:addKeyword({ "kill" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Killing and destruction are just foolish steaps to entrophy." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I heard from a mystic bone of the lich lord below the House of {Necromant}. Bring it to me, and you will receive a {reward}." })
keywordHandler:addKeyword({ "crystal" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The mystic {crystal} should be able to resurrect fresh corpses." })
keywordHandler:addKeyword({ "necromant" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He lived in a lonely house in the south eastern part of Tibia beyond the mountains." })
keywordHandler:addKeyword({ "rune" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "All {spells} starting with the syllable 'ad' must be burned into a {rune}. For this {buy} a {rune} from {Xodet} and put it in one of your hands. Now cast the {formula} of the {spell}." })
keywordHandler:addKeyword({ "muriel" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "He runs his {magic} shop in the southwest of the city. He sells {runes} and {spells} and helps you, if you want to become a sorcerer." })

-- Ported from leak loria.npc + TibiaLegacy Loria.lua (FULL BEHAVIOUR Wave 2):
-- greet/farewell, spell lore, formula topic tree and reward topic.
npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the {magic} be with you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Hope to see you again.")
npcHandler:setMessage(MESSAGE_IDLETIMEOUT, "May the {magic} be with you, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_ALREADYFOCUSED, "Just a minute, |PLAYERNAME|.")

keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I could tell you much about all sorcerer {spells}, but you won't understand it. Anyway, feel free to ask me." }, function(player)
	return player:getVocation():getId() == 4 or player:getVocation():getId() == 8
end)
keywordHandler:addKeyword({ "magic" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, I can tell you a lot about all sorcerer {spells}. Feel free to ask me." })
keywordHandler:addKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Oh, I can tell you a lot about all sorcerer {spells}. Feel free to ask me." })

local rewardKeyword = keywordHandler:addKeyword({ "reward" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'll teach you a very seldom {spell}." })
rewardKeyword:addChildKeyword({ "spell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I'll teach you 'exevo gran mas vis', but bring me this bone first!", reset = true })

-- Spell descriptions (leak, verbatim)
local spellLore = {
	{ "find person", "If you search someone, this spell will give you an idea of the direction you must head. You will be able to see, whether he is below or above you." },
	{ "light", "A ray of light will emerge from your flat hand to illuminate your environment." },
	{ "light healing", "The paths to the next temple are long. Even in Tibia. So learn this spell, and be able to heal yourself during your travels. This spell will only cure small wounds, but it is pretty helpful." },
	{ "light magic missile", "You can activate this spell by pointing your index finger in the direction of your enemy, conjure the power of your rune and shoot the magic missiles in your enemy's body." },
	{ "antidote", "This spell sucks the venom out of your veins, that some enemy might have injected." },
	{ "intense healing", "This spell will cure more wounds or greater ones at once. This is of course more 'mana intensive', but everybody will sooner or later get in a situation where mana is nothing - compared to life." },
	{ "poison field", "This spell will create a single field of poisonous gas. Cast it on a creature you were not able to arrange a peace treaty with. If it has no antidote, watch what could happen if you forget yours." },
	{ "great light", "This spell will illuminate your whole screen and last longer than 'light'. Use it in deep dungeons, 'cause behind every corner there could be your last enemy ... and you might just walk into him." },
	{ "fire field", "This spell acts similar to the 'poison field' spell, except that you create fire instead of poisonous gas. Don't enter it yourself or you will realize why it is said that 'fire eats everything'." },
	{ "heavy magic missile", "Remember the spell where you only got to wave your hand? Well, wave it twice and shoot a heavy magic missile at your enemy. This spell will create a rune with five charges." },
	{ "magic shield", "Well, mages are more bookworms than sportsmen, and as such often neglect their physical fitness. In ancient tomes lies the power to use mana as an equivalent to life. So use this spell to survive." },
	{ "fireball", "A perfect symbiosis of fire and wind. More is not to be said about this spell. Use this fireball as a warning or as your defence, but don't burn your fingers." },
	{ "energy field", "This one will create a field of energy. Everyone stepping in will be struck from lightning. This field will not last as long as poison or fire fields, but it is more deadly." },
	{ "destroy field", "Trapped again between fire, poison and energy fields? This spell will give you the ability to destruct the fields, so you can pass safely." },
	{ "fire wave", "Turn to you opponent and release the forces of nature with a whisper of your voice. A triangle of fire will burn all persons in your view, so take care, in which direction you look!" },
	{ "ultimate healing", "This spell is able to cure almost every injury at a higher cost than the other healing spells." },
	{ "great fireball", "Imagine scaling the normal fireball by two and raising the fire temperature." },
	{ "firebomb", "With a snip of your finger you can cover the floor with a burning carpet that keeps on burning for a while." },
	{ "fire bomb", "With a snip of your finger you can cover the floor with a burning carpet that keeps on burning for a while." },
	{ "energy beam", "A ray of energy will strike everyone in your current direction" },
	{ "energybeam", "A ray of energy will strike everyone in your current direction" },
	{ "creature illusion", "A good one to scare childs. You can change your appearance to any monster. You can be as handsome as a ghoul!" },
	{ "poison wall", "With this one you can create a huge wall of poisonous gas. Many monsters will be too scared to pass the wall and if they do, they will choke from nausea." },
	{ "explosion", "A strong blast of fire wounds the opponent you point at, and the adjacent squares." },
	{ "fire wall", "As the poison wall, this spell creates an even larger wall of fire, burning everyone who passes." },
	{ "great energy beam", "A lightning bolt strikes the point you look at." },
	{ "invisible", "This spell drains the colors out of you body, making yourself invisible for an hour or two." },
	{ "summon creature", "This one gives you the ability to summon monsters that aid you in your battles." },
	{ "energy wall", "Attracts lightning bolts from the sky, to form a giant wall, seriously damaging everyone who passes." },
	{ "energy wave", "Shoots a triangular bundle of lightning bolts in the direction you look." },
	{ "sudden death", "The best spell for deciding a battle within seconds. The spell tries to interrupt the opponents heart beat, leading to his instant death in most cases." },
}
for _, entry in ipairs(spellLore) do
	keywordHandler:addKeyword({ entry[1] }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = entry[2] })
end

-- Formula topic tree (leak Topic=1)
local formulaKeyword = keywordHandler:addKeyword({ "formula" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Which is the {spell}, you need the {formula} to?" })
local spellFormulas = {
	{ "find person", "Say the words: exiva 'name'" },
	{ "light", "Say the words: utevo lux" },
	{ "light healing", "Say the word: exura" },
	{ "light magic missile", "Say the word: adori" },
	{ "antidote", "Say the words: exana pox" },
	{ "intense healing", "Say the words: exura gran" },
	{ "poison field", "Say the words: adevo grav pox" },
	{ "great light", "Say the words: utevo gran lux" },
	{ "fire field", "Say the words: adevo grav flam" },
	{ "heavy magic missile", "Say the words: adori gran" },
	{ "magic shield", "Say the words: utamo vita" },
	{ "fireball", "Say the words: adori flam" },
	{ "energy field", "Say the words: adevo grav vis" },
	{ "destroy field", "Say the words: adito grav" },
	{ "fire wave", "Say the words: exevo flam hur" },
	{ "ultimate healing", "Say the words: exura vita" },
	{ "great fireball", "Say the words: adori gran flam" },
	{ "fire bomb", "Say the words: adevo mas flam" },
	{ "firebomb", "Say the words: adevo mas flam" },
	{ "energy beam", "Say the words: exevo vis lux" },
	{ "creature illusion", "Say the words: utevo res ina 'creature'" },
	{ "poison wall", "Say the words: adevo mas grav pox" },
	{ "explosion", "Say the words: adevo mas hur" },
	{ "fire wall", "Say the words: adevo mas grav flam" },
	{ "great energy beam", "Say the words: exevo gran vis lux" },
	{ "invisible", "Say the words: utana vid" },
	{ "summon creature", "Say the words: utevo res 'creature'" },
	{ "energy wall", "Say the words: adevo mas grav vis" },
	{ "energy wave", "Say the words: exevo mort hur" },
	{ "sudden death", "Say the words: adori vita vis" },
}
for _, entry in ipairs(spellFormulas) do
	formulaKeyword:addChildKeyword({ entry[1] }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = entry[2], reset = true })
end

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
