-- The Explorer Society Quest: item-use steps (dragon / resonance / stone).
-- Rewritten 2026-11-10 (quest-port continuation 6): the old file's botanist,
-- butterfly and icicle blocks are DELETED — they are superseded by the
-- correct Canary adaptations in explorer_society_botanist.lua,
-- explorer_society_butterfly.lua and explorer_society_icicle.lua (wrong
-- use-item ids, wrong targets, wrong storage values: botanist bound 4869
-- on targets 4138/4149/4242; butterfly bound 4865 on target 4313;
-- icicle bound 4856 "red carpet" on target 4995 uid 3000, unplaced).
-- The three blocks below are Canary logic verbatim (scripts/quests/
-- the_explorer_society/actions_dragon.lua, actions_resonance.lua,
-- actions_stone.lua), adapted to this tree's style (target:getId() /
-- target:getUniqueId(), dual storage writes: per-mission key + QuestLine).
-- Bindings verified against OUR map + items.xml:
-- * dragon: use-item is ANY item on uid 3017 (the frozen dragon lord
--   carving at (32321, 31455, 9), item 7295) — Canary binds uid 40042;
--   ours is 3017. 57->58, grants dragon scale 7314 to the player
--   (the old file dropped it on the ground with Game.createItem).
-- * resonance: use-item 7242 "resonance crystal" on uid 3018 (the
--   stalagmite at (32078, 31217, 7), item 6966) — Canary binds uid 40043;
--   ours is 3018. 60->61, transforms the crystal to 7315 "life crystal"
--   (ours names it life crystal; Canary: recorded resonance crystal),
--   says "You recorded the ice music." (the old file bound 7281, the
--   memory crystal, with no transform and no say line).
-- * stone: use-item 4840 "spectral essence" on the strange carvings —
--   uid 3015 Port Hope (32665, 32736, 6) and uid 3016 Northport
--   (32497, 31622, 6); Canary binds 25018/25019. Angus path (SpectralStone
--   1): 3015 first (53->54), then 3016 (54->55, consumes the essence).
--   Mortimer path (SpectralStone 2): 3016 first, then 3015. The old file
--   bound 7242 with values 54->55->56 and no essence consumption.
-- The ectoplasm step lives in explorer_society_ectoplasm.lua (Canary
-- others/actions_ectoplasm_container.lua) and the tracing step in
-- explorer_society_tracing_paper.lua.
local ES = Storage.Quest.U7_6.ExplorerSociety

local dragon = Action()
function dragon.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(ES.TheIslandofDragons) == 57 and player:getStorageValue(ES.QuestLine) == 57 then
		player:setStorageValue(ES.TheIslandofDragons, 58)
		player:setStorageValue(ES.QuestLine, 58)
		player:addItem(7314, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
dragon:uid(3017)
dragon:register()

local resonance = Action()
function resonance.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target:getUniqueId() == 3018 then
		if player:getStorageValue(ES.TheIceMusic) == 60 and player:getStorageValue(ES.QuestLine) == 60 then
			player:setStorageValue(ES.TheIceMusic, 61)
			player:setStorageValue(ES.QuestLine, 61)
			toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			item:transform(7315)
			player:say("You recorded the ice music.", TALKTYPE_MONSTER_SAY)
		end
	end
	return true
end
resonance:id(7242)
resonance:register()

local stone = Action()
function stone.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = target:getUniqueId()
	if uid == 3015 and player:getStorageValue(ES.TheSpectralStone) == 53 and player:getStorageValue(ES.QuestLine) == 53 and player:getStorageValue(ES.SpectralStone) == 1 then -- mission taken from Angus
		player:setStorageValue(ES.TheSpectralStone, 54)
		player:setStorageValue(ES.QuestLine, 54)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	elseif uid == 3016 and player:getStorageValue(ES.TheSpectralStone) == 54 and player:getStorageValue(ES.QuestLine) == 54 and player:getStorageValue(ES.SpectralStone) == 1 then -- mission taken from Angus
		player:setStorageValue(ES.TheSpectralStone, 55)
		player:setStorageValue(ES.QuestLine, 55)
		player:removeItem(4840, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	elseif uid == 3016 and player:getStorageValue(ES.TheSpectralStone) == 53 and player:getStorageValue(ES.QuestLine) == 53 and player:getStorageValue(ES.SpectralStone) == 2 then -- mission taken from Mortimer
		player:setStorageValue(ES.TheSpectralStone, 54)
		player:setStorageValue(ES.QuestLine, 54)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	elseif uid == 3015 and player:getStorageValue(ES.TheSpectralStone) == 54 and player:getStorageValue(ES.QuestLine) == 54 and player:getStorageValue(ES.SpectralStone) == 2 then -- mission taken from Mortimer
		player:setStorageValue(ES.TheSpectralStone, 55)
		player:setStorageValue(ES.QuestLine, 55)
		player:removeItem(4840, 1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	end
	return true
end
stone:id(4840)
stone:register()
