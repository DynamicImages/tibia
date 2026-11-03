-- What a Foolish Quest, mission 7 (cat basket) — adapted from Canary
-- data-otservbr-global/scripts/quests/what_a_foolish_quest/action_cat_basket.lua
-- TFS 1.8 adaptation: monster.uid -> monster:getId() (serving idiom);
-- FIX K1: nil-guard the Kitty spawn. Our tree has NO "Kitty" monster
-- definition, so Game.createMonster returns nil and the unguarded
-- Canary form errors on monster.uid AFTER the storage/item effects.
-- The guard keeps the storage + toy-mouse effects and skips only the
-- spawn timer when the monster is undefined. Window owes a Kitty
-- monster definition for the full mechanism (see NOTES.md §7).
-- Item note: our items.xml id 122 is named "animal bed" (Canary: "cat
-- basket"); id exists, name diverges, binding is by id.
local effectPositions = {
	Position(32312, 31745, 9),
	Position(32313, 31745, 9),
	Position(32314, 31746, 9),
	Position(32315, 31746, 9),
	Position(32316, 31746, 9),
	Position(32317, 31745, 9),
}

local function removeKitty(monsterId)
	local monster = Monster(monsterId)
	if monster then
		monster:remove()
	end
end

local whatFoolishCat = Action()
function whatFoolishCat.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 19 or player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CatBasket) == 1 then
		return false
	end

	player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CatBasket, 1)
	player:say("The queen's cat is not amused!", TALKTYPE_MONSTER_SAY)
	player:getPosition():sendMagicEffect(CONST_ME_DRAWBLOOD)
	player:say("Fchhhhh", TALKTYPE_MONSTER_SAY, false, player, effectPositions[1])

	for i = 1, #effectPositions do
		effectPositions[i]:sendMagicEffect(CONST_ME_POFF)
	end

	Game.createItem(123, 1, toPosition)
	toPosition:sendMagicEffect(CONST_ME_POFF)
	local monster = Game.createMonster("Kitty", Position(toPosition.x, toPosition.y + 1, toPosition.z))
	if monster then -- FIX K1: no Kitty monster in our tree yet
		addEvent(removeKitty, 10000, monster:getId())
	end
	return true
end

whatFoolishCat:id(122)
whatFoolishCat:register()
