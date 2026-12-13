-- Pits of Inferno dynamic ladder (2026-12-13).
-- Witnesses: otservme+s3kk movements poi_ladder.lua uid51886 stepin
-- creates rope-ladder 5543 at (32854,32321,11), stepout removes it;
-- otx2 ladder.lua aid51886 same pos/mechanism + rumbling message.
-- Serving map: trigger tile (32906,32287,12) item431 uid2002 (native
-- uid, no handler before this; ground item does not fire uid
-- MoveEvents on this fork, so bind by position); ladder tile empty.
-- Modern id by name: ladder 5544 (era 5543 = cart serving).
local LADDER_POS = Position(32854, 32321, 11)
local LADDER = 5544

local stepIn = MoveEvent()
function stepIn.onStepIn(creature, item, position, fromPosition)
	if not creature:getPlayer() then
		return true
	end
	local tile = Tile(LADDER_POS)
	if tile and not tile:getItemById(LADDER) then
		Game.createItem(LADDER, 1, LADDER_POS)
		creature:say("You hear a rumbling from far away.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
stepIn:type("stepin")
stepIn:position(Position(32906, 32287, 12))
stepIn:register()

local stepOut = MoveEvent()
stepOut:type("stepout")
function stepOut.onStepOut(creature, item, position, fromPosition)
	if not creature:getPlayer() then
		return true
	end
	local tile = Tile(LADDER_POS)
	local ladder = tile and tile:getItemById(LADDER)
	if ladder then
		ladder:remove()
		creature:say("You hear a rumbling from far away.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
stepOut:position(Position(32906, 32287, 12))
stepOut:register()
