-- Alawar's Vault Quest: Senja forcefield teleports (short path).
--
-- Ground truth (quest hourly run 75, 2026-11-13; TibiaWiki spoiler +
-- OTBM dumps of the serving map + the J.Dre real-8.6 oracle map):
--   * Entry forcefield 1949 at (32187, 31622, 8) -- north of the magic
--     walls the lever (aid 4210, run 70) removes. The map stores a
--     teledest (32107, 31567, 9) on it, but the engine NEVER fires it:
--     prover walks stand on the tile (run 70 + run 75 baseline). The
--     teledest is therefore served by this script, not the engine.
--   * Vault arrival (32107, 31567, 9): empty ice-floor tile between the
--     two reward chests (uid 9212: 3x white pearl 3026; uid 9213:
--     broadsword 3301 -- both pre-filled in the map and already served
--     by the generic aid-2000 chest handler; run 75 baseline proves the
--     grants 10/10 in-session).
--   * Return forcefield 1949 at (32107, 31566, 9) -- one tile north of
--     the arrival. The map stores teledest (32189, 31625, 4), which
--     points at NO tile (game z 4 is void in the serving map AND the
--     J.Dre oracle; game z 11 is a void-cave tile) -- a lineage data
--     error. The exit destination below is a JUDGMENT call, not a
--     retrieved fact: GAP_SOUTH (32187, 31627, 8), the walkable approach
--     tile south of the magic walls (run 70's GAP_SOUTH, proven
--     walkable). TibiaWiki: "enter the Magic Forcefield to get
--     teleported outside (onto the Senja Castle)" -- outside the vault,
--     at the castle, is what GAP_SOUTH is.
--   * The 7034 doors aid 4502 (Key 4502, long path via Folda) are NOT
--     handled here: they sit in a frozen-wall line at y31568 with a wall
--     column at x32110 (run 75 baseline proves the wall holds) and are
--     engine locked doors. The long path (Folda: Key 4503/4501, Dark
--     Helmet room chest incl. Key 4502) is a separate, unbuilt scope.
--
-- Binding is by POSITION (the forcefields carry no aid/uid -- same as
-- the New Frontier snake teleport). No gate: the map geometry gates the
-- entry (walls + door) and the return is inside the vault. Ground
-- check + bounce follows the Dreamer precedent (teleportOrBounce).
-- Monsters stepping on either tile are ignored (getPlayer guard).

local ENTRY_TILE = Position(32187, 31622, 8)
local VAULT_ARRIVE = Position(32107, 31567, 9)
local RETURN_TILE = Position(32107, 31566, 9)
local EXIT_TILE = Position(32187, 31627, 8)

local function teleportOrBounce(player, destination, fromPosition)
	local tile = Tile(destination)
	if tile and tile:getGround() then
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
	else
		player:teleportTo(fromPosition)
	end
end

local entryTeleport = MoveEvent()
function entryTeleport.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	teleportOrBounce(player, VAULT_ARRIVE, fromPosition)
	return true
end
entryTeleport:type("stepin")
entryTeleport:position(ENTRY_TILE)
entryTeleport:register()

local returnTeleport = MoveEvent()
function returnTeleport.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	teleportOrBounce(player, EXIT_TILE, fromPosition)
	return true
end
returnTeleport:type("stepin")
returnTeleport:position(RETURN_TILE)
returnTeleport:register()
