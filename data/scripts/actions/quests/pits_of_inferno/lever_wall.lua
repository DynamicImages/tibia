-- DORMANT 2026-12-13 (quest_lint fixes): registration commented out, file kept.
-- No map item carries this binding; re-register only with a grounded map stamp.
-- The Pits of Inferno Quest: the 14 wall levers inside the nightmare-knight maze.
-- Registered on actionids 51905, 51908, 51909, 51910, 51911, 51912, 51913,
-- 51914, 51915, 51916, 51917, 51918, 51919, 51920 (the 7.4 Full Global
-- "alavanca2..alavanca15, alavancaL" scripts, consolidated into one).
--
-- Lever 51905 (alavancaL) also removes the two blocking stones at
-- (32851,32333,12) and (32852,32333,12) when pulled.
--
-- Deviation from the 7.4 reference: the original only flipped the lever when
-- the wall tile held an item of id 1946 (a lever id, never a real wall), so
-- the condition could never be true. The ported version performs the obvious
-- simple lever toggle (1945 <-> 1946) instead.
--
-- MAP NOTE (2026-10-11): world.otbm is the real 8.6 map since 2026-10-09. the POI maze does not exist in it. These
-- levers are registered and dormant; no coordinates were invented.

local LEVER = 1945
local LEVER_PULLED = 1946

local wallLevers = {
	[51905] = {
		stones = {Position(32851, 32333, 12), Position(32852, 32333, 12)},
	},
	[51908] = {}, [51909] = {}, [51910] = {}, [51911] = {}, [51912] = {},
	[51913] = {}, [51914] = {}, [51915] = {}, [51916] = {}, [51917] = {},
	[51918] = {}, [51919] = {}, [51920] = {},
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local config = wallLevers[item:getActionId()]
	if not config then
		return false
	end

	if item:getId() == LEVER then
		if config.stones then
			for _, pos in ipairs(config.stones) do
				local tile = Tile(pos)
				if tile then
					local stone = tile:getTopDownItem()
					if stone then
						stone:remove()
					end
				end
			end
		end
		item:transform(LEVER_PULLED)
	elseif item:getId() == LEVER_PULLED then
		item:transform(LEVER)
	else
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

--action:aid(51905, 51908, 51909, 51910, 51911, 51912, 51913, 51914, 51915, 51916, 51917, 51918, 51919, 51920)
--action:register()
