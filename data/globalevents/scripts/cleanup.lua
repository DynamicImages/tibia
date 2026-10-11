-- Periodic map cleanup (every 60 minutes)
-- Removes decayed items, old corpses, and other cleanable map clutter.
function onThink(interval)
	cleanMap()
	Game.broadcastMessage("Map cleaned.", MESSAGE_STATUS_DEFAULT)
	return true
end
