-- The Ice Islands Quest (8.0) - Awaken Yakchal
-- Use frozen starlight (3249) on sarcophagus for the Yakchal boss fight
-- 24-hour global cooldown

local creatureNames = { "Ice Golem", "Ice Witch", "Crystal Spider", "Frost Dragon" }

local function summonMonster(name, position)
	Game.createMonster(name, position, false, true)
	position:sendMagicEffect(CONST_ME_TELEPORT)
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local sarcophagus = { x = 32205, y = 31002, z = 14 }
	if toPosition.x == sarcophagus.x and toPosition.y == sarcophagus.y and toPosition.z == sarcophagus.z
	and target:getId() == 7362 and item:getId() == 3249 then
		if getGlobalStorageValue(GlobalStorageKeys.Yakchal) < os.time() then
			setGlobalStorageValue(GlobalStorageKeys.Yakchal, os.time() + 24 * 60 * 60)
			if math.random(2) == 2 then
				player:say("You have awoken the icewitch Yakchal from her slumber! She seems not amused...", TALKTYPE_MONSTER_SAY)
			else
				player:say("The frozen starlight shattered, but you have awoken the icewitch Yakchal from her slumber! She seems not amused...", TALKTYPE_MONSTER_SAY)
				item:remove(1)
			end
			Game.createMonster("Yakchal", toPosition, false, true)
			toPosition:sendMagicEffect(CONST_ME_TELEPORT)
			for i = 1, 4 do
				for k = 1, 70 do
					local pos = Position(math.random(32193, 32215), math.random(30985, 31014), 14)
					if math.random(i + 1) == 1 then
						addEvent(summonMonster, (i - 1) * 10 * 1000, creatureNames[i], pos)
					end
				end
			end
		else
			player:say("Yakchal has already been awakened today. You should try again tomorrow.", TALKTYPE_MONSTER_SAY)
		end
	end
	return true
end

action:id(3249)
action:register()
