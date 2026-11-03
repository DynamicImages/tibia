-- What a Foolish Quest, mission 11 (age the white cloth) — adapted from
-- Canary data-otservbr-global/scripts/quests/what_a_foolish_quest/action_worn_cloth.lua
-- TFS 1.8 adaptation: target.actionid -> target:getActionId() (serving idiom).
-- Altar tile confirmed on our map: (33062, 32431, 2) item 3520
-- "sacrifical stone", aid 4203 — the only aid-4203 tile map-wide.
local whatFoolishWorn = Action()

function whatFoolishWorn.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() == 4203 then
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 34 or player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.OldWornCloth) == 1 then
			return false
		end

		player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.OldWornCloth, 1)
		player:say("Amazing! That was quite fast!", TALKTYPE_MONSTER_SAY)
		toPosition:sendMagicEffect(CONST_ME_BLOCKHIT)
		item:transform(143)
		return true
	else
		return false
	end
end

whatFoolishWorn:id(142)
whatFoolishWorn:register()
