-- Isle of Evil: natural worm cycle (Scutty's kennel).
-- PROBLEM (hourly run 84, diag_worm_cycle_20261113.py): the kennel's
-- map-placed stone piles never decay in this fork -- the 9195 at
-- (32576,31935,12) stayed static across 145 s of polling, so the
-- drilling worm 9196 (2 s transient) NEVER appears naturally and the
-- punish-fee mechanic (hit 9196 with the heated punisher 9201) can
-- only fire on a GM-staged worm. A runtime-created 9195 cycles exactly
-- as items.xml says (9195 -4s-> 9196 -2s-> 9194 -7s-> 9197 -2s-> 9195,
-- ~15 s loop), so the fix is startup re-creation, not an engine change.
-- FIX: on server startup, remove each map-placed kennel pile and
-- create a fresh item of the same id on the same tile, then call
-- :decay() on it. The :decay() is ESSENTIAL: Game.createItem does
-- NOT start decay (engine: only transform/move paths and explicit
-- decay() start it -- /i calls result:decay(), which is why its
-- staged 9195 cycled in run 84 while the map piles stayed static).
-- The fresh items start decay, the ~15 s cycle runs forever, and
-- 9196 appears naturally every loop. Same id per tile preserves the
-- map's intended phase distribution; no aid/uid involved (scan: all
-- nil).
-- PROOF STATUS: PROVEN 2026-11-13 19:14 EST (hourly run 85,
-- probe_worm_cycle_20261113.py 4/4, exit 0, log
-- window-staging/quest-driver-2026-11-13-run85/probe_worm_cycle-20261113-run2.log):
-- 60 s poll, full ordered cycle 9195->9196->9194->9197->9195 looping
-- ~4x on all 6 tiles; natural 9196 + natural 9197 both seen (LOOK).
-- First attempt WITHOUT :decay() proved 0/4 (run 1 log) -- the
-- :decay() call is what makes the re-created piles cycle.
-- POSITIONS: full-map scan of the prover OTBM (mapscan_item.py,
-- 2026-11-13): 9194 at (32574,31929,12), (32577,31931,12),
-- (32585,31931,12), (32579,31933,12), (32578,31936,12); 9195 at
-- (32576,31935,12). 0x9197 placed nowhere. If a tile holds no pile at
-- boot (map edited), it is skipped, never created from nothing.
-- DEPLOY PATH: data/scripts/globalevents/isle_worm_cycle.lua
-- (branch + prover tree; live deploy is window work, Isle still PARTIAL).

local KENNEL_PILES = {
	{Position(32574, 31929, 12), 9194},
	{Position(32577, 31931, 12), 9194},
	{Position(32585, 31931, 12), 9194},
	{Position(32579, 31933, 12), 9194},
	{Position(32578, 31936, 12), 9194},
	{Position(32576, 31935, 12), 9195},
}

local isleWormCycle = GlobalEvent("isle worm cycle")

function isleWormCycle.onStartup()
	local recreated = 0
	for _, pile in ipairs(KENNEL_PILES) do
		local position, itemId = pile[1], pile[2]
		local tile = Tile(position)
		if tile then
			local item = tile:getItemById(itemId)
			if item then
				item:remove()
				local fresh = Game.createItem(itemId, 1, position)
				if fresh then
					fresh:decay()
				end
				recreated = recreated + 1
			end
		end
	end
	print(string.format(">> Isle of Evil worm cycle: re-created %d/%d kennel piles (decay started)", recreated, #KENNEL_PILES))
	return true
end

isleWormCycle:type("startup")
isleWormCycle:register()
