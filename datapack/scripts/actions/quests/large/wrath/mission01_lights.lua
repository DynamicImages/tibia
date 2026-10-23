-- Wrath of the Emperor Quest (8.6) - Mission 01: Lights puzzle
-- Use lamps at specific positions to light the way (global storage with 20s reset)

local positions = {
	{ x = 33370, y = 31067, z = 9 },
	{ x = 33359, y = 31070, z = 9 },
	{ x = 33349, y = 31075, z = 8 },
	{ x = 33351, y = 31069, z = 9 },
}

local function transformLamp(position, itemId, transformId)
	local lampItem = Tile(position):getItemById(itemId)
	if lampItem then
		lampItem:transform(transformId)
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local fpos = { x = fromPosition.x, y = fromPosition.y, z = fromPosition.z }
	if fpos.x == positions[1].x and fpos.y == positions[1].y and fpos.z == positions[1].z then
		if getGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light01) ~= 1 then
			setGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light01, 1)
			addEvent(setGlobalStorageValue, 20 * 1000, GlobalStorageKeys.WrathOfTheEmperor.Light01, 0)
			local pos = {
				Position(33369, 31075, 8),
				Position(33372, 31075, 8),
				Position(33375, 31075, 8),
			}
			for i = 1, #pos do
				transformLamp(pos[i], 10491, 10479)
				addEvent(transformLamp, 20 * 1000, pos[i], 10479, 10491)
			end
		end
	elseif fpos.x == positions[2].x and fpos.y == positions[2].y and fpos.z == positions[2].z then
		if getGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light02) ~= 1 then
			setGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light02, 1)
			addEvent(setGlobalStorageValue, 20 * 1000, GlobalStorageKeys.WrathOfTheEmperor.Light02, 0)
			local pos = {
				Position(33357, 31077, 8),
				Position(33360, 31079, 8),
			}
			for i = 1, #pos do
				transformLamp(pos[i], 10493, 10478)
				addEvent(transformLamp, 20 * 1000, pos[i], 10478, 10493)
			end
		end
	elseif fpos.x == positions[3].x and fpos.y == positions[3].y and fpos.z == positions[3].z then
		if getGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light04) ~= 1 then
			setGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light04, 1)
			addEvent(setGlobalStorageValue, 20 * 1000, GlobalStorageKeys.WrathOfTheEmperor.Light04, 0)
			local wallItem, pos
			for i = 1, 4 do
				pos = Position(33355, 31067 + i, 9)
				if i == 1 or i == 4 then
					wallItem = Tile(pos):getItemById(8348)
					if wallItem then
						wallItem:transform(8290)
						addEvent(Game.createItem, 20 * 1000, 8348, 1, pos)
					end
				end
				if i == 2 then
					wallItem = Tile(pos):getItemById(8291)
					if wallItem then
						wallItem:transform(8290)
						addEvent(Game.createItem, 20 * 1000, 8291, 1, pos)
					end
				end
				if i == 3 then
					wallItem = Tile(pos):getItemById(8293)
					if wallItem then
						wallItem:transform(8290)
						addEvent(Game.createItem, 20 * 1000, 8293, 1, pos)
					end
				end
			end
		end
	elseif fpos.x == positions[4].x and fpos.y == positions[4].y and fpos.z == positions[4].z then
		if getGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light03) ~= 1 then
			setGlobalStorageValue(GlobalStorageKeys.WrathOfTheEmperor.Light03, 1)
			addEvent(setGlobalStorageValue, 20 * 1000, GlobalStorageKeys.WrathOfTheEmperor.Light03, 0)
			local pos = Position(33346, 31074, 8)
			transformLamp(pos, 10493, 10478)
			addEvent(transformLamp, 20 * 1000, pos, 10478, 10493)
		end
	end
	return item:transform(item:getId() == 9125 and 9126 or 9125)
end

action:id(9125, 9126)
action:register()
