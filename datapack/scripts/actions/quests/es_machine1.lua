-- Elemental Spheres Quest: machine pair 842/843 <-> 846/847.
-- Source: canary-src @ fe0f932c (v3.6.1 pin),
--   data-otservbr-global/scripts/quests/elemental_spheres/actions_machine1.lua
--   (verbatim copy under originals/actions_machine1.lua).
-- Adaptation for TFS 1.8: NONE. Storage
-- Storage.Quest.U8_2.ElementalSpheres.MachineGemCount (41653) already
-- exists in our data/lib/core/storages.lua with the identical value.
-- PROOF STATUS (split): the toggle branches (842/843 -> 846/847 and
-- back, including the adjacent-partner transform) are prover-proven on
-- the west boss-hallway pair (33242/33243, 31831, 12) via the soils2
-- oracle (consume = ON, off-message = OFF, consume again = back ON).
-- The TELEPORT branch is CONDITIONAL (map-blocked):
-- it requires using 842/843 with target (33268|33269, 31830, 10) -- the
-- Edron machine room -- and no 842/843 item exists at the machine room
-- on our branch map (targets there are 1949 forcefield + 2111 coal
-- basins). The window must stamp the machine pair at the machine room
-- (exact tiles from the real map) and then prove the teleport branch:
-- gemCount >= 20, teleport to the vocation destination, gemCount - 20.
-- Behaviour (Canary-verbatim): using 842/843 on the machine-room target
-- with gemCount >= 20 teleports the player to the vocation destination
-- (sorcerer 33183,32197,13; druid 33331,32076,13; paladin 33265,32202,13;
-- knight 33087,32096,13) and deducts 20 gems; otherwise the used part
-- and its x-neighbour partner toggle 842/843 <-> 846/847.
local config = {
	[VOCATION.BASE_ID.SORCERER] = { x = 33183, y = 32197, z = 13 },
	[VOCATION.BASE_ID.DRUID] = { x = 33331, y = 32076, z = 13 },
	[VOCATION.BASE_ID.PALADIN] = { x = 33265, y = 32202, z = 13 },
	[VOCATION.BASE_ID.KNIGHT] = { x = 33087, y = 32096, z = 13 },
}

local elementalSpheresMachine1 = Action()
function elementalSpheresMachine1.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local destination = config[player:getVocation():getBaseId()]
	if table.contains({ 842, 843 }, item.itemid) then
		local gemCount = player:getStorageValue(Storage.Quest.U8_2.ElementalSpheres.MachineGemCount)
		if table.contains({ 33268, 33269 }, toPosition.x) and toPosition.y == 31830 and toPosition.z == 10 and gemCount >= 20 then
			player:teleportTo(destination, false)
			player:setStorageValue(Storage.Quest.U8_2.ElementalSpheres.MachineGemCount, gemCount - 20)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
		toPosition.x = toPosition.x + (item.itemid == 842 and 1 or -1)
		local tile = toPosition:getTile()
		if tile then
			local thing = tile:getItemById(item.itemid == 842 and 843 or 842)
			if thing then
				thing:transform(thing.itemid + 4)
			end
		end
		item:transform(item.itemid + 4)
	else
		toPosition.x = toPosition.x + (item.itemid == 846 and 1 or -1)
		local tile = toPosition:getTile()
		if tile then
			local thing = tile:getItemById(item.itemid == 846 and 847 or 846)
			if thing then
				thing:transform(thing.itemid - 4)
			end
		end
		item:transform(item.itemid - 4)
	end
	return true
end

elementalSpheresMachine1:id(842, 843, 846, 847)
elementalSpheresMachine1:register()
