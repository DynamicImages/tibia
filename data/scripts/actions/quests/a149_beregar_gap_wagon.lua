-- The Hidden City of Beregar: gap wagon (aid 50112, cart 7131 at
-- (32570, 31508, 9)). RoyalRescue == 1: advance to 2, teleport
-- (32578, 31507, 9), remove rail 7122 at (32571, 31508, 9) and item
-- 5779 from that tile if present, and say the bridge-collapsed line.
-- Any other RoyalRescue value: teleport (32580, 31487, 9) and say
-- the build-a-bridge line. Removals are nil-safe.
local BER = Storage.Quest.U8_4.TheHiddenCityOfBeregar

local gapWagon = Action()
function gapWagon.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(BER.RoyalRescue) == 1 then
		player:setStorageValue(BER.RoyalRescue, 2)
		player:teleportTo(Position(32578, 31507, 9))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:say("You safely passed the gap but your bridge collapsed behind you.", TALKTYPE_MONSTER_SAY)
		local tile = Tile(Position(32571, 31508, 9))
		if tile then
			local rail = tile:getItemById(7122)
			if rail then
				rail:remove()
			end
			local plank = tile:getItemById(5779)
			if plank then
				plank:remove()
			end
		end
	else
		player:teleportTo(Position(32580, 31487, 9))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:say("You need to build a bridge to pass the gap.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
gapWagon:aid(50112)
gapWagon:register()
