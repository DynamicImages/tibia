-- The Exterminator Quest: Padreia's poison flask (135)
-- Source: Canary data-otservbr-global/scripts/quests/others/actions_exterminator_flask.lua
-- (retrieved 2026-11-14, not invented). Padreia grants item 135 and sets
-- Storage.Quest.U8_1.TibiaTales.TheExterminator (41478) to 1; using the
-- flask on the slime-pool tile (aid 4207, Carlin sewers (32306,31821,9) /
-- (32306,31822,9), item 622) with storage == 1 sets it to 2 and transforms
-- the flask into a vial (2874). Report back to Padreia for the reward (== 3).
-- The previous version listened on 8205 (a stone wall in this items.xml)
-- and used the unrelated PlayerStorageKeys.exterminator (600530), so the
-- quest could never complete: Padreia grants 135, never 8205, and nothing
-- ever set the turn-in storage to 2.

local action = Action()

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target and target:isItem() and target:getActionId() == 4207 then
		if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator) ~= 1 then
			return false
		end

		player:setStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator, 2)
		item:transform(2874)
		toPosition:sendMagicEffect(CONST_ME_GREEN_RINGS)
		return true
	end

	return false
end

action:id(135)
action:register()
