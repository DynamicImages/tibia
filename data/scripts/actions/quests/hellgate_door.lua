-- Hellgate Quest sealed doors (Ab'Dendriel Hellgate)
-- The two sealed doors (item 5099, aid 3012) at (32675, 31649, 10) and
-- (32676, 31671, 10) can only be opened with the Hellgate key (aid 3012,
-- sold by Elathriel for 5000 gold).
--
-- Registered by actionid. Actions::getAction resolves actionid before itemid,
-- so this takes precedence over the itemid-based door actions in
-- data/scripts/actions/others/doors.lua for these two doors only; every other
-- 5099 door on the map is untouched (no shared door tables modified).
-- Item:transform preserves the actionid (Game::transformItem uses setID),
-- so the door keeps aid 3012 through open/close cycles.
local SEALED_DOOR = 5099
local OPEN_DOOR = 5100
local KEY_ACTIONID = 3012

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	-- Using the Hellgate key on the sealed door (any item carrying aid 3012:
	-- the key is 2089 in npc/scripts/Elathriel.lua, 2970 in the crystalserver
	-- variant).
	if item.actionid == KEY_ACTIONID and target and target:isItem()
			and target.actionid == KEY_ACTIONID then
		local targetId = target.itemid
		if targetId == SEALED_DOOR then
			target:transform(OPEN_DOOR)
			return true
		elseif targetId == OPEN_DOOR then
			-- Lock it again.
			target:transform(SEALED_DOOR)
			return true
		end
		return false
	end

	-- Using the sealed door directly: locked, the key is required.
	if item.itemid == SEALED_DOOR and item.actionid == KEY_ACTIONID then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "It is locked.")
		return true
	end

	-- Using the open door directly: close it again.
	if item.itemid == OPEN_DOOR and item.actionid == KEY_ACTIONID then
		item:transform(SEALED_DOOR)
		return true
	end

	return false
end

action:aid(3012)
action:register()
