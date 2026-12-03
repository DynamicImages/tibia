-- A149 B5 (supporting) — Svargrond Arena trophy switches
-- Glowing switches (item 10145) with uids 23201-23203 in the reward
-- rooms east of the pits: 23201 = Greenhorn row (y31065), 23202 =
-- Scrapper row (y31058), 23203 = Warlord row (y31051). Map-verified
-- run 155 (map 2f4b9911). Canary's trophy uids are 3264/3265/3266 —
-- ABSENT from our map; the fork keeps its own uids.
-- onUse, NOT stepin: the switch tiles carry NO ground item (just the
-- switch), so a player uses the switch from the adjacent tile rather
-- than standing on it. Trophy table verbatim from Canary's lib
-- (ARENA_TROPHY) — incl. the Greenhorn description missing its
-- trailing period. Goblets on the fork: 5807 bronze / 5806 silver /
-- 5805 golden (items.xml). Already-taken: "It is empty." (the
-- quests.lua convention — a silent use is indistinguishable from a
-- broken switch).
-- Companion files: a149_svargrond_arena.lua (pits), quests.lua
-- (the 15 reward chests, aids 26300/27300/28300).

local TROPHY = {
	[23201] = {
		trophy = 5807,
		trophyStorage = Storage.Quest.U8_0.BarbarianArena.TrophyGreenhorn,
		desc = "It is given to the courageous victor of the barbarian arena in greenhorn difficulty. Awarded to %s",
	},
	[23202] = {
		trophy = 5806,
		trophyStorage = Storage.Quest.U8_0.BarbarianArena.TrophyScrapper,
		desc = "It is given to the courageous victor of the barbarian arena in scrapper difficulty. Awarded to %s.",
	},
	[23203] = {
		trophy = 5805,
		trophyStorage = Storage.Quest.U8_0.BarbarianArena.TrophyWarlord,
		desc = "It is given to the courageous victor of the barbarian arena in warlord difficulty. Awarded to %s.",
	},
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local trophy = TROPHY[item:getUniqueId()]
	if not trophy then
		return false
	end

	if player:getStorageValue(trophy.trophyStorage) == 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local rewardPosition = item:getPosition()
	rewardPosition.y = rewardPosition.y - 1

	local rewardItem = Game.createItem(trophy.trophy, 1, rewardPosition)
	if rewardItem then
		-- v24 (run 155): Item:setDescription does not exist in this
		-- engine (luaitem.cpp registers only setAttribute) — the
		-- call errored, aborting the script before the storage set,
		-- so the goblet appeared on the tile but Trophy* stayed -1.
		-- The description goes through setAttribute instead (the
		-- clay_lump / skinning / hireling pattern).
		rewardItem:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, string.format(trophy.desc, player:getName()))
	end

	player:setStorageValue(trophy.trophyStorage, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	return true
end

action:uid(23201, 23202, 23203)
action:register()
