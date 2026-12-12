local action = Action()

local liquidContainers = {
	2524, 2873, 2874, 2875, 2876, 2877, 2879, 2880, 2881, 2882, 2885, 2893, 2901,
 2902, 2903
}
local millstones = {1943, 1944, 1945, 1946}
-- CANDIDATE (single-family, angelion create_bread via ABSENT-DIG 2026-12-12;
-- modern ids per crystalserver baking.lua): Blood Brothers garlic chain.
local ovens = {2535, 2537, 2539, 2541}

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	if itemId == 3603 then
		if target.itemid == 133 and target.type == FLUID_WATER then
			-- flour + holy water vial -> lump of holy water dough
			item:remove(1)
			player:addItem(8195, 1)
			target:transform(2874, FLUID_NONE)
			return true
		elseif target.type == FLUID_WATER and
			table.contains(liquidContainers, target.itemid) then
			item:remove(1)
			player:addItem(3604, 1)
			target:transform(target.itemid, FLUID_NONE)
			return true
		end
	elseif itemId == 8195 and target.itemid == 8197 then
		-- holy water dough + bulb of garlic -> lump of garlic dough
		item:remove(1)
		target:remove(1)
		player:addItem(8196, 1)
		return true
	elseif itemId == 8196 and target.itemid == 3464 then
		-- garlic dough + baking tray -> tray with garlic cookie dough
		item:remove(1)
		target:transform(8198)
		return true
	elseif table.contains(ovens, target.itemid) then
		if itemId == 8196 then
			item:remove(1)
			player:addItem(8194, 1) -- garlic bread
			return true
		elseif itemId == 8198 then
			item:transform(3464)
			player:addItem(8199, 12) -- garlic cookies
			return true
		end
	elseif table.contains(millstones, target.itemid) then
		item:remove(1)
		player:addItem(3603, 1)
		return true
	end
	return false
end

action:id(3603, 3605, 8195, 8196, 8198)
action:register()
