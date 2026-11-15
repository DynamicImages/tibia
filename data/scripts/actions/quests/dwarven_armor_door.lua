-- Dwarven Armor Quest: mine-door gate (Kazordoon deep mines).
--
-- Kroox grants the permission (SamsOldBackpackDoor = 40603) when the
-- player says "sam sent me" after Sam's backpack errand, but nothing
-- reads that storage today, so the mine storage room stands open to
-- everyone. This script gates the deep-mine storage-room door at
-- (32455, 31967, 14) on it.
--
-- Bound by the door's EXISTING actionid (42535): a full-map aid scan
-- proves no other map item carries 42535 (no key, no other door), so
-- this binding disturbs nothing else. No map op is needed for the door
-- itself -- only the chest op (see readiness/work-wavec/) places the
-- reward chest behind it.
--
-- Door pair (KeyDoorTable, data/lib/core/doors.lua): closed 1644 <->
-- open 1645, with no lockedDoor entry, so the generic system would open
-- it freely. Actions::getAction resolves actionid before itemid, so this
-- script takes precedence for this door only; every other 1644 door on
-- the map is untouched. Item:transform preserves the actionid, so the
-- gate survives open/close cycles. The permission is never reset, so a
-- player who enters can always leave again (no one-way trap).

local DOOR_CLOSED = 1644
local DOOR_OPEN = 1645
local DOOR_AID = 42535

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getActionId() ~= DOOR_AID then
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackDoor) ~= 1 then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "It is locked.")
		return true
	end

	-- Record passage on the door's own actionid: the generic
	-- closing_door onStepIn gates quest-door tiles on
	-- storage[actionid] ~= -1, and nothing else ever sets 42535.
	-- Without this, the door opens for a permitted player but the
	-- step onto its tile is refused ("The door seems to be sealed
	-- against unwanted intruders.") and the player is teleported
	-- back — the chest behind the door is unreachable on foot.
	-- (Proven by hourly run 116: the mortal opened the door
	-- 1644->1645 with 40603 staged, then the south step was
	-- refused; pass2e never saw it because the god /pos'd past
	-- the door, bypassing onStepIn.)
	player:setStorageValue(DOOR_AID, 1)

	if item:getId() == DOOR_CLOSED then
		item:transform(DOOR_OPEN)
	elseif item:getId() == DOOR_OPEN then
		item:transform(DOOR_CLOSED)
	end
	return true
end

action:aid(DOOR_AID)
action:register()
