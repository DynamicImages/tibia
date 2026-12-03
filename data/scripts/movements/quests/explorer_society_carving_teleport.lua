-- The Explorer Society Quest: astral carving teleports (Canary adaptation).
-- Sources: Canary scripts/quests/the_explorer_society/
-- movements_carvingteleport_port_hope.lua and
-- movements_carving_teleport_liberty_bay.lua (verbatim logic).
-- Engine adaptation (our TFS 1.8): none needed — MoveEvent stepin + uid
-- binding matches our a149_singles_movements.lua convention.
-- UID mapping (ours vs Canary): Canary binds Port Hope<->Northport on
-- uids 25018/25019; OUR map carries those carvings as uids 3015 (Port Hope,
-- (32665, 32736, 6)) and 3016 (Northport, (32497, 31622, 6)) — bound here
-- as-is, no stamp needed. Destinations are Canary's (adjacent tiles, so
-- the arrival does not re-trigger the other carving): 3015 -> (32498,
-- 31622, 6); 3016 -> (32665, 32735, 6).
-- Liberty Bay<->Svargrond binds Canary uids 25020/25021, stamped by the
-- 2026-11-10 map edit: 25020 on the Liberty Bay carving (32359, 32807, 6),
-- 25021 on the Svargrond carving (32320, 31137, 6). The assignment follows
-- from Canary's destination table ([25020] -> (32320, 31137, 6), i.e. the
-- Svargrond side, so the 25020 tile is the Liberty Bay one); Canary's
-- shipped maps (canary.otbm, otservbr-custom.otbm) do not carry these
-- uids, so the assignment is inferred, not map-verified — flagged in
-- RECEIPT §6. Destinations were Canary's exact carving tiles.
-- FIX 2026-11-11 (prover probes probe_carving_pingpong.py +
-- probe_carving_1pearl.py, engine source game.cpp:2002 / creature.cpp:446):
-- landing ON the opposite carving re-triggers its step-in, because
-- teleportTo does NOT update lastPosition (only walks and login do), so
-- the arrival step-in fires with the gate still open and the player
-- ping-pongs LB<->SV until the pearls run out, then the else-branch
-- bounces them to the walk origin. Proven: 6 pearls -> 0, final DB pos
-- the walk origin, both directions; PH pair (adjacent destinations)
-- consumes exactly 1 pearl per trip. Destinations are now the adjacent
-- tiles north of each carving, like the Port Hope pair.
-- Gates: Port Hope pair needs TheAstralPortals >= 56 and QuestLine >= 56;
-- Liberty Bay pair needs TheIceMusic >= 62 and QuestLine >= 62. Both
-- consume one orichalcum pearl (5021) per trip; without the gate or the
-- pearl the player is bounced back with a poff.
local ES = Storage.Quest.U7_6.ExplorerSociety

local portHopeDestinations = {
	[3015] = Position(32498, 31622, 6), -- Port Hope carving -> Northport
	[3016] = Position(32665, 32735, 6), -- Northport carving -> Port Hope
}

local carvingTeleportPortHope = MoveEvent()
function carvingTeleportPortHope.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return
	end
	local carvingTP = portHopeDestinations[item.uid]
	if not carvingTP then
		return
	end
	if player:getStorageValue(ES.TheAstralPortals) >= 56 and player:getStorageValue(ES.QuestLine) >= 56 and player:removeItem(5021, 1) then
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:teleportTo(carvingTP)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:teleportTo(fromPosition)
	end
	return true
end

carvingTeleportPortHope:type("stepin")
for index, _ in pairs(portHopeDestinations) do
	carvingTeleportPortHope:uid(index)
end
carvingTeleportPortHope:register()

local libertyBayDestinations = {
	[25020] = Position(32320, 31136, 6), -- Liberty Bay carving -> Svargrond (adjacent, north of the SV carving)
	[25021] = Position(32359, 32806, 6), -- Svargrond carving -> Liberty Bay (adjacent, north of the LB carving)
}

local carvingTeleportLibertyBay = MoveEvent()
function carvingTeleportLibertyBay.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return
	end
	local carvingTP = libertyBayDestinations[item.uid]
	if not carvingTP then
		return
	end
	if player:getStorageValue(ES.TheIceMusic) >= 62 and player:getStorageValue(ES.QuestLine) >= 62 and player:removeItem(5021, 1) then
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		player:teleportTo(carvingTP)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:teleportTo(fromPosition)
	end
	return true
end

carvingTeleportLibertyBay:type("stepin")
for index, _ in pairs(libertyBayDestinations) do
	carvingTeleportLibertyBay:uid(index)
end
carvingTeleportLibertyBay:register()
