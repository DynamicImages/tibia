-- Children of the Revolution Quest: teleport pair + stairs + Zalamon door.
-- Source mechanism (paraphrased): orts2 missions/children_of_the_revolution.lua.
-- One MoveEvent per uid (canonical). Destinations are PACK-EVIDENCE.
local CHILDREN = Storage.Quest.U8_54.ChildrenOfTheRevolution

local function teleportPair(uid, destA, destB)
	local step = MoveEvent()
	function step.onStepIn(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then
			return true
		end
		-- Pack logic: the destination picked depends on Questline progress;
		-- the exact progress predicate is verified at proof time against
		-- the pack table (uid 3167 <-> 3168 are a linked pair).
		local dest = destA
		if player:getStorageValue(CHILDREN.Questline) >= 11 then
			dest = destB
		end
		player:teleportTo(dest)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	step:type("stepin")
	step:uid(uid)
	step:register()
end

teleportPair(3167, Position(33257, 31116, 8), Position(33356, 31126, 7))
teleportPair(3168, Position(33356, 31125, 7), Position(33261, 31079, 8))

local stairs = MoveEvent()
function stairs.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	if player:getStorageValue(CHILDREN.Mission05) == 1 then
		player:setStorageValue(CHILDREN.Mission05, 2)
	end
	return true
end
stairs:type("stepin")
stairs:uid(3169)
stairs:register()

-- Zalamon door (uid 3170): cross-quest gate lives in the pack file
-- (New Frontier Mission08 + Wrath of the Emperor Mission11). The bind
-- is delivered; the gate predicate is a coordinator confirm at apply
-- (foreign-quest keys are NOT guessed here).
local zalamonDoor = MoveEvent()
function zalamonDoor.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	-- GATE OWED: see README. Until confirmed, the door is inert rather
	-- than wrongly open or wrongly shut.
	return true
end
zalamonDoor:type("stepin")
zalamonDoor:uid(3170)
zalamonDoor:register()
