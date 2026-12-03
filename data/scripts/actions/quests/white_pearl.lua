-- White Pearl Quest (Serpentine Tower, Ankrahmun)
-- Registered on uniqueid: 9195 (chest in quest room, (33150, 32862, 7)).
--
-- Reward: 1x white pearl (3026) - per wiki (Serpentine Tower Quest).
-- The 7.4 community script gave 4; real Tibia gives ONE.
--
-- Quest flow (per wiki + orts2/crystal/Canary movements_white_pearl.lua):
--   1. Take the pot (3465 on our map, at (33147, 32867, 7)) and move it
--      onto the open fire (campfire 1999) at (33145, 32862, 7).
--   2. Step on the magic forcefield (1949, aid 5630) at (33148, 32864, 7)
--      -> teleported to the quest room (33151, 32864, 7). Without the pot
--      on the fire the same step-in only goes to (33145, 32863, 7).
--      Aid 5631 forcefield at (33150, 32864, 7) exits to (33147, 32864, 7).
--   3. Use this chest -> receive 1 white pearl.
--
-- NOTE: lamp/djinn-cage switches are wiki-confirmed UNRESOLVED - do NOT implement.
-- The torch (aid 5632) and lever (aid 5633) mechanisms live in
-- a149_dreamer.lua; serpentine_pot.lua was RETIRED run 145 (2026-11-16):
-- no source creates a forcefield — the forcefield is a map tile (1949,
-- aid 5630), and the pot placement is a plain item move.
--
-- MAP NOTE (run 145, 4-map OTBM scan region_tiles.json): the chest is
-- uid 9195 at (33150, 32862, 7), pre-filled with white pearl 3026 on
-- live + branch + Angelion (J.Dre lists uid 14556, no contents — the
-- outlier). The old uid 15040 appears on NO map we hold (finduid scan,
-- run 145) and was retired as unsourced. Like Vampire Shield, the map's
-- pre-filled pearl stays unreachable behind the script grant (engine:
-- a scripted action returning false does not fall through to
-- container-open), so the script grants exactly what the map holds.
-- (Ground truth: map-derived, live+Angelion agree.)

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
	player:addItem(3026, 1)
	player:setStorageValue(storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a white pearl.")
	return true
end

action:uid(9195)
action:register()
