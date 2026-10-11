-- The Inquisition Quest: boss kill tracking.
-- Ported from canary creaturescripts_inquisition_ungreez.lua and
-- creaturescripts_inquisition_boss.lua. This engine has no monster "spawn"
-- event to attach death scripts to map-spawned bosses, so kills are detected
-- via the player "kill" event (registered on login below).
--
-- * Ungreez (Mission 6): killer on questline 18 advances to 19 / Mission06=2.
-- * The Ruthless Seven ward bosses (Mission 7): Ushuriel, Zugurosh, Madareth,
--   Latrivan, Golgordan, Annihilon, Hellgorak. Their global storages gate the
--   Demon Forge "from <ward>" teleports (see inquisition_teleports.lua):
--   storage >= 2 opens the way out; it resets 10 minutes after the kill.

local bosses = {
	["ushuriel"] = GlobalStorageKeys.inquisitionBossUshuriel,
	["zugurosh"] = GlobalStorageKeys.inquisitionBossZugurosh,
	["madareth"] = GlobalStorageKeys.inquisitionBossMadareth,
	["latrivan"] = GlobalStorageKeys.inquisitionBossLatrivanGolgordan,
	["golgordan"] = GlobalStorageKeys.inquisitionBossLatrivanGolgordan,
	["annihilon"] = GlobalStorageKeys.inquisitionBossAnnihilon,
	["hellgorak"] = GlobalStorageKeys.inquisitionBossHellgorak,
}

local function resetBossStorage(bossStorage)
	Game.setStorageValue(bossStorage, 0)
end

local inquisitionKill = CreatureEvent("InquisitionKill")

function inquisitionKill.onKill(creature, target)
	if not target or not target:isMonster() then
		return true
	end

	local player = creature:getPlayer()
	if not player then
		return true
	end

	local targetName = target:getName():lower()

	-- Mission 6: The Demon Ungreez
	if targetName == "ungreez" then
		if player:getStorageValue(PlayerStorageKeys.inquisitionQuestline) == 18 then
			player:setStorageValue(PlayerStorageKeys.inquisitionMission06, 2)
			player:setStorageValue(PlayerStorageKeys.inquisitionQuestline, 19)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have slain Ungreez! Report back to Henricus.")
		end
		return true
	end

	-- Mission 7: ward bosses of the Ruthless Seven
	local bossStorage = bosses[targetName]
	if not bossStorage then
		return true
	end

	local newValue = 2
	if targetName == "latrivan" or targetName == "golgordan" then
		newValue = math.max(0, Game.getStorageValue(bossStorage)) + 1
	end
	Game.setStorageValue(bossStorage, newValue)

	if newValue == 2 then
		onDeathForDamagingPlayers(target, function(_, participant)
			participant:say("You now have 10 minutes to exit this room through the teleporter. It will bring you to the next room.", TALKTYPE_MONSTER_SAY)
		end)
		addEvent(resetBossStorage, 10 * 60 * 1000, bossStorage)
	end
	return true
end

inquisitionKill:type("kill")
inquisitionKill:register()

local inquisitionKillLogin = CreatureEvent("InquisitionKillLogin")

function inquisitionKillLogin.onLogin(player)
	player:registerEvent("InquisitionKill")
	return true
end

inquisitionKillLogin:type("login")
inquisitionKillLogin:register()
