-- Wrath of the Emperor Quest (8.6) - Mission 09: Sleeping dragon mixture
-- Use mixture (11372, given by Zizzle with Mission09 = 1) to drink the
-- interdimensional potion.
--
-- KEY-RECONCILIATION 2026-11-03: the old file set
-- PlayerStorageKeys.WrathoftheEmperor.Mission09 = 1 — a key Zizzle
-- already sets (crystalserver/quests/zizzle.lua) at the same moment the
-- mixture is handed over, so the use was a semantic no-op, while the key
-- the serving Sleeping Dragon actually reads,
-- Storage.Quest.U8_6.WrathOfTheEmperor.InterdimensionalPotion (43021),
-- had NO writer anywhere in the tree and its password branch
-- (a_sleeping_dragon.lua, "SOLOSARASATIQUARIUM") could never fire.
-- Orts2's mixture action (the_sleeping_dragon_mixture) sets exactly
-- InterdimensionalPotion = 1 and removes the item; this file keeps the
-- fork's item id (11372, the item Zizzle gives) and adopts orts2's
-- target key on the serving U8_6 family.

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.InterdimensionalPotion) == 1 then
		return true
	end

	player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.InterdimensionalPotion, 1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	item:remove(1)
	return true
end

action:id(11372)
action:register()
