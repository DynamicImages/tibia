-- A149 B4 — Teleport singles grouped with the POI/Dreamer set
-- Aids: 2091 (Nightmare Isle world-board teleport), 12585 (Shattered Isles sacrifice)
-- These two are the worker's grouping choice ("floaters"): teleport/stepin
-- singles that sit naturally with B4's teleport-heavy set. Moving them to
-- B6 changes no script content.
-- Sources (mechanism only):
--   * research-inputs/orts2 data/scripts/movements/teleports/nightmare_isle.lua
--   * research-inputs/crystalserver-zimbadev data-global/scripts/quests/the_shattered_isles_quest/movement_teleport.lua
-- 2091 notes:
--   * Fork keys (verified): Storage.WorldBoard.NightmareIsle.DarashiaNorth
--     = 600387, DarashiaWest = 600388. Orts2's darashiaNorthWest is mapped
--     to DarashiaWest (closest fork name) — FLAGGED mapping assumption.
--   * NAMESPACE DEVIATION: orts2 reads these as GLOBAL storages; the fork
--     places WorldBoard under the top-level Storage (player) table, so this
--     port reads player storage. If the world-board setters prove to be
--     global, switch to Game.getStorageValue — one-line change.
--   * DEAD ENTRY (ported as-is, flagged): the table's third entry reuses
--     DarashiaWest, so the first match always wins and the third entry
--     (33255, 32678, 7) is unreachable. Do NOT silently "fix" it.
--   * All three destinations read as empty tile nodes on the 2026-10-26
--     live map (LANDING OPEN); the teleport itself is faithful and
--     unconditional per orts2 (no bounce — no match means no-op).
-- 12585 notes:
--   * CRYSTAL BUG, NOT PORTED: crystal computes completedSacrifice but
--     never uses it — its fail branch tests `if not sacrifices` (always
--     false, the table is non-nil), so the fail branch is unreachable and
--     it always takes the success path. This port implements the INTENDED
--     check-or-fail mechanism and flags the discrepancy.
--   * Sacrifice tiles: 3723 at (31918, 32598, 10) top-left, 3725 at
--     (31918, 32599, 10) bottom-left, 3732 at (31920, 32598, 10)
--     top-right, 3728 at (31920, 32599, 10) bottom-right. Success requires
--     all four present. On the live map all four tiles hold ONLY coal
--     basin 2114 each — NO mushrooms — so the ported handler takes the
--     fail branch until a mapper places the four mushrooms (MAP-PLACEMENT
--     OWED). Success removes 2114 from the four tiles.
--   * Crystal checks stackpos 0/1; this port uses getItemById (no stackpos).
-- One MoveEvent per aid.

-- 2091: Nightmare Isle world-board teleport. First storage >= 1 wins.
local nightmareIsleBoards = {
	{ key = Storage.WorldBoard.NightmareIsle.DarashiaWest, destination = Position(33032, 32400, 7) },
	{ key = Storage.WorldBoard.NightmareIsle.DarashiaNorth, destination = Position(33215, 32273, 7) },
	{ key = Storage.WorldBoard.NightmareIsle.DarashiaWest, destination = Position(33255, 32678, 7) }, -- DEAD: same key as entry 1
}
local nightmareIsle2091 = MoveEvent()
function nightmareIsle2091.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	for _, entry in ipairs(nightmareIsleBoards) do
		if player:getStorageValue(entry.key) >= 1 then
			player:teleportTo(entry.destination)
			entry.destination:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	return true
end
nightmareIsle2091:aid(2091)
nightmareIsle2091:register()

-- 12585: Shattered Isles sacrifice. All four mushrooms present -> success
-- (remove the four coal basins, teleport + HITBYFIRE at both ends);
-- otherwise fail (teleport + ENERGYHIT at both ends).
local shatteredSacrificeTiles = {
	{ itemId = 3723, position = Position(31918, 32598, 10) },
	{ itemId = 3725, position = Position(31918, 32599, 10) },
	{ itemId = 3732, position = Position(31920, 32598, 10) },
	{ itemId = 3728, position = Position(31920, 32599, 10) },
}
local shatteredSacrifice12585 = MoveEvent()
function shatteredSacrifice12585.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local complete = true
	for _, entry in ipairs(shatteredSacrificeTiles) do
		local tile = Tile(entry.position)
		if not tile or not tile:getItemById(entry.itemId) then
			complete = false
			break
		end
	end
	if complete then
		for _, entry in ipairs(shatteredSacrificeTiles) do
			local tile = Tile(entry.position)
			local basin = tile and tile:getItemById(2114)
			if basin then
				basin:remove()
			end
		end
		local destination = Position(31916, 32607, 10)
		position:sendMagicEffect(CONST_ME_HITBYFIRE)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_HITBYFIRE)
	else
		local destination = Position(31919, 32596, 10)
		position:sendMagicEffect(CONST_ME_ENERGYHIT)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_ENERGYHIT)
	end
	return true
end
shatteredSacrifice12585:aid(12585)
shatteredSacrifice12585:register()
