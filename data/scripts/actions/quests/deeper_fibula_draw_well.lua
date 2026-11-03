-- Deeper Fibula Quest: draw-well teleport (Fibula, 5.0 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/deeper_fibula/action-draw_well.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): Canary passes a bare {x, y, z}
-- table to teleportTo; this tree takes a Position, so the destination is
-- wrapped in Position(). No other change; no storage is involved.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- aid 15005 is ABSENT map-wide -- no draw-well trigger item carries it.
-- Destination tile (32172, 32439, 8) EXISTS (ladder 1948 + drawbridge
-- 5769). The handler cannot fire in game until a mapper places an item
-- with aid 15005 at the Fibula draw well. Prover proof below used a
-- prover-map-only stamp of that aid (restored at close); the staged
-- file itself is deploy-ready, the MAP placement is the open item.
-- DEPLOY PATH: data/scripts/actions/quests/deeper_fibula_draw_well.lua
local drawWell = Action()

function drawWell.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:teleportTo(Position(32172, 32439, 8))
	return true
end

drawWell:aid(15005)
drawWell:register()
