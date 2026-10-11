-- RevScript conversion (mechanical) of data/actions/scripts/quests/elvenbane_quest.lua.
-- Bodies unchanged except the Item accessor fix
-- (item.uid -> item:getUniqueId() etc.) and function prefix.
-- The original XML registration is left in place.

local elvenbaneQuest = Action()

-- Elvenbane Quest (Ab'Dendriel)
-- Registered on uniqueids 8058-8061 (the dedicated 7.4 "main/quest.lua"
-- "-- Elvenbane --" chest uids; storage key == chest uid, classic convention).
--
-- Rewards (given directly to the player, four separate one-shot chests):
--   8058: morning star (2394) x1
--   8059: dwarven shield (2525) x1
--   8060: vial of mana fluid (2006, fluid type 7) x1
--         (the 7.4 doPlayerAddItem(cid, 2006, 7) gives ONE vial with fluid
--         subtype 7 = mana; same semantics as Player:addItem(2006, 7) in TFS 1.x)
--   8061: bag (1987) containing 100 gold coins (2148), 2 small diamonds (2145),
--         a spellbook (2175) and a blank rune (2260)
--
-- All reward item ids are byte-identical between the 7.4 reference
-- (Cf* constants in data/lib/050-function.lua) and this 8.6 items.xml --
-- no id remap was needed.
--
-- Capacity checks: the 7.4 original used hardcoded oz numbers (54/55/2/78).
-- 54 and 55 still match this datapack exactly; 2 and 78 were computed against
-- 7.4 weights (spellbook was 58 oz there, 18 oz here; 7 vials were under-
-- counted). The check is therefore computed dynamically from ItemType
-- weights, same pattern as behemoth_quest.lua.
--
-- MAP NOTE (2026-10-09): config.lua loads the small custom test map
-- data/world/world.otbm (x 722-1285, y 791-1344) -- Ab'Dendriel does not
-- exist in it, and OTBM scans of the loaded map AND of the 92MB real
-- data/world/World.otbm found zero items with uids 8058-8061, so this
-- action is registered and dormant for now.
--
-- REAL COORDINATES (from the 7.4 reference map
-- research-inputs/extracted-7.4/.../data/world/world.otbm, OTBM scan
-- 2026-10-09 -- not invented):
--   uid 8058 (morning star):  (32588, 31644, 3), item 1717 (chest of drawers), aid 8000
--   uid 8059 (dwarven shield):(32588, 31645, 3), item 1717 (chest of drawers), aid 8000
--   uid 8060 (mana fluid):    (32590, 31647, 3), item 1747 (chest),           aid 8000
--   uid 8061 (treasure bag):  (32591, 31647, 3), item 1747 (chest),           aid 8000
-- When the Ab'Dendriel area is mapped, place these four chests at the
-- coordinates above and the quest becomes playable with no script changes.

local FLUID_MANA = 7

local chests = {
	[8058] = {
		storage = PlayerStorageKeys.elvenbaneMorningStar,
		items = {{id = 2394, count = 1}}, -- morning star
		message = "You have found a morning star.",
	},
	[8059] = {
		storage = PlayerStorageKeys.elvenbaneDwarvenShield,
		items = {{id = 2525, count = 1}}, -- dwarven shield
		message = "You have found a dwarven shield.",
	},
	[8060] = {
		storage = PlayerStorageKeys.elvenbaneManaFluid,
		items = {{id = 2006, count = FLUID_MANA}}, -- one vial of mana fluid (count = fluid subtype)
		message = "You have found a mana fluid.",
	},
	[8061] = {
		storage = PlayerStorageKeys.elvenbaneTreasureBag,
		container = 1987, -- bag
		contents = {
			{id = 2148, count = 100}, -- gold coins
			{id = 2145, count = 2},   -- small diamonds
			{id = 2175, count = 1},   -- spellbook
			{id = 2260, count = 1},   -- blank rune
		},
		message = "You have found a bag.",
	},
}

local function itemWeight(id, count)
	local itemType = ItemType(id)
	local weight = itemType:getWeight()
	if itemType:isStackable() then
		weight = weight * count
	end
	return weight
end

function elvenbaneQuest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local chest = chests[item:getUniqueId()]
	if not chest then
		return false
	end

	if player:getStorageValue(chest.storage) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	-- dynamic capacity check from ItemType weights (see header note)
	local totalWeight = 0
	if chest.container then
		totalWeight = totalWeight + itemWeight(chest.container, 1)
		for _, content in ipairs(chest.contents) do
			totalWeight = totalWeight + itemWeight(content.id, content.count)
		end
	else
		for _, reward in ipairs(chest.items) do
			totalWeight = totalWeight + itemWeight(reward.id, reward.count)
		end
	end

	if player:getFreeCapacity() < totalWeight then
		player:sendCancelMessage(RETURNVALUE_NOTENOUGHCAPACITY)
		return true
	end

	if chest.container then
		local bag = player:addItem(chest.container, 1)
		if not bag then
			return false
		end
		for _, content in ipairs(chest.contents) do
			bag:addItem(content.id, content.count)
		end
	else
		for _, reward in ipairs(chest.items) do
			if not player:addItem(reward.id, reward.count) then
				return false
			end
		end
	end

	player:setStorageValue(chest.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, chest.message)
	return true
end

elvenbaneQuest:uid(8058, 8059, 8060, 8061)
elvenbaneQuest:register()
