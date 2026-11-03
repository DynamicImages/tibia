-- Giant Smithhammer Quest: lever (7.24 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/giant_smithhammer/lever.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): Canary passes a bare {x, y, z}
-- table to Tile()/Game.createItem; this tree takes a Position, so both
-- are wrapped in Position(). Item ids verified in this tree's
-- data/items/items.xml: 2772/2773 switch, 389 stalagmites. No storage.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- MAP STATUS (2026-11-03 OTBM scan of branch data/world/World.otbm):
-- uid 30024 is ABSENT map-wide -- no lever item carries it. Target tile
-- (32780, 32231, 8) EXISTS and holds stalagmites 389, so the OFF->ON
-- branch (remove 389) and the ON->OFF branch (recreate 389) are both
-- exercisable once a lever is placed. Prover proof used a prover-map-only
-- stamp (switch 2772 + uid 30024, restored at close); the staged file
-- is deploy-ready, the MAP placement is the open item.
-- DEPLOY PATH: data/scripts/actions/quests/giant_smithhammer_lever.lua
local lever = Action()

function lever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local position = Position(32780, 32231, 8)
	local tile = Tile(position)

	if item.itemid == 2772 and tile:getItemById(389) then
		tile:getItemById(389):remove()
		item:transform(2773)
	elseif item.itemid == 2773 and not tile:getItemById(389) then
		Game.createItem(389, 1, position)
		item:transform(2772)
	end
	return true
end

lever:uid(30024)
lever:register()
