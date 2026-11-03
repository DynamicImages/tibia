-- What a Foolish Quest, mission 6 (whoopee cushion on the queen's throne)
-- — adapted from Canary
-- data-otservbr-global/scripts/quests/what_a_foolish_quest/action_cushion.lua
-- TFS 1.8 adaptation: target.actionid -> target:getActionId() (serving idiom).
-- Throne tile confirmed on our map: (32312, 31754, 7) item 5916 "large
-- throne", aid 4202 — the only aid-4202 tile map-wide.
local whatFoolishCushion = Action()
function whatFoolishCushion.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() ~= 4202 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 17 or player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.WhoopeeCushion) == 1 then
		return false
	end

	player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.WhoopeeCushion, 1)
	player:say("*chuckles maniacally*", TALKTYPE_MONSTER_SAY)
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	player:say("Woooosh!", TALKTYPE_MONSTER_SAY, false, player, toPosition)
	item:remove()
	return true
end

whatFoolishCushion:id(121)
whatFoolishCushion:register()
