-- The Inquisition Quest: the vampire lord's coffin (Mission 3: Vampire Hunt).
-- Coffin ("buried coffin" 8703, aid 2002) at 32779,31979,9 in World.otbm
-- (Green Claw Swamp, verified by OTBM scan). Using it at questline 8 summons
-- the vampire lord; placing garlic necklaces (item 2199, this datapack's ID)
-- on the three stone slabs first weakens him.
-- Slab positions (verified in World.otbm; tiles hold 3155 + 1642):
--   (32777,31982,9) (32779,31977,9) (32781,31982,9)
-- Ported from canary actions_vampire_hunt.lua (altar item check adapted from
-- 3083 to 2199 "garlic necklace", the item Storkus tells players to place).

local altars = {
	Position(32777, 31982, 9),
	Position(32779, 31977, 9),
	Position(32781, 31982, 9),
}

local GARLIC_NECKLACE = 2199

-- The aid 2002 is shared by several levers across the map (verified by OTBM
-- scan); only the buried coffin in the Green Claw Swamp vampire room may
-- trigger this quest step.
local COFFIN_POS = Position(32779, 31979, 9)
local COFFIN_ITEMID = 8703 -- "buried coffin"

local vampireCoffin = Action()

function vampireCoffin.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() ~= COFFIN_ITEMID then
		return false
	end
	local itemPos = item:getPosition()
	if itemPos.z ~= COFFIN_POS.z or math.abs(itemPos.x - COFFIN_POS.x) > 2 or math.abs(itemPos.y - COFFIN_POS.y) > 2 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) ~= 8 then
		return false
	end

	player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 9)
	player:setStorageValue(PlayerStorageKeys.inquisitionMission03, 4) -- Quest log: "Mission 3: Vampire Hunt"

	local necklaces = {}
	for i = 1, #altars do
		local tile = Tile(altars[i])
		local necklace = tile and tile:getItemById(GARLIC_NECKLACE) or nil
		if not necklace then
			Game.createMonster("The Count", toPosition)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You disturb the vampire lord's rest!")
			return true
		end
		necklaces[#necklaces + 1] = necklace
	end

	for i = 1, #necklaces do
		necklaces[i]:remove()
	end
	Game.createMonster("The Weakened Count", toPosition)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The garlic necklaces weaken the vampire lord as he rises!")
	return true
end

vampireCoffin:aid(2002)
vampireCoffin:register()
