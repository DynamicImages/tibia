-- An Uneasy Alliance Quest (8.54) - Mission 2: destroy the scrying device
-- AUTHORED setter per decision TIER2-WAVEB-DECISIONS-2026-10-24.md §7. Bound to
-- the tower-top crystal ball, item 10186 ("crystal ball" in our items.xml).
--
-- Tower-top room/object VERIFIED on our local map (trusted parser, not invented):
-- tile (33155, 31297, 3) in the Dragonblaze Mountains holds item 10186 alongside
-- stone (1897). Curos's assignment text places the tower "in the Dragonblaze
-- Mountains north of here", and the spoiler attests the tower top holds "a Crystal
-- Ball. Destroy the Crystal Ball by using it, to complete your task".
--
-- Behaviour: a player at AnUneasyAlliance.Questline == 3 who uses the ball destroys
-- it (remove + puff) and advances to Questline 4, matching Curos's Questline 4
-- branch ("Finally, our enemy's vision is obscured"). Any other player using the
-- ball does nothing and the ball stays intact — the setter never fires outside
-- the chain, and nothing is destroyed for players who never started it.
-- Constants are ours-native (42551, Storage.Quest.U8_54.AnUneasyAlliance).

local action = Action()

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_54.AnUneasyAlliance.Questline) == 3 then
		player:setStorageValue(Storage.Quest.U8_54.AnUneasyAlliance.Questline, 4)
		toPosition:sendMagicEffect(CONST_ME_POFF)
		item:remove()
	end
	return true
end

action:id(10186)
action:register()
