-- Bridge item-throw handler (adapted from Canary
-- movements/teleport/item_teleports.lua + lib/tables/teleport_item_destinations.lua).
--
-- MECHANISM (Canary): a general additem handler on magic forcefields
-- (1949/1959) teleports a thrown item to a destination keyed by the
-- tile's actionid. Ours has NO general handler — only quest-specific
-- additem handlers (dough, seeds, dreamers, cake, tombs altar, overlord)
-- — so in ours an item thrown onto a forcefield goes nowhere.
--
-- BINDING (adapted to position — Canary's aids are unusable here):
-- Canary's bridge rows key on aids 50240 (level bridge) and 50241
-- (premium bridge). Full-map scan 2026-11-03: NO tile anywhere carries
-- aid 50240, 50241, or 50998. The bridge tiles are plain item 452 with
-- no aid, so this handler binds the four bridge tiles by POSITION and
-- uses Canary's DESTINATIONS verbatim: premium tiles -> (32066, 32192, 7)
-- (the premium fail position, shared with the stepin gate), level tiles
-- -> (32092, 32177, 6) (Canary's item destination for the level bridge).
-- This is the anti-smuggling half of the bridge gates: without it, a
-- player can throw items across a bridge they cannot themselves cross.
--
-- BINDING NOTE (proven 2026-11-03, PROOF-FOLLOWUP-2026-11-03.md):
-- position binding WITHOUT tileItem(true) dispatches on the moved item's
-- position in this fork (2/2 throws proven). The v1 variant WITH
-- tileItem(true) never fired from either movements/ or others/ — do NOT
-- re-add tileItem(true). An earlier header claim that tileItem(true) is
-- REQUIRED was disproven by that proof and removed here.
--
-- SCOPE: bridge tiles only. A general 1949/1959 additem handler is NOT
-- staged here: Canary's table has only 5 rows, and a general handler on
-- every forcefield tile would change quest-forcefield behavior across
-- the map. The remaining Canary rows are half-stamped on our map
-- (census 2026-11-03: aid 5630 present on (33148, 32864, 7), aid 5629
-- absent) — a general handler is a separate coordinator decision, not
-- part of this bridge file.
--
-- PROOF (2026-11-03, PROOF-FOLLOWUP-2026-11-03.md): behavior-proven 2/2
-- throws on the prover — diamond onto (32057, 32192, 7) lands at
-- (32066, 32192, 7) and onto (32091, 32175, 6) lands at (32092, 32177, 6),
-- both with MAGIC_BLUE (wire type 13). The v1 PROOF.md caveat (throw
-- ability unestablished, logic-only) is superseded by that proof.
--
-- Provenance: destinations + MAGIC_BLUE effect from Canary
-- teleport_item_destinations.lua (50240/50241 rows); position binding
-- adapted from ours' bridge tiles (no aids on our map).

local bridgeAddItem = MoveEvent()
local bridgeTiles = {
	{ position = Position(32057, 32192, 7), destination = Position(32066, 32192, 7) },
	{ position = Position(32057, 32193, 7), destination = Position(32066, 32192, 7) },
	{ position = Position(32091, 32175, 6), destination = Position(32092, 32177, 6) },
	{ position = Position(32092, 32175, 6), destination = Position(32092, 32177, 6) },
}

function bridgeAddItem.onAddItem(moveitem, tileitem, position)
	-- GROUND GUARD (2026-11-05, bridge-walk repro): the floor-press script
	-- (movements/others/tiles.lua) transforms a 452 ground to 453 on step-in,
	-- and Game::transformItem's postAddNotification fires onAddItem for the
	-- re-added ground item. Without this guard the handler moved the bridge's
	-- own ground to the fail position, voiding the tile (black tile,
	-- unwalkable). Thrown/dropped items are never the tile's ground, so skip
	-- exactly the ground item (id match; a thrown 452/453 floor piece is
	-- harmlessly left in place, a negligible anti-smuggling gap).
	local tile = Tile(position)
	local ground = tile and tile:getGround()
	if ground and moveitem:getId() == ground:getId() then
		return true
	end
	for _, bridge in ipairs(bridgeTiles) do
		if position == bridge.position then
			moveitem:moveTo(bridge.destination)
			bridge.destination:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			break
		end
	end
	return true
end
bridgeAddItem:type("additem")
bridgeAddItem:position(Position(32057, 32192, 7), Position(32057, 32193, 7), Position(32091, 32175, 6), Position(32092, 32175, 6))
bridgeAddItem:register()
