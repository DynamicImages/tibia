-- The Hidden City of Beregar: discovery (aid 50091, rock 7739 at
-- (32607, 31501, 13)). Stepin.
-- First step sets the fork OreWagon flag and sends the discovery
-- message; later steps are silent (the flag is already set).
local BER = Storage.Quest.U8_4.TheHiddenCityOfBeregar

local discovery = MoveEvent()
function discovery.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(BER.OreWagon) ~= 1 then
		player:setStorageValue(BER.OreWagon, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found the entrance to the hidden city of Beregar and may now use the ore wagon.")
	end
	return true
end
discovery:type("stepin")
discovery:aid(50091)
discovery:register()
