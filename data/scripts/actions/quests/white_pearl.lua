-- White Pearl Quest (Serpentine Tower, Ankrahmun)
-- Registered on uniqueid: 15040 (chest in quest room).
--
-- Reward: 1x white pearl (2143) - per wiki (Serpentine Tower Quest).
-- The 7.4 community script gave 4; real Tibia gives ONE.
--
-- Quest flow (per wiki):
--   1. Place Pot (2562) on open fire in north room, ground floor of Serpentine Tower
--      -> see serpentine_pot.lua - activates magic forcefield (teleport)
--   2. Step through forcefield -> teleported to quest room
--   3. Use this chest -> receive 1 white pearl
--
-- NOTE: lamp/djinn-cage switches are wiki-confirmed UNRESOLVED - do NOT implement.
--
-- MAP NOTE: chest uid 15040 must be placed in the Serpentine Tower quest room.
-- (Ground truth: map_gap - chest absent from World.otbm, needs placement.)

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = PlayerStorageKeys.whitePearlQuest

	if player:getStorageValue(storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	-- Original 7.4: "You need 100 cap or more to loot this!" (freeCap <= 100)
	if player:getFreeCapacity() <= 100 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need 100 cap or more to loot this!")
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	-- Wiki: ONE white pearl (not four)
	player:addItem(2143, 1)
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a white pearl.")
	return true
end

action:uid(15040)
action:register()
