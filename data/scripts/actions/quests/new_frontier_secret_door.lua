-- The New Frontier Quest: prison secret door (position action). STAGED ONLY.
-- Source: Canary action_prision_secret_door.lua (Canary's "prision" spelling kept only in
-- the original filename under originals/), verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier (Questline 42701, Mission07.HiddenNote 42719).
-- CONFLICT (see NOTES.md): the door tile (33170, 31248, 11) holds the serving vine
-- lever uid 3156, whose handler teleports UNCONDITIONALLY to the same destination.
-- Deploying this gated door alongside that handler leaves the movement ungated; the
-- parent call is whether to replace the vine-3156 handler with this door.
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local prisionSecretDoor = Action()
function prisionSecretDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TheNewFrontier.Mission07.HiddenNote) == 1 then
		local destination = Position(33170, 31247, 11)
		player:teleportTo(destination)
		destination:sendMagicEffect(CONST_ME_POFF)
		if player:getStorageValue(TheNewFrontier.Questline) < 23 then
			player:setStorageValue(TheNewFrontier.Questline, 23)
		end
		return true
	end
end

prisionSecretDoor:position({ x = 33170, y = 31248, z = 11 })
prisionSecretDoor:register()
