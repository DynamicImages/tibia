local internalNpcName = "Kasmir"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 76,
	lookBody = 0,
	lookLegs = 38,
	lookFeet = 114,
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

-- Twist of Fate
local blessKeyword = keywordHandler:addKeyword({ "twist of fate" }, StdModule.say, {
	npcHandler = npcHandler,
	text = {
		"This is a special blessing I can bestow upon you once you have obtained at least one of the other {blessings} and which functions a bit differently. ...",
		"It only works when you're killed by other adventurers, which means that at least half of the damage leading to your death was caused by others, not by {monsters} or the environment. ...",
		"The {twist of fate} will not reduce the death penalty like the other {blessings}, but instead prevent you from losing your other {blessings} as well as the amulet of loss, should you wear one. It costs the same as the other {blessings}. ...",
		"Would you like to receive that protection for a sacrifice of |PVPBLESSCOST| {gold}, child?",
	},
})
blessKeyword:addChildKeyword({ "yes" }, StdModule.bless, { npcHandler = npcHandler, text = "So receive the protection of the {twist of fate}, pilgrim.", cost = "|PVPBLESSCOST|", bless = 1 })
blessKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Fine. You are free to decline my offer.", reset = true })

-- Adventurer Stone
keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Keep your adventurer's stone well." }, function(player)
	return player:getItemById(16277, true)
end)

local stoneKeyword = keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, you want to replace your adventurer's stone for free?" }, function(player)
	return player:getStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Kasmir) ~= 1
end)
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are. Take care.", reset = true }, nil, function(player)
	player:addItem(16277, 1)
	player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.FreeStone.Kasmir, 1)
end)
stoneKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "No problem.", reset = true })

local stoneKeyword = keywordHandler:addKeyword({ "adventurer stone" }, StdModule.say, { npcHandler = npcHandler, text = "Ah, you want to replace your adventurer's stone for 30 {gold}?" })
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Here you are. Take care.", reset = true }, function(player)
	return player:getMoney() + player:getBankBalance() >= 30
end, function(player)
	if player:removeMoneyBank(30) then
		player:addItem(16277, 1)
	end
end)
stoneKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Sorry, you don't have enough {money}.", reset = true })
stoneKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "No problem.", reset = true })

-- Wooden Stake
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "I think you have forgotten to bring your {stake}, pilgrim." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 7 and player:getItemCount(5941) == 0
end)

local stakeKeyword = keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, I was informed what to do. Are you prepared to receive my line of the prayer?" }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 7
end)
stakeKeyword:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "So receive my prayer: 'Let there be honour and humility'. Now, bring your {stake} to Rahkem in Ankrahmun for the next line of the prayer. I will inform him what to do.", reset = true }, nil, function(player)
	player:setStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake, 8)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
end)
stakeKeyword:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "I will wait for you.", reset = true })

keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "You should visit Rahkem in Ankrahmun now, pilgrim." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) == 8
end)
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "You already received my line of the prayer." }, function(player)
	return player:getStorageValue(Storage.Quest.U7_8.FriendsAndTraders.TheBlessedStake) > 8
end)
keywordHandler:addKeyword({ "stake" }, StdModule.say, { npcHandler = npcHandler, text = "A blessed {stake}? That is a strange request. Maybe Quentin knows more, he is one of the oldest monks after all." })

-- Healing
local function addHealKeyword(text, condition, effect)
	keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = text }, function(player)
		return player:getCondition(condition) ~= nil
	end, function(player)
		player:removeCondition(condition)
		player:getPosition():sendMagicEffect(effect)
	end)
end

addHealKeyword("You are burning. Let me quench those flames.", CONDITION_FIRE, CONST_ME_MAGIC_GREEN)
addHealKeyword("You are poisoned. Let me soothe your pain.", CONDITION_POISON, CONST_ME_MAGIC_RED)
addHealKeyword("You are electrified, my child. Let me help you to stop trembling.", CONDITION_ENERGY, CONST_ME_MAGIC_GREEN)

keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You are hurt, my child. I will {heal} your wounds." }, function(player)
	return player:getHealth() < 40
end, function(player)
	local health = player:getHealth()
	if health < 40 then
		player:addHealth(40 - health)
	end
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
end)
keywordHandler:addKeyword({ "heal" }, StdModule.say, { npcHandler = npcHandler, text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." })

-- Basic
keywordHandler:addKeyword({ "pilgrimage" }, StdModule.say, { npcHandler = npcHandler, text = "Whenever you receive a lethal wound, your vital force is damaged and there is a chance that you lose some of your equipment. With every single of the five {blessings} you have, this damage and chance of loss will be reduced." })
keywordHandler:addKeyword({ "blessings" }, StdModule.say, { npcHandler = npcHandler, text = "There are five {blessings} available in five sacred places: the {spiritual} shielding, the {spark} of the {phoenix}, the {embrace} of {Tibia}, the {fire} of the {suns} and the {wisdom} of {solitude}. Additionally, you can receive the {twist of fate} here." })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "I see you received the {spiritual} shielding in the whiteflower temple south of Thais." }, function(player)
	return player:hasBlessing(5)
end)
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the druids north of Carlin have provided you with the {Embrace} of {Tibia}." }, function(player)
	return player:hasBlessing(6)
end)
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "I can see you received the blessing of the two {suns} in the suntower near Ab'Dendriel." }, function(player)
	return player:hasBlessing(4)
end)
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense that the {spark} of the {phoenix} already was given to you by the dwarven priests of earth and {fire} in Kazordoon." }, function(player)
	return player:hasBlessing(3)
end)
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "I can sense you already talked to the hermit Eremo on the isle of Cormaya and received this blessing." }, function(player)
	return player:hasBlessing(2)
end)
keywordHandler:addAliasKeyword({ "wisdom" })
keywordHandler:addKeyword({ "spiritual" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of {spiritual} shielding in the whiteflower temple south of Thais." })
keywordHandler:addAliasKeyword({ "shield" })
keywordHandler:addKeyword({ "embrace" }, StdModule.say, { npcHandler = npcHandler, text = "The druids north of Carlin will provide you with the {embrace} of {Tibia}." })
keywordHandler:addKeyword({ "suns" }, StdModule.say, { npcHandler = npcHandler, text = "You can ask for the blessing of the two {suns} in the suntower near Ab'Dendriel." })
keywordHandler:addAliasKeyword({ "fire" })
keywordHandler:addKeyword({ "phoenix" }, StdModule.say, { npcHandler = npcHandler, text = "The {spark} of the {phoenix} is given by the dwarven priests of earth and {fire} in Kazordoon." })
keywordHandler:addAliasKeyword({ "spark" })
keywordHandler:addKeyword({ "solitude" }, StdModule.say, { npcHandler = npcHandler, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." })
keywordHandler:addAliasKeyword({ "wisdom" })

-- Ported from legacy (Jiddo 7.7) Kasmir.lua; classic layer carried only the blessing/stake/heal keywords (already above)
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I am a chosen of {Daraman}." })
keywordHandler:addKeyword({ "new" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Don't look for {news} when you don't know the past." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "asmir Ibn Darasir." })
keywordHandler:addKeyword({ "tibiasula" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Though this entity is dead, {Tibiasula}'s energy is present in all of us." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The world is only a portal the {gods} created to allow our {ascension} to {heaven}." })
keywordHandler:addKeyword({ "ascension" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Daraman} had a vision that all mortals are able to ascend to {heaven}, becoming {celestial} beings." })
keywordHandler:addKeyword({ "heaven" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Daraman} had a vision that all mortals are able to ascend to {heaven}, becoming {celestial} beings." })
keywordHandler:addKeyword({ "celestial" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "By enhancing one's {soul} a mortal can ascend to {heaven}. If you are not prepared to ascend, you are bound to this world by {reincarnation}." })
keywordHandler:addKeyword({ "reincarnation" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "If your {soul} is not strong and purified, you will not ascend but return to {life} on death, even losing strength in the process." })
keywordHandler:addKeyword({ "necromancer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Undeath is even worse than {reincarnation}. Those {souls} are nothing but a rotting mockery of a {soul} on the path of {ascension}." })
keywordHandler:addKeyword({ "daraman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Daraman} travelled the world and learned the secrets of the ancients. At last he learned the secret of {ascension} and founded his {philosophy}." })
keywordHandler:addKeyword({ "soul" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {soul} was made by the {gods} and therefore is divine. So by enhancing its divinity it can become more like the image of its creators." })
keywordHandler:addKeyword({ "philosophy" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Daraman} led his followers to this promised land to follow his teachings. It was named {Darama} after him later." })
keywordHandler:addKeyword({ "darama" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "This land is harsh and challenging. It's far away from temptations and delusions. Here {Daraman}'s people can concentrate on themselves." })
keywordHandler:addKeyword({ "how are you" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Thank you, I'm fine and my {soul} is strong." })
keywordHandler:addKeyword({ "sell" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Go to the bazaar if you are interested in worldly wealth." })
keywordHandler:addKeyword({ "gods" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {gods} are in {heaven} and far away. You are here. So concentrate on your {soul} and take care for it on your own." })
keywordHandler:addKeyword({ "life" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Life} is divine though not without flaws." })
keywordHandler:addKeyword({ "citizen" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The people are too concerned about the illusions of the moment and care less and less about {Daraman}'s {philosophy}." })
keywordHandler:addKeyword({ "caliph" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The {caliph} is heavily involved in the affairs in the world, but one has to make this sacrifice for the welfare of all." })
keywordHandler:addKeyword({ "monster" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They misuse their god given {souls} for evil and must be destroyed." })
keywordHandler:addKeyword({ "quest" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your {quest} should be to prepare your {soul} for {ascension}." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your {quest} should be to prepare your {soul} for {ascension}." })
keywordHandler:addKeyword({ "fight" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fight} is unavoidable sometimes. Make sure only your body is hurt but not your {soul}." })
keywordHandler:addKeyword({ "slay" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fight} is unavoidable sometimes. Make sure only your body is hurt but not your {soul}." })
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "His {soul} is corrupted beyond any hope for {ascension}." })
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Your greed for such items can easily corrupt your {soul}." })
keywordHandler:addKeyword({ "fardos" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fardos} is the creator. It was his work that we possess divine {souls}." })
keywordHandler:addKeyword({ "uman" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Uman} is the positive aspect of magic. His powers flow through each Tibian, making us his children." })
keywordHandler:addKeyword({ "suon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Suon} is the sun. He watches our {ascension}." })
keywordHandler:addKeyword({ "crunor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Crunor} is the force of {life} and part of our all being." })
keywordHandler:addKeyword({ "nornur" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Nornur} is the mysterious god of fate. {Daraman} taught us that he is the judge who allows {ascension}." })
keywordHandler:addKeyword({ "bastesh" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Bastesh} is the goddess of the seas, and deep as the see is our {soul}, indeed." })
keywordHandler:addKeyword({ "kirok" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Kirok} is called the mad one. He gifted us with the creativity to achive our {ascension}." })
keywordHandler:addKeyword({ "toth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Toth} is the final judge. The unworthy are condemened to {reincarnation}." })
keywordHandler:addKeyword({ "banor" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Banor} is the very proof that {ascension} is possible." })
keywordHandler:addKeyword({ "sula" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Sula} is the raw force of water." })
keywordHandler:addKeyword({ "air" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Air} is without true mind and meaning." })
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Zathroth} is the corruptor of {souls} who does not want mortals to ascend and become more like him." })
keywordHandler:addKeyword({ "fafnar" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Fafnar} is a test for our endurance and dilligence." })
keywordHandler:addKeyword({ "brog" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "{Brog}'s hot blood is in our veins, tempting us and distracting us from improvement of our {souls}." })
keywordHandler:addKeyword({ "urgith" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "The bonemaster is strong in the ruins of Drefia. There you can test the braveness of your {soul} ... or lose it to his minions." })
keywordHandler:addKeyword({ "archdemons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are soulless and therefore without true power in the end." })
keywordHandler:addKeyword({ "ruthless seven" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "They are soulless and therefore without true power in the end." })
keywordHandler:addKeyword({ "time" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Now, it is |{TIME}|." })

-- Donation, confession, and marriage: the legacy Kasmir.lua topic machine,
-- rewritten in crystal idiom on the live Tibra patterns. The legacy heal
-- callback is NOT ported (the serving heal keyword nodes above already cover
-- fire/poison/energy cures and the HP<40 heal); the legacy standalone "fire"
-- line is NOT ported (it would collide with the serving "suns" alias "fire").
-- Donation (legacy Topic=1, 15 gold, carried money only — Tibra's fork idiom).
local function addDonationKeyword(word)
	local node = keywordHandler:addKeyword({ word }, StdModule.say, { npcHandler = npcHandler, text = "Do you want to make a {donation}?" })
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "May {Daraman} guide your {quest} for {ascension}.", reset = true }, function(player)
		return player:getMoney() >= 15
	end, function(player)
		player:removeMoney(15)
	end)
	node:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "Dont be ashamed, but you lack the {gold}.", reset = true })
	node:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "As you wish.", reset = true })
end
addDonationKeyword("donation")
addDonationKeyword("gold")
addDonationKeyword("money")

-- Confession (legacy Topic=3/4; the "whish" typo is fixed, Tibra precedent).
local sinNode = keywordHandler:addKeyword({ "sin" }, StdModule.say, { npcHandler = npcHandler, text = "Do you wish to confess your {sins}?" })
local sinYesNode = sinNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "So what does trouble your {soul}, pilgrim?" })
sinYesNode:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Meditate on that and try harder to improve {soul}.", reset = true })
sinNode:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "As you wish.", reset = true })
-- Alias AFTER the children: addAliasKeyword snapshots the node's children at
-- call time, so an alias added before the children would answer the opener
-- but never the yes/no follow-ups.
keywordHandler:addAliasKeyword({ "sins" })

-- Marriage ceremony: SOFT-FAIL. The legacy rite needs both partners present
-- for sex-specific vows plus a soul-binding step this file cannot perform;
-- the opening dialogue is ported and the rite itself is referred to Lynda,
-- whose marriage system is live in this datapack (Tibra precedent). The full
-- Topic 5-9 rite and the "my heart belongs to" partner step are NOT ported —
-- a second, storageless marriage system would be invented content.
local marriageNode = keywordHandler:addKeyword({ "marriage ceremony" }, StdModule.say, { npcHandler = npcHandler, text = "You want me to initiate a {marriage ceremony}?" })
marriageNode:addChildKeyword({ "yes" }, StdModule.say, { npcHandler = npcHandler, text = "The binding rite itself is kept by Lynda — speak to her when you are both prepared and ready, my child.", reset = true })
marriageNode:addChildKeyword({ "" }, StdModule.say, { npcHandler = npcHandler, text = "Perhaps another {time}. {Marriage} isn't a step one should consider without love in the heart.", reset = true })
-- Aliases AFTER the children (see the sin-node note above): each alias
-- snapshots the children present at call time, so these must come last.
keywordHandler:addAliasKeyword({ "marriage" })
keywordHandler:addAliasKeyword({ "ceremony" })

npcHandler:setMessage(MESSAGE_GREET, "Welcome, young |PLAYERNAME|! If you are heavily wounded or poisoned, I can {heal} you for free.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Remember: If you are heavily wounded or poisoned, I can {heal} you for free.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the {gods} bless you, |PLAYERNAME|!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
