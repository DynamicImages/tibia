-- Druid Outfits Quest: blooming griffinclaw cycle (7.8 era).
-- ADAPTED from Canary data-otservbr-global/scripts/quests/druid_outfits_quest/globalevents_druid_outfits_blooming_griffinclaw.lua
-- (pin fe0f932c, read-only source; original kept in ../originals/).
-- Engine adaptation (TFS 1.8, this tree): GlobalEvent type made
-- explicit -- :type("startup") per this tree's
-- data/scripts/globalevents/#startup.lua pattern (Canary's bare
-- onStartup relies on its own default). Positions wrapped in
-- Position(). The bloom/decay logic is Canary-verbatim, including the
-- 1/7 hourly roll and the 2-6 h bloom window.
-- Item ids verified in this tree's data/items/items.xml: 5687 dry
-- griffinclaw, 5658 blooming griffinclaw. The flower tile
-- (32024, 32830, 4) EXISTS on the map and currently holds blooming
-- griffinclaw 5658 (uid 3152) -- the same plant this tree's
-- explorer_society_botanist.lua samples for
-- DruidOutfits.GriffinclawFlower (40785). The cycle below only changes
-- the plant's bloom state; it does not touch the sampling storage.
-- *** PROOF STATUS: PROVEN (residuals 2026-11-03) -- see ../PROOF.md. ***
-- The production cycle is a 1/7-per-hour probabilistic loop with a
-- 2-6 h bloom window; it was proven with a TEST-ONLY shortened
-- interval on the prover (5 s roll, 15 s window/decay) -- the
-- production interval in this file is UNCHANGED. Two independent
-- oracles (tile dump + /flowstate) observed both directions over
-- multiple cycles on two boots. Deploy-ready with the interval note.
-- PROVENANCE: adapted from Canary (modern datapack), NOT real-8.6-verified.
-- DEPLOY PATH: data/scripts/globalevents/druid_blooming_griffinclaw.lua
local flowerPosition = Position(32024, 32830, 4)

local function decayFlower(tile)
	local item = tile:getItemById(5658)
	if tile and item then
		item:transform(5687)
	end
end

local function bloom()
	-- 1/7 chance of blooming
	if math.random(7) ~= 1 then
		addEvent(bloom, 60 * 60 * 1000)
		return
	end

	local tile = Tile(flowerPosition)
	if not tile then
		return false
	end

	local item = tile:getItemById(5687)
	if item then
		item:transform(5658)
		flowerPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
	end

	local bloomHours = math.random(2, 6)
	addEvent(decayFlower, bloomHours * 60 * 60 * 1000, tile)
	addEvent(bloom, bloomHours * 60 * 60 * 1000)
end

local druidOutfit = GlobalEvent("blooming griffinclaw")

function druidOutfit.onStartup()
	bloom()
	return true
end

druidOutfit:type("startup")
druidOutfit:register()
