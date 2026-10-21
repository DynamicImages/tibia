-- In Service of Yalahar Quest (8.4) - Gate mechanisms
-- UIDs 3091-3102: quarter gates (require questline progress)
-- UIDs 1018-1019: direct teleports (mechanisms 8618 at (32775,31118,7) and
-- (32778,31118,7); verified by describe_tile 2026-10-21 — a research pass
-- briefly misidentified these as 9235/9236, reverted same day)

local mechanisms = {
	[3091] = { pos = { x = 32744, y = 31161, z = 5 }, value = 21 }, -- Alchemist
	[3092] = { pos = { x = 32744, y = 31164, z = 5 }, value = 21 },
	[3093] = { pos = { x = 32833, y = 31269, z = 5 }, value = 24 }, -- Trade
	[3094] = { pos = { x = 32833, y = 31266, z = 5 }, value = 24 },
	[3095] = { pos = { x = 32729, y = 31200, z = 5 }, value = 29 }, -- Arena
	[3096] = { pos = { x = 32734, y = 31200, z = 5 }, value = 29 },
	[3097] = { pos = { x = 32776, y = 31141, z = 5 }, value = 35 }, -- Cemetery
	[3098] = { pos = { x = 32776, y = 31145, z = 5 }, value = 35 },
	[3099] = { pos = { x = 32874, y = 31202, z = 5 }, value = 41 }, -- Sunken
	[3100] = { pos = { x = 32869, y = 31202, z = 5 }, value = 41 },
	[3101] = { pos = { x = 32856, y = 31251, z = 5 }, value = 45 }, -- Factory
	[3102] = { pos = { x = 32854, y = 31248, z = 5 }, value = 45 },
}

local mechanisms2 = {
	[1018] = { pos = { x = 32773, y = 31116, z = 7 } },
	[1019] = { pos = { x = 32780, y = 31115, z = 7 } },
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	if mechanisms[uid] then
		if player:getStorageValue(PlayerStorageKeys.InServiceofYalahar.Questline) >= mechanisms[uid].value then
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			local dest = mechanisms[uid].pos
			player:teleportTo(Position(dest.x, dest.y, dest.z))
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The gate mechanism won't move. You probably have to find a way around until you figure out how to operate the gate.")
		end
	elseif mechanisms2[uid] then
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		local dest = mechanisms2[uid].pos
		player:teleportTo(Position(dest.x, dest.y, dest.z))
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end

action:uid(1018, 1019, 3091, 3092, 3093, 3094, 3095, 3096, 3097, 3098, 3099, 3100, 3101, 3102)
action:register()
