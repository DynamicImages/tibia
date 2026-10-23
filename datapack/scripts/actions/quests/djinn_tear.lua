-- Djinn War, Efreet mission 2: steal the Tear of Daraman.
-- Using the water basin (aid 5390) in Ashta'daramai while on the mission
-- creates the tear and advances EfreetFaction.Mission02 to 2, which is the
-- state Alesar's turn-in checks. Ported from orts2
-- (data/scripts/quests/missions/green_djinn.lua, aid 5390) with the item id
-- translated to this datapack's live id space (tear of daraman = 3233).
-- The basin exists in our map at (33109, 32530, 3) with aid 5390.
-- Wired 2026-10-22 (stamp pass 3): the setter for Mission02 = 2 existed
-- nowhere in this datapack, so the mission could be accepted but never
-- completed.

local tear = Action()

function tear.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02) ~= 1 then
		return true
	end

	Game.createItem(3233, 1, fromPosition)
	player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission02, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a tear of daraman.")
	return true
end

tear:aid(5390)
tear:register()
