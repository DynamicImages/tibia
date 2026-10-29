-- Sea of Light Quest: mission-3 crystal steps (orts2 mechanism, paraphrased).
-- Serving storage family: Storage.SeaOfLightQuest.*.
local SEA = Storage.SeaOfLightQuest
local DESTINATION = Position(32017, 31730, 8) -- PACK-EVIDENCE, map check owed

local rareCrystal = Action()
function rareCrystal.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() ~= 4224 then
		return false
	end
	if player:getStorageValue(SEA.Questline) ~= 7 then
		return false
	end
	player:setStorageValue(SEA.Questline, 8)
	player:setStorageValue(SEA.Mission3, 2)
	player:teleportTo(DESTINATION)
	DESTINATION:sendMagicEffect(CONST_ME_TELEPORT)
	item:remove()
	return true
end
rareCrystal:id(10614)
rareCrystal:register()

local collectorCorpse = Action()
function collectorCorpse.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 10612 then
		return false
	end
	if player:getStorageValue(SEA.Questline) ~= 8 then
		return false
	end
	player:setStorageValue(SEA.Questline, 9)
	player:setStorageValue(SEA.Mission3, 3)
	item:transform(10616)
	return true
end
collectorCorpse:id(10615)
collectorCorpse:register()
