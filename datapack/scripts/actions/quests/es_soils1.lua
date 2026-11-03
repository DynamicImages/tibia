-- Elemental Spheres Quest: charging the sphere circles (use soil on target).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_soils1.lua
--   (verbatim copy under originals/actions_soils1.lua).
-- Adaptation for TFS 1.8: NONE. No storage used. All ids verified against
-- our data/items/items.xml (940 natural soil, 941 glimmering soil,
-- 944 iced soil, 945 energy soil; targets 7742 dead man's saddle,
-- 7743 inactive lava hole, 7741 ice cube, 7737 hole; results 7746,
-- 7745 lavahole, 7744 ice statue, 2126 energy field).
-- PROOF STATUS: prover-proven in all four spheres -- every target type
-- exists at the exact Canary circle positions on our map (knight 7737
-- holes, sorcerer 7743 lava holes, paladin 7741 ice cubes, druid 7742
-- saddles), each transform/create verified in-game, plus the
-- wrong-target negative (no transform, no consume).
-- NOTE: transformed/created items decay (Canary-verbatim target:decay()
-- / newItem:decay()). That decay is the real quest's 1m40s pressure:
-- the eight charges must be completed and the corpse thrown before
-- they vanish. Decay timing itself was not measured in-session.
local config = {
	[940] = { targetId = 7742, transformId = 7746, effect = CONST_ME_BIGPLANTS },
	[941] = { targetId = 7743, transformId = 7745 },
	[944] = { targetId = 7741, transformId = 7744, effect = CONST_ME_ICEATTACK },
	[945] = { targetId = 7737, createId = 2126 },
}

local elementalSpheresSouls1 = Action()

function elementalSpheresSouls1.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local soil = config[item.itemid]
	if not soil then
		return true
	end

	if soil.targetId ~= target.itemid then
		return true
	end

	if soil.transformId then
		target:transform(soil.transformId)
		target:decay()
	elseif soil.createId then
		local newItem = Game.createItem(soil.createId, 1, toPosition)
		if newItem then
			newItem:decay()
		end
	end

	if soil.effect then
		toPosition:sendMagicEffect(soil.effect)
	end

	item:transform(item.itemid, item.type - 1)
	return true
end

for itemId, itemInfo in pairs(config) do
	elementalSpheresSouls1:id(itemId)
end

elementalSpheresSouls1:register()
