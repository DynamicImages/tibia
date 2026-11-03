-- Elemental Spheres Quest: summoning an overlord (drop remains on pedestal).
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/movements_summon_overlord.lua
--   (verbatim copy under originals/movements_summon_overlord.lua).
-- Adaptation for TFS 1.8, ONE dispatch change (required, branch-precedent):
-- Canary binds :id(pedestals) with no tileItem flag. In TFS 1.8 an
-- additem event without tileItem dispatches on the MOVED item only, so
-- dropping a corpse onto a pedestal would never fire (see the branch
-- comment on a149_ancient_tombs_helmet_altar.lua: tileItem(true) is
-- REQUIRED). This file therefore adds :tileItem(true) so dispatch
-- matches the tile's pedestal item, exactly Canary's intended trigger.
-- All pedestals, corpses, charged items, circle positions, bosses and
-- effects are Canary-verbatim, and every pedestal + all eight circle
-- positions per sphere exist on our map (knight 7738 sand + 7737 holes,
-- sorcerer 7739 rock + 7743 lava holes, paladin 7740 ice + 7741 cubes,
-- druid 7748 jungle grass + 7742 saddles).
-- PROOF STATUS: GO for all four spheres (see PROOF.md) -- summon by
-- dragging decayed remains onto the pedestal with all 8 circle items
-- charged, verified by fresh-client boss count + kill (Earth, Energy,
-- Fire, Ice); lock-blocks-2nd-summon and wrong-corpse mismatch
-- negatives proven (knight/sorc/pal/druid mismatches all clean on
-- retry; first-attempt counts were contaminated by a concurrent
-- session's summons, not by handler summons -- the dragged items were
-- never corpses, so the handler's corpse guard cannot have fired).
-- REMAINS ACQUISITION (resolved, not window-owed): no script produces
-- remains; they come from corpse DECAY, proven in-game (fresh corpse
-- ~5-9s -> remains): 8105 -> 8106 (druid), 8138 -> 8139 (knight),
-- 8136 -> 8141 (sorc), 8137 -> 8140 (paladin). So the real flow is:
-- kill a sphere elemental, wait for its corpse to decay, drag the
-- remains onto the pedestal.
-- NOTE (8140): "remains of an elemental" 8140 has no items.xml entry
-- (8139/8141/8106 do) and /i cannot create it, but it EXISTS in the
-- OTB as 8137's decay target -- proven in-game (8137 -> 8140, pal
-- summon + kill). The paladin summon is therefore GO, not conditional;
-- an items.xml entry for 8140 is optional tooling hygiene, not a
-- gameplay requirement.
-- WINDOW NOTE (binding): the boss lock is a GLOBAL storage (KnightBoss
-- 41655, SorcererBoss 41656, PaladinBoss 41657, DruidBoss 41658, all in
-- our storages.lua). A second drop while the lock is 1 is inert, and
-- the kill script resets it to 0.
local config = {
	[7738] = {
		storage = Storage.Quest.U8_2.ElementalSpheres.KnightBoss,
		corpse = 8139,
		charged = 2126,
		inactive = 0,
		boss = "energy overlord",
		effect = CONST_ME_BIGCLOUDS,
		summonPos = Position(33095, 32194, 13),
		positions = {
			Position(33094, 32189, 13),
			Position(33097, 32189, 13),
			Position(33099, 32191, 13),
			Position(33099, 32194, 13),
			Position(33097, 32196, 13),
			Position(33094, 32196, 13),
			Position(33092, 32194, 13),
			Position(33092, 32191, 13),
		},
	},
	[7739] = {
		storage = Storage.Quest.U8_2.ElementalSpheres.SorcererBoss,
		corpse = 8141,
		charged = 7745,
		inactive = 7743,
		boss = "fire overlord",
		effect = CONST_ME_FIREAREA,
		summonPos = Position(33199, 32103, 13),
		positions = {
			Position(33198, 32102, 13),
			Position(33201, 32102, 13),
			Position(33203, 32104, 13),
			Position(33203, 32107, 13),
			Position(33201, 32109, 13),
			Position(33198, 32109, 13),
			Position(33196, 32107, 13),
			Position(33196, 32104, 13),
		},
	},
	[7740] = {
		storage = Storage.Quest.U8_2.ElementalSpheres.PaladinBoss,
		corpse = 8140,
		charged = 7744,
		inactive = 7741,
		boss = "Ice Overlord",
		effect = CONST_ME_ICETORNADO,
		summonEffect = CONST_ME_ICEAREA,
		summonPos = Position(33286, 32102, 13),
		positions = {
			Position(33285, 32097, 13),
			Position(33288, 32097, 13),
			Position(33290, 32099, 13),
			Position(33290, 32102, 13),
			Position(33288, 32104, 13),
			Position(33285, 32104, 13),
			Position(33283, 32102, 13),
			Position(33283, 32099, 13),
		},
	},
	[7748] = {
		storage = Storage.Quest.U8_2.ElementalSpheres.DruidBoss,
		corpse = 8106,
		charged = 7746,
		inactive = 7742,
		boss = "Earth Overlord",
		effect = CONST_ME_BIGPLANTS,
		summonPos = Position(33347, 32208, 13),
		positions = {
			Position(33346, 32203, 13),
			Position(33349, 32203, 13),
			Position(33351, 32205, 13),
			Position(33351, 32208, 13),
			Position(33349, 32210, 13),
			Position(33346, 32210, 13),
			Position(33344, 32208, 13),
			Position(33344, 32205, 13),
		},
	},
}

local summonOverlord = MoveEvent()

function summonOverlord.onAddItem(moveitem, tileitem, position)
	local target = config[tileitem.itemid]
	if not target then
		return true
	end

	local cStorage = target.storage
	if target.corpse ~= moveitem.itemid or Game.getStorageValue(cStorage) == 1 then
		return true
	end

	for i = 1, #target.positions do
		if not Tile(target.positions[i]):getItemById(target.charged) then
			return true
		end
	end

	moveitem:remove()
	position:sendMagicEffect(target.effect)
	target.summonPos:sendMagicEffect(target.summonEffect or target.effect)
	Game.createMonster(target.boss, target.summonPos)
	Game.setStorageValue(cStorage, 1)
	return true
end

summonOverlord:type("additem")

for index, value in pairs(config) do
	summonOverlord:id(index)
end

summonOverlord:tileItem(true)
summonOverlord:register()
