-- Vampire Shield Quest: reward chests, Temple of Xayepocax (Hero Cave, Edron).
--
-- Sourced 2026-11-16 (hourly run 144): TibiaWiki spoiler
-- (tibia.fandom.com/wiki/Vampire_Shield_Quest) + OTBM tile scan of the
-- temple room (x 33186-33197, y 31680-31693, z 14) on three maps.
--   * Level 70 gate of expertise: doors (5102) aid 1070 at (33190,31684,14)
--     and (33195,31684,14) — present on live, Angelion and J.Dre maps.
--   * Reward chests BEHIND the gate, both box (2469) aid 2000:
--       west  (33189,31688,14) uid 2209, east (33195,31688,14) uid 2210.
--     Live + Angelion agree on both UIDs; J.Dre lists 5142/5141
--     (tracked-map UID reassignment; J.Dre scored 1/5287 + 0/2907 vs
--     Angelion+live in runs 141-143, so live+Angelion win).
--   * Quest box OUTSIDE the gate: (33188,31682,14) box (2469) aid 2000
--     uid 50030 — live + Angelion agree (J.Dre: 16331).
-- Rewards are MAP-DERIVED, not pack-derived: the RL map pre-fills the
-- boxes, so the contents are known exactly —
--   uid 2209 holds a dragon lance (3302); uid 2210 holds a vampire
--   shield (3434); uid 50030 holds a bag (2853) + mysterious fetish
--   (3078) + black pearl (3027) + strange symbol (3058).
-- That matches the wiki: the gated chests hold "a Vampire Shield and a
-- Dragon Lance", the outside box holds "the Strange Symbol, Black Pearl
-- and Mysterious Fetish". (The wiki does not say which gated chest holds
-- which reward; the map settles it: west = lance, east = shield.)
-- The 2026-10-22 orts2 script is RETIRED: it granted shield + lance +
-- 3 black pearls from a single invented uid 15041 chest (no such UID
-- exists on any of the three maps) and the 3 black pearls are unsourced.
-- Engine note (mateuzkl-86/src/actions.cpp, internalUseItem): a scripted
-- action that returns false does NOT fall through to the default
-- container-open — the use is refused. So the script grants the rewards
-- via addItem (tree convention, cf. demon_helmet_reward.lua) and the
-- map's pre-filled contents stay inside the boxes, unreachable; that is
-- the engine-forced shape, not a second source of rewards.
-- Storage uses the uid==storage convention, one storage per chest.

local chests = {
	[2209] = { -- west gated chest: dragon lance
		{ id = 3302, count = 1 },
	},
	[2210] = { -- east gated chest: vampire shield
		{ id = 3434, count = 1 },
	},
	[50030] = { -- quest box outside the gate
		{ id = 2853, count = 1 }, -- bag
		{ id = 3078, count = 1 }, -- mysterious fetish
		{ id = 3027, count = 1 }, -- black pearl
		{ id = 3058, count = 1 }, -- strange symbol
	},
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	local rewards = chests[uid]
	if not rewards then
		return false
	end

	if player:getStorageValue(uid) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "it's empty.")
		return true
	end

	local totalWeight = 0
	for _, reward in ipairs(rewards) do
		local itemType = ItemType(reward.id)
		if itemType:getId() == 0 then
			return false
		end
		totalWeight = totalWeight + itemType:getWeight() * reward.count
	end
	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	for _, reward in ipairs(rewards) do
		player:addItem(reward.id, reward.count)
	end
	player:setStorageValue(uid, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found some great stuffs.")
	return true
end

action:uid(2209, 2210, 50030)
action:register()
