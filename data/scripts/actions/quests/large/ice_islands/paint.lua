-- The Ice Islands Quest (8.0) - Paint baby seals
-- Use paint (7253) on baby seal (7178) for Mission 04

local function transformBack(position, itemId, transformId)
	local item = Tile(position):getItemById(itemId)
	if item then
		item:transform(transformId)
		position:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	end
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 7178 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 8 then
		toPosition:sendMagicEffect(CONST_ME_GREEN_RINGS)
		local paintSeal = math.max(0, player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.PaintSeal))
		player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.PaintSeal, paintSeal + 1)
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.PaintSeal) == 2 then
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 9)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission04, 2)
			player:removeItem(7253, 1)
		end
		player:say("You painted a baby seal.", TALKTYPE_MONSTER_SAY)
		target:transform(7252)
		addEvent(transformBack, 30 * 1000, toPosition, 7252, 7178)
	end
	return true
end

action:id(7253)
action:register()
