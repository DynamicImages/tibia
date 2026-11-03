-- What a Foolish Quest, mission 8 (sulphur from a lava hole) — extracted
-- from Canary data-otservbr-global/scripts/lib/register_actions.lua
-- onUseSpoon, Foolish branch only (the Ice Islands mushroom branch of the
-- same function is NOT imported — different quest, served separately).
-- Standalone file is safe: our tree binds NO spoon item (3468 unbound
-- anywhere in data/scripts/actions; tools.lua has no spoon entry), so
-- there is no first-registered-wins collision.
-- Target: any lava hole (390; 245 tiles map-wide). Gate: Questline == 21
-- (mission 8 state 1, per the Bozo chain).
local whatFoolishSulphur = Action()
function whatFoolishSulphur.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target or target:getId() ~= 390 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 21 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.InflammableSulphur) < 1 then
		player:addItem(124, 1) -- easily inflammable sulphur
		player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.InflammableSulphur, 1)
		toPosition:sendMagicEffect(CONST_ME_YELLOW_RINGS)
	end
	return true
end

whatFoolishSulphur:id(3468)
whatFoolishSulphur:register()
