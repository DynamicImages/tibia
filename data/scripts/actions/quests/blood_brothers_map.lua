-- Blood Brothers Quest Mission 04 (The Dark Lands): Julius' map marking.
-- Datum 2026-12-15: BR wiki rev445752 Mapa coords (8 points) agree within
-- 2 tiles with EN TibiaWiki Mapper links (decoded x=hi*256+lo) for all 8
-- spots; castle entrance = point 8. Julius NPC (crystal) grants item 8200,
-- requires castle + >=5 marks (predicate fixed in julius.lua), exp bonus
-- 2500/5000/7500 for 6/7/8 marks (EN wiki + BR 7500-for-8).
-- Radius: no era witness (0 action scripts in era packs); Chebyshev <=3
-- CANDIDATE, covers both wiki coord sets. Per-spot bitmask storage
-- MapMarksMask=600274 CANDIDATE-ID (serving assignment); MapMarks stays
-- the count Julius reads, MapMarks_CastleEntrance the castle flag.
local BB = Storage.Quest.U8_4.BloodBrothers
local spots = {
	{ name = "burning trees", pos = Position(32883, 31499, 7) },
	{ name = "haunted ruin", pos = Position(32913, 31493, 7) },
	{ name = "lonely grave", pos = Position(32903, 31469, 7) },
	{ name = "bone circle", pos = Position(32942, 31494, 7) },
	{ name = "bottomless pit", pos = Position(32950, 31520, 7) },
	{ name = "old shrine", pos = Position(32932, 31563, 4) },
	{ name = "castle garden", pos = Position(32963, 31497, 6) },
	{ name = "castle entrance", pos = Position(32953, 31487, 6), castle = true },
}

local juliusMap = Action()
function juliusMap.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(BB.Mission04) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't know how to use this yet.")
		return true
	end
	local p = player:getPosition()
	for i, spot in ipairs(spots) do
		if p.z == spot.pos.z and math.abs(p.x - spot.pos.x) <= 3
			and math.abs(p.y - spot.pos.y) <= 3 then
			local mask = math.max(player:getStorageValue(BB.MapMarksMask), 0)
			local bit = 1 << (i - 1) -- integer: float mask is dropped by setStorageValue isInteger check
			if mask & bit ~= 0 then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
					"You have already marked this spot on Julius' map.")
				return true
			end
			mask = mask + bit
			player:setStorageValue(BB.MapMarksMask, mask)
			local marks = 0
			for b = 0, 7 do
				if (mask >> b) & 1 == 1 then marks = marks + 1 end
			end
			player:setStorageValue(BB.MapMarks, marks)
			if spot.castle then
				player:setStorageValue(BB.MapMarks_CastleEntrance, 1)
			end
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
				"You marked the " .. spot.name .. " on Julius' map. (" .. marks .. "/8)")
			return true
		end
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
		"There is nothing remarkable here to mark on Julius' map.")
	return true
end
juliusMap:id(8200)
juliusMap:register()
