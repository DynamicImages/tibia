-- Sea of Light Quest: mission-3 crystal steps, SERVING family rewrite.
-- Authority: the serving crystal Spectulus NPC
-- (data/npc/crystalserver/quests/spectulus.lua, zero changes to NPC files):
--   * Q7 grant (topic 6): Questline = 7, Mission3 = 1, player receives
--     item 9698 (carrying device).
--   * Q9 hand-in (topic 7): requires item 9699 (filled carrying device),
--     removes it, rewards 3028x10 + 3037x1 + 1000 XP, Mission3 = 4,
--     Questline = 10.
-- Storage family (U8_54, NOT the old fork keys):
--   Storage.Quest.U8_54.SeaOfLight.Questline = 42616
--   Storage.Quest.U8_54.SeaOfLight.Mission3  = 42619
-- (quests.xml already logs this quest against 42616/42619.)
--
-- Fork-map evidence (OTBM scan of branch World.otbm, md5 7097c5ac...):
--   * The well tile is (32011, 31709, 7): ice cube 7741, aid 4225 — the
--     ONLY aid-4225 tile on the map. The crystalserver well check is
--     toPosition == (32011, 31709, 7); this file gates on the same tile
--     via its aid, in this file family's aid-gate idiom.
--   * The lair destination is (32017, 31730, 8) (snow ground 799).
--   * The collector target is corpse 9695: monster.corpse in
--     data/monsters/bosses/the_collector.lua (The Collector).
-- Dropped from the previous port (do NOT restore):
--   * Item 10614 / aid-4224 gate: aid 4224 on this map is the large
--     crystal 7806 at (33031, 31758, 8) — NOT the well. The previous
--     port's crystal step could never fire on the serving path, and
--     its item (10614) is not the fork's rare crystal (9697).
--   * Items 10615/10616: the orts2/klonera device pair. The serving
--     NPC gives 9698, so a 10615-bound collector step could never fire
--     for a serving-family player. Serving pair is 9698 -> 9699
--     (OTB: 9698 = 0x0078 USEABLE/PICKUPABLE/MOVEABLE, 9699 = 0x0068
--     PICKUPABLE/MOVEABLE — no OTB change needed for this rewrite).
--   * The klonera collector bug (getStorageValue instead of
--     setStorageValue for Questline 9) stays fixed, as in the old port.
local SEA = Storage.Quest.U8_54.SeaOfLight
local DESTINATION = Position(32017, 31730, 8) -- fork map, lair entry

local rareCrystal = Action()
function rareCrystal.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getActionId() ~= 4225 then
		return false
	end
	if player:getStorageValue(SEA.Questline) ~= 7 then
		return false
	end
	player:setStorageValue(SEA.Questline, 8)
	player:setStorageValue(SEA.Mission3, 2)
	player:teleportTo(DESTINATION)
	DESTINATION:sendMagicEffect(CONST_ME_TELEPORT)
	item:remove()
	return true
end
rareCrystal:id(9697)
rareCrystal:register()

local collectorCorpse = Action()
function collectorCorpse.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getId() ~= 9695 then
		return false
	end
	if player:getStorageValue(SEA.Questline) ~= 8 then
		return false
	end
	player:say("You carefully put the mirror crystal into the astronomer's device.", TALKTYPE_MONSTER_SAY)
	player:setStorageValue(SEA.Questline, 9)
	player:setStorageValue(SEA.Mission3, 3)
	item:transform(9699)
	return true
end
collectorCorpse:id(9698)
collectorCorpse:register()
