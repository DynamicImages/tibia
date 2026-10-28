-- Ancient Tombs: Vashresamun instrument sequence (aid 12105).
-- Instruments (fork ids, same names as the pack's): drum 3255,
-- panpipes 3261, lute 3258, lyre 3260, cornucopia 3257. The door is
-- closed door 1660 at (33184, 32665, 15), shadowed from the generic
-- quest-door handler by this same aid binding. Other aid-12105
-- instruments on the tiles (simple fanfare 3256, horn of sundering
-- 3259, wooden flute 3262) fall in the wrong-instrument branch.
-- Progress lives in fork Storage.Quest.U7_4.TheAncientTombs.
-- VashresamunInstruments (0..5). A correct next instrument advances
-- with a blue sound effect; a wrong instrument resets progress to 0
-- with a message and a groundshaker hit (the pack's wrong-play
-- penalty). At progress 5 the door opens (1660 -> 1661); before that
-- it answers that the instruments must be played in order first.
-- Deviation from the pack noted: the pack's out-of-order branch jumps
-- progress straight to 5; this port follows the sketch's strict
-- sequence (wrong resets) instead.
local TOMBS = Storage.Quest.U7_4.TheAncientTombs
local SEQUENCE = { 3255, 3261, 3258, 3260, 3257 }
local DOOR_CLOSED = 1660
local DOOR_OPEN = 1661

local instruments = Action()
function instruments.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local progress = player:getStorageValue(TOMBS.VashresamunInstruments)
	if progress < 0 then
		progress = 0
	end
	if item:getId() == DOOR_CLOSED or item:getId() == DOOR_OPEN then
		if progress >= 5 then
			if item:getId() == DOOR_CLOSED then
				item:transform(DOOR_OPEN)
			end
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
				"You first must play the instruments in correct order to get the access!")
		end
		return true
	end
	local expected = SEQUENCE[progress + 1]
	if expected and item:getId() == expected then
		progress = progress + 1
		player:setStorageValue(TOMBS.VashresamunInstruments, progress)
		player:getPosition():sendMagicEffect(CONST_ME_SOUND_BLUE)
		if progress >= 5 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
				"You played them in correct order and got the access through door!")
		end
	else
		player:setStorageValue(TOMBS.VashresamunInstruments, 0)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"You played them wrong, now you must begin with first again!")
		doTargetCombat(0, player, COMBAT_PHYSICALDAMAGE, -20, -20, CONST_ME_GROUNDSHAKER)
	end
	return true
end
instruments:aid(12105)
instruments:register()
