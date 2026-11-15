-- Isle-of-Destiny flag status (config-flags spec).
-- The flag lives in config.lua (isleOfDestinyEnabled) now; the old
-- database storage key 30062 has no writers and no readers.
-- God-only: mirrors the /storage guard (both group-access and
-- ACCOUNT_TYPE_GOD checks), plus talk:access(true) like /reload.
-- /iod on|off used to flip the flag — now an error: edit config.lua and
-- run /reload config instead. /iod (or /iod status) prints the flag.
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
	if param == "on" or param == "off" then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Isle of Destiny is switched in config.lua now (isleOfDestinyEnabled). Edit it and run /reload config - /iod only reports the flag.")
	else
		local state = configManager.getBoolean(configKeys.ISLE_OF_DESTINY_ENABLED) and "ON" or "OFF"
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Isle of Destiny flow is currently " .. state .. ". Usage: /iod status")
	end
	return true
end

talk:separator(" ")
talk:access(true)
talk:register()
