-- Periodic world save (every 30 minutes)
-- Lightweight: saves game state without warnings, shutdown, or map cleaning.
-- The daily 09:55 server save handles shutdown/cleanup separately.
function onThink(interval)
	saveServer()
	Game.broadcastMessage("World saved.", MESSAGE_STATUS_DEFAULT)
	return true
end
