-- Isle-of-Destiny flag toggle (spec oracle-iod-flag-spec.md §3.3).
-- God-only: mirrors the /storage guard (both group-access and
-- ACCOUNT_TYPE_GOD checks), plus talk:access(true) like /reload.
-- Default OFF: an unset key reads -1, which reports OFF, never ON.
local talk = TalkAction("/iod")

function talk.onSay(player, words, param)
	-- God-only: mirror the /storage guard (data/scripts/talkactions/god/player/storage.lua):
	if not player:getGroup():getAccess() then
		return true
	end
	if player:getAccountType() < ACCOUNT_TYPE_GOD then
		return false
	end
	param = param:lower()
	if param == "on" then
		setGlobalStorageValue(GlobalStorageKeys.isleOfDestinyEnabled, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Isle of Destiny flow ENABLED. The Oracle now sends players to the Island of Destiny.")
	elseif param == "off" then
		setGlobalStorageValue(GlobalStorageKeys.isleOfDestinyEnabled, 0)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Isle of Destiny flow DISABLED. The Oracle now uses the classic town + vocation flow.")
	else
		local state = getGlobalStorageValue(GlobalStorageKeys.isleOfDestinyEnabled) == 1 and "ON" or "OFF"
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Isle of Destiny flow is currently " .. state .. ". Usage: /iod on|off")
	end
	return true
end

talk:separator(" ")
talk:access(true)
talk:register()
