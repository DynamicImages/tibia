-- The Thieves Guild Quest (8.2) - Plant the incriminating note
-- Use note (7873) on target (aid 12509) during Mission 08

local notePos = Position(32598, 32381, 10)

local function removeNote(position)
	local noteItem = Tile(position):getItemById(7872)
	if noteItem then
		noteItem:remove()
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() ~= 12509 then
		return false
	end

	if player:getStorageValue(PlayerStorageKeys.thievesGuild.Mission08) == 1 then
		player:removeItem(7873, 1)
		Game.createItem(7872, 1, notePos)
		player:setStorageValue(PlayerStorageKeys.thievesGuild.Mission08, 2)
		addEvent(removeNote, 5 * 60 * 1000, notePos)
	end
	return true
end

action:id(7873)
action:register()
