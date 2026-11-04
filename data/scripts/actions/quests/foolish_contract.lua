-- MERGED inkwell action (id 127) — STAGING ONLY, 2026-11-03.
-- Ships (window 40, replace-in-place) at:
--   data/scripts/actions/quests/foolish_contract.lua
-- Replaces BOTH of these single-binding files (see NOTES.md):
--   (a) SERVING data/scripts/actions/quests/foolish_contract.lua
--       (What a Foolish Quest mission 9 — sign Sam's contract)
--   (b) STAGED kissing-a-pig/adapted/poem_writing.lua
--       (Kissing a Pig — poem for Elvith; does NOT ship separately)
-- Why merged: TFS Actions::registerLuaEvent uses emplace, so a second
-- id-127 registration is DROPPED with only a "Duplicate registered
-- item" warning. Window 39 shipped both files, the boot gate counted
-- 37 duplicate warnings vs required 36, and the window was rolled
-- back. This file is the ONLY id-127 action registration in the
-- deployed tree (see NOTES.md third-binding grep).
--
-- Dispatch (on the TARGET item id — the inkwell itself is always 127):
--   129 -> foolish-contract path (sign Sam's contract)
--   172 -> poem path (write on a blank poetry parchment)
--   anything else -> false (engine default inkwell behaviour applies)
--
-- The foolish path's strong target guard (isItem check) is applied to
-- BOTH paths: it fixes a nil-method error class the poem file's bare
-- nil check does not cover (142 such errors in prover runs 1-3, all
-- from inventory-target matrix / wrong-stackpos attempts). It does
-- not change either path's return semantics: non-item targets
-- returned false under both originals too (poem: nil itemid ~= 172).
-- Idiom normalized to target:getId() for both paths — the foolish
-- file's own TFS 1.8 adaptation note (target.itemid -> getId());
-- the id VALUE compared is identical, so behaviour is unchanged.
-- No other line of either path is altered: see NOTES.md for the
-- per-path provenance and the return-semantics table.

local inkwell = Action()

function inkwell.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target or not target:isItem() then
		return false
	end

	local targetId = target:getId()

	if targetId == 129 then
		-- WHAT A FOOLISH QUEST, mission 9 (proven serving behaviour).
		-- Out of window (Contract != 1) -> FALSE (no effect).
		if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Contract) ~= 1 then
			return false
		end

		player:say("You sign the contract", TALKTYPE_MONSTER_SAY)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		item:remove()
		target:transform(128)
		return true
	elseif targetId == 172 then
		-- KISSING A PIG, poem for Elvith (proven in v5 + poem stamp test).
		-- Out of window -> TRUE with NO effect (deliberate, per the
		-- spoiler note "if you cannot use the inkwell on the
		-- parchment, you have already completed this part"; do NOT
		-- "fix" this to false — it is the proven staged behaviour).
		local K = Storage.Quest.U8_1.KissingAPig
		if player:getStorageValue(K.ElvithAsked) ~= 1 then
			return true
		end
		if player:getStorageValue(K.Elvith) == 1 then
			return true
		end
		local uses = player:getStorageValue(K.PoemUses)
		if uses < 0 then
			uses = 0
		end
		uses = uses + 1
		if uses >= 4 then
			target:setAttribute(ITEM_ATTRIBUTE_TEXT, "Roses are red, violets are blue, sugar is sweet and so are you.")
			player:setStorageValue(K.PoemUses, 0)
			player:setStorageValue(K.PoemReady, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have written an excellent poem.")
		else
			player:setStorageValue(K.PoemUses, uses)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You write a few lines on the parchment.")
		end
		return true
	else
		return false
	end
end

inkwell:id(127)
inkwell:register()
