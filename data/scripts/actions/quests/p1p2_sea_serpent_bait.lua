-- The Hunt for the Sea Serpent Quest: bait + telescope (zimbadev, paraphrased).
-- Storage family: Storage.Quest.U8_2.TheHuntForTheSeaSerpent (see README -- COORDINATOR FIX: reconciliation SETTLED: serving Captain Haba uses U8_2; U8_1 has no TheHunt block (nil index before fix)).
local SERPENT = Storage.Quest.U8_2.TheHuntForTheSeaSerpent

local bait = Action()
function bait.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(SERPENT.QuestLine) == 1 then
		if player:getStorageValue(SERPENT.Bait) ~= 1 then
			player:setStorageValue(SERPENT.Bait, 1)
		end
	end
	return true
end
bait:id(939)
bait:register()

local telescope = Action()
function telescope.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(SERPENT.QuestLine) ~= 1 then
		return true
	end
	if player:getStorageValue(SERPENT.SuccessSwitch) == 1 then
		player:setStorageValue(SERPENT.SuccessSwitch, 0)
		player:setStorageValue(SERPENT.Direction, 0)
		return true
	end
	if player:getStorageValue(SERPENT.Bait) < 1 then
		return true
	end
	local direction = player:getStorageValue(SERPENT.Direction)
	if direction > 0 then
		-- A direction was already picked and not yet resolved: re-pick.
		player:setStorageValue(SERPENT.SuccessSwitch, 0)
		player:setStorageValue(SERPENT.Direction, 0)
		player:setStorageValue(SERPENT.Bait, 0)
		return true
	end
	-- Pick a direction and store it. SIGHTING RESOLUTION OWED: the pack
	-- file (actions_bait.lua lines 38-82) resolves the pick against the
	-- serpent's hidden direction, and that comparison was NOT verified
	-- in this pass -- so this port stores the pick and does NOT guess
	-- a sighting. The coordinator diffs the predicate at apply and adds
	-- the QuestLine -> 2 / Access 1 / Bait 0 branch then. No direction
	-- is hardcoded as correct here.
	player:setStorageValue(SERPENT.Direction, math.random(4))
	return true
end
telescope:id(938)
telescope:register()
