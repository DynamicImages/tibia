-- Isle of Evil -- full quest mechanisms.
-- Port-queue 2026-10-30. Authority: Questlog pack (TFS 0.4, 8.6),
-- data/actions/scripts/IsleOfEvilQuest/*.lua (8 files), binds
-- actions.xml:23-30. ONE numbering: symbolic
-- Storage.Quest.U8_5.TheIsleOfEvil.* (42504-42510, minted this task).
-- Questlog's raw keys (100000/100001/100002/100003/100005/100006/100063)
-- are FOREIGN and never imported.
--
-- Translation map (Questlog -> ours):
--   corpses 10319-10324: CANNOT port by id (in 8.6 they are wool, book of
--     necromantic rituals, mammoth tusk, guardian boots, expedition
--     backpack; 10322 missing). Questlog's own names for them: 10319/10320
--     "dead human", 10321 "dead braindeath", 10322 "dead juggernaut",
--     10323 "slain diabolic imp", 10324 "slain reaper". Bound instead to
--     the same-named items in OUR 8.6 set (data/monsters/quests/
--     isle_of_evil/*.lua, monster.corpse): Doctor Perhaps 9402, Dirtbeard
--     9403, Mephiles 6363, Boogey 8127, Monstor 6335, Evil Mastermind
--     7256. Chain order + reward lists + messages are Questlog's,
--     verbatim (including the "You most loot" typo -- Questlog's,
--     preserved so a prover diff matches the pack).
--   worm punisher 10152 -> 9234 ("worm punisher", name match).
--   heated worm punisher 10119 -> 9201 ("heated worm punisher", name match).
--   wrong worm 10114 -> 9196 ("drilling worm", name match -- Scutty's
--     precious drilling worms, Questlog's own description).
--   right worm 10115 -> 3492 ("worm", tentative -- the only generic worm
--     item; VERIFY-BY-MAP: the prover must confirm which worm items are
--     actually placed on the Isle map).
--   crucible hot 10160 -> 9244, off 10161 -> 9242 or 9243 (reasoned from
--     decay: 9244 decays to 9242 in 30s = temporary hot state; 9242<->9243
--     cycle 60s each = cold states. VERIFY-BY-MAP).
--   note item 10122 -> REBOUND 2026-11-12 (hourly driver, RECEIPT 63)
--     to 9204 ("old pirate poem", same name + same default text).
--     10122 CANNOT enter inventory: its OTB flags are 0x2000
--     (AlwaysOnTop only, no PICKUPABLE bit) in all three 8.6 OTBs
--     checked (ours, Questlog's, orts2's, karmia's) -- and the prover
--     confirmed it live twice: /i 10122 creates the item but it drops
--     on the ground, even with an empty inventory under cap. 10122 is
--     also placed on our map 3x as a static item ((33285,31161,8),
--     (33290,31163,8), (33291,31166,8)) -- it is a fixed paper, not
--     the carryable note. The 10122 items.xml entry added this run
--     was REVERTED (it asserted the wrong identity). 9204 is
--     pickupable (OTB flags 0x60) in all three OTBs and already in our
--     8.6 set with the identical name/text; the wiki confirms the poem
--     (riddle text) is a Treasure Hunt item, while the Isle note's
--     text (the expedition journal) is set by setText on grant, so
--     the default text is overwritten either way. The note leg itself
--     is still MAP-BLOCKED: no UID 2101 box on our map yet.
--   corpse ids 18197 (Dirtbeard) + 18158 (Doctor Perhaps) -> REBOUND
--     2026-11-12 (prover ITEMBLOCK, isle_proof4 rerun 2026-11-12 19:14):
--     ABSENT from the 8.6 OTB (whole 18000-18300 block missing; real 8.6
--     Tibia.dat max id 11802) -- they are Canary's "slain mad scientist"
--     / "dead pirate corsair", post-8.6 items, so the server created no
--     corpse at all. Rebound to unused 8.6 "dead human" container corpses
--     with the same 10s decay as the other four quest corpses: 9402
--     (Perhaps, ex-Questlog 10319) + 9403 (Dirtbeard, ex-Questlog 10320).
--     Both verified unused as any monster corpse, present in the OTB, and
--     unplaced on the map (tools/otbm_find_items.py). The base monsters
--     (mad scientist 18158, pirate corsair 18194) carry the same post-8.6
--     ids -- separate tree-wide gap, NOT fixed here.
--   magic effects: Questlog's RAW NUMBERS kept (10, 31, 4, 6) -- the
--     CONST_ME_* name mapping for these numbers was not verified, and a
--     wrong name would change the visual. Numbers are exact.
--   says: Questlog TALKTYPE_ORANGE_1 -> TALKTYPE_MONSTER_SAY (same visual).
--
-- Quirks cleaned / noted:
--   * corpses.lua's dead check (`if storage == 1 return false` nested
--     inside the storage == -1 branch) is dropped. The author's evident
--     INTENT (a repeat guard, as on the other five branches) is restored:
--     re-using Doctor Perhaps's corpse returns false (corpse opens
--     normally), matching the other five.
--   * punishdoor's gate key (Questlog 100006, ours PunishFee 42509) is set
--     NOWHERE in the Questlog files -- RESOLVED 2026-11-13 (hourly driver,
--     RECEIPT 76): the fee becomes owed when a drilling worm is hit (this
--     file, heated-punisher branch, PunishFee = 1 -- TibiaWiki spoiler
--     "you'll need to pay Scutty a fee of 500 gp"), and Scutty's payment
--     handler settles it back to -1 (services/scutty.lua, topic 3).
--   * heatedwormpunisher arithmetic preserved exactly: RightWorm starts at
--     -1, so the first hit moves it to 0 (animated "+0"); the ==5 branch
--     is the 7th hit from -1 (or the 6th if Scutty pre-sets 0 -- Scutty's
--     dialogue is not in this pack, so no assumption).
--   * froglever teleport (32754,31470,7) is PACK-EVIDENCE (Questlog map);
--     map check owed on OUR map.
--   * Door ids (8551-8555) are rain barrels/palisade/gate in 8.6, NOT
--     doors -- RESOLVED 2026-11-13 (hourly driver, RECEIPT 73): the
--     map's doors at the Questlog UID positions are real doors
--     (7721 at the note door, 7723 at steam + punish doors), verified
--     by OTBM dump of both maps at the same coordinates; the guards
--     now check the open-door ids 7722/7724 and the +1 transform
--     holds (7721->7722, 7723->7724). UIDs 2100/2101/2103/2105/2106
--     stamped in the PROVER map this run (stamps JSON in the receipt
--     dir); live-map deploy still owed in a window.
--   * Lever states (1945/1946) are "mill" in 8.6, NOT levers -- RESOLVED
--     2026-11-13 (hourly driver, RECEIPT 73): the map's lever at the
--     Questlog position (32756,31469,6) is a 2772 switch (+2317 counter);
--     FROG_OFF/FROG_ON are now 2772/2773. The teleport destination
--     (32754,31470,7) is VOID in both maps (no tile at all) -- the
--     prover test this run records what the engine actually does
--     there; the pack's own behaviour, not a local invention.
--   * The zimbadev Isle ENTRY stepin (fast-quest/p1p2/p2-isle-of-evil/) is
--     a DIFFERENT pack and is NOT merged here (one numbering per quest,
--     never mixed across packs). It stays unapplied in fast-quest/.

local I = Storage.Quest.U8_5.TheIsleOfEvil

-- Questlog lever states (froglever); see LEVER NOTE in the header.
-- REBOUND 2026-11-13 (hourly driver, RECEIPT 73): the map's lever at
-- the Questlog position (32756,31469,6) is a 2772 switch, not a 1945
-- mill (Questlog's own map has the mill there; ours has 2772 + 2317
-- counter on the same tile, verified by OTBM dump). Switches pair
-- 2772<->2773.
local FROG_OFF = 2772
local FROG_ON = 2773

-- Corpse chain: corpse id -> {from, to, rewards, priorName}.
-- from = required CorpseChain value; to = value after looting.
-- rewards: random pick, except the Mastermind (single item 10308).
local corpseChain = {
	[9402] = { from = -1, to = 1, rewards = { 10290, 10316, 10300, 10289 }, prior = nil }, -- Doctor Perhaps
	[9403] = { from = 1, to = 2, rewards = { 10291, 10318, 10292, 10299 }, prior = "Doctor Perhaps" }, -- Dirtbeard
	[6363] = { from = 2, to = 3, rewards = { 10293, 10304, 10317, 10294 }, prior = "Dirtbeard" }, -- Mephiles
	[8127] = { from = 3, to = 4, rewards = { 10296, 10302, 10301, 10295 }, prior = "Mephiles" }, -- Boogey
	[6335] = { from = 4, to = 5, rewards = { 10298, 10303, 10297, 10313 }, prior = "Boogey" }, -- Monstor
	[7256] = { from = 5, to = 6, rewards = { 10308 }, prior = "Monstor", final = true }, -- Evil Mastermind
}
local function corpseUse(player, item)
	local step = corpseChain[item:getId()]
	if not step then
		return false
	end
	local chain = player:getStorageValue(I.CorpseChain)
	if chain == step.to then
		return false -- already claimed: corpse opens normally
	end
	if chain == step.from then
		player:setStorageValue(I.CorpseChain, step.to)
		player:addItem(step.rewards[math.random(#step.rewards)], 1)
		player:say("You reap some magnificent loot from this servant of evil!", TALKTYPE_MONSTER_SAY)
		if step.final then
			player:setStorageValue(I.Questline, 15)
			player:setStorageValue(I.QuestCounter, 22)
		end
	elseif step.prior then
		player:say("You most loot " .. step.prior .. " first!", TALKTYPE_MONSTER_SAY)
	end
	return true
end
for corpseId, _ in pairs(corpseChain) do
	local action = Action()
	function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		return corpseUse(player, item)
	end
	action:id(corpseId)
	action:register()
end

-- Frog lever (uid 2103): pull -> teleport to the trap; pull again -> reset.
local froglever = Action()
function froglever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == FROG_OFF then
		item:transform(FROG_ON)
		player:teleportTo(Position(32754, 31470, 7))
		Position(32754, 31470, 7):sendMagicEffect(10)
		player:say("What a cunning and devious death trap! Rapanaio has not warned you about a mastermind for nothing.", TALKTYPE_MONSTER_SAY)
	else
		item:transform(FROG_OFF)
	end
	return true
end
froglever:uid(2103)
froglever:register()

-- Heated worm punisher (item 9201) used ON worms.
-- Targets: 3492 (right worm, tentative) / 9196 (drilling worm, wrong).
local heatedPunisher = Action()
function heatedPunisher.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(I.WrongWorm) == 1 then
		player:sendCancelMessage("You need to pay your punish fee to Scutty.")
		return true
	end
	-- NOTE: Condition() defaults to CONDITIONID_COMBAT (luacondition.cpp),
	-- so the exhaust created below carries COMBAT; checking DEFAULT never
	-- matched and an immediate re-use counted twice.
	if player:getCondition(CONDITION_EXHAUST, CONDITIONID_COMBAT) then
		player:sendCancelMessage(RETURNVALUE_YOUAREEXHAUSTED)
		return true
	end
	local exhaust = Condition(CONDITION_EXHAUST)
	exhaust:setParameter(CONDITION_PARAM_TICKS, 500)
	local rightWorm = player:getStorageValue(I.RightWorm)
	local targetId = target:getId()
	if targetId == 3492 and rightWorm <= 4 then
		toPosition:sendMagicEffect(31)
		player:say("You've got him! That will teach the beast a lesson!", TALKTYPE_MONSTER_SAY)
		player:setStorageValue(I.RightWorm, rightWorm + 1)
		player:addCondition(exhaust)
		Game.sendAnimatedText("+" .. player:getStorageValue(I.RightWorm), toPosition, TEXTCOLOR_GREEN)
	elseif targetId == 3492 and rightWorm == 5 then
		toPosition:sendMagicEffect(31)
		player:say("You've got him! That was the last one you had to scare off. Report to Scutty about the worms.", TALKTYPE_MONSTER_SAY)
		player:setStorageValue(I.RightWorm, rightWorm + 1)
		player:setStorageValue(I.QuestCounter, 12)
		-- Hourly driver 2026-11-13 (RECEIPT 76): the 6th scared worm is
		-- the report-to-Scutty trigger -- Scutty's "mission" branch gates
		-- the machine crate on Mission04 == 3 ("As soon as you have
		-- scared away six of the carrion worms talk to me about the
		-- worms and I'll give you that machine." -- TibiaWiki transcript).
		player:setStorageValue(I.Mission04, 3)
		player:addCondition(exhaust)
		Game.sendAnimatedText("+" .. player:getStorageValue(I.RightWorm), toPosition, TEXTCOLOR_GREEN)
		player:removeItem(9201, 1)
	elseif targetId == 3492 and rightWorm >= 6 then
		toPosition:sendMagicEffect(31)
		player:addCondition(exhaust)
	elseif targetId == 9196 then
		toPosition:sendMagicEffect(4)
		player:say("Oh no! You have hit one of Scutty's precious drilling worms!", TALKTYPE_MONSTER_SAY)
		player:setStorageValue(I.WrongWorm, 1)
		-- Hourly driver 2026-11-13 (RECEIPT 76): hitting a drilling worm
		-- is the moment the 500 gp fee becomes owed ("you'll need to pay
		-- Scutty a fee of 500 gp" -- TibiaWiki spoiler). PunishFee = 1
		-- closes the punish door (uid 2106 gates on PunishFee == -1)
		-- until Scutty's payment handler settles it back to -1.
		player:setStorageValue(I.PunishFee, 1)
		-- Hourly driver 2026-11-13 (RECEIPT 78): the crystal side of the
		-- same fee -- Mission04MustPay = 1 is what Scutty's "mission"
		-- branch gates the 500 gp payment prompt on (services/scutty.lua
		-- topic 3), and NOTHING set it: the payment dialogue was
		-- unreachable (a player who hit a drilling worm heard "Come back
		-- after finish your task." forever at Mission04 == 2). The fee
		-- is one debt on two counters; both must be set here and both
		-- are settled by the payment handler.
		player:setStorageValue(I.Mission04MustPay, 1)
		Game.sendAnimatedText("-" .. player:getStorageValue(I.WrongWorm), toPosition, TEXTCOLOR_RED)
		player:removeItem(9201, 1)
	end
	return true
end
heatedPunisher:id(9201)
heatedPunisher:register()

-- Note box (uid 2101): first use grants the note item + sets its text.
-- Note item is 9204 ("old pirate poem") since 2026-11-12 (RECEIPT 63):
-- Questlog's 10122 cannot enter inventory (OTB flags 0x2000).
-- RESOLVED 2026-11-13 (hourly driver, RECEIPT 73): the map's box at
-- the Questlog position (32674,31989,14) is a 2469 box (aid 2000, uid
-- 45102, containing blank paper 642) -- the 45102 stamp is orphaned
-- (no handler binds uid 45102 anywhere; the legacy Rapanaio quest
-- that minted the 451xx range is dead -- crystalserver Rapanaio
-- serves instead). UID 2101 replaces 45102 in the PROVER map this
-- run; live-map deploy still owed in a window.
local NOTE_TEXT = "Eventually we reached an island that was thoroughly evil. It took all our courage and bravery to make our way through the dangerous territory to the dominating structure of the evil tower that loomed over the whole isle. We were well aware that the master of that tower had to be the epitome of evil and we had to enter his tower, regardless of the dangers involved. Only few had ever reached the isle and none of them had ever returned to tell the tale. But we were there and knew that it was our destiny to face the master of the isle. Retreat was not an option. We braved all the dangers that the isle seemed to throw against us and finally stood in front of the tower. Who would carry on our work if we failed? We knew if we did not stop the master of this isle, it might take decades until somebody else would find this isle and then it might be too late to stop the fiendish plot that threatened the whole world."
local note = Action()
function note.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(I.NoteFlag) == -1 then
		player:setStorageValue(I.NoteFlag, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found isle of evil.")
		local noteItem = player:addItem(9204, 1) -- REBOUND 2026-11-12: 10122 is not pickupable (OTB 0x2000); 9204 same name/text, pickupable
		if noteItem then
			noteItem:setText(NOTE_TEXT)
		end
		player:setStorageValue(I.QuestCounter, 2)
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The box is empty.")
	end
	return true
end
note:uid(2101)
note:register()

-- Gated doors. Shared shape (Questlog): gate passes -> if already open,
-- return false (default walk-through); else transform +1 + teleport.
-- Gate fails -> sealed message, return true (door stays shut).
-- 2026-11-13 (hourly driver, RECEIPT 74): each handler also sets the
-- door's own aid storage to 1 on a passing gate. The generic
-- closing_door onStepIn gates stepping onto an OPEN quest door on
-- storage(actionid); the Isle doors' aids (45101/45103/100) are orphaned
-- (no quest ever sets them), so without the flag the teleport onto the
-- just-opened door bounced the player to their login tile with the
-- generic "The door seems to be sealed..." text -- the doors were
-- unusable in real gameplay despite opening correctly. Per-player
-- storage, so piggybacking stays blocked: a player without the flag
-- still bounces off someone else's open door.
local SEALED_MESSAGE = "This door seems to be sealed against unwanted intruders."

-- Note door (uid 2100): opens once Questline >= 1 (quest started).
-- REBOUND 2026-11-13 (hourly driver, RECEIPT 73): the map's door at
-- the Questlog position (32678,31990,14) is closed door 7721, not
-- rain barrel 8551 -- so the already-open guard is 7722 (open door),
-- not 8552. The +1 transform is unchanged (7721->7722).
local notedoor = Action()
function notedoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(I.Questline) >= 1 then
		if item:getId() == 7722 then
			return false
		end
		player:setStorageValue(item.actionid, 1)
		item:transform(item:getId() + 1)
		player:teleportTo(toPosition)
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
	end
	return true
end
notedoor:uid(2100)
notedoor:register()

-- Punish door (uid 2106): opens while the worm task is underway and the
-- punish fee is unpaid (PunishFee == -1). NOTE: PunishFee is set nowhere
-- in the Questlog files -- the fee-payment step is owed (see header).
-- REBOUND 2026-11-13 (hourly driver, RECEIPT 73): the map's door at
-- the Questlog position (32576,31923,12) is closed door 7723, not rain
-- barrel 8553 -- already-open guard is 7724, not 8554.
local punishdoor = Action()
function punishdoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(I.RightWorm) >= 0 and player:getStorageValue(I.PunishFee) == -1 then
		if item:getId() == 7724 then
			return false
		end
		player:setStorageValue(item.actionid, 1)
		item:transform(item:getId() + 1)
		player:teleportTo(toPosition)
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
	end
	return true
end
punishdoor:uid(2106)
punishdoor:register()

-- Steam door (uid 2105): opens once Questline >= 13; first passage through
-- an unset counter sets QuestCounter = 20.
-- REBOUND 2026-11-13 (hourly driver, RECEIPT 73): the map's door at
-- the Questlog position (32681,31992,14) is closed door 7723, not rain
-- barrel 8553 -- already-open guard is 7724, not 8554.
local steamdoor = Action()
function steamdoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(I.Questline) >= 13 then
		if item:getId() == 7724 then
			return false
		end
		player:setStorageValue(item.actionid, 1)
		item:transform(item:getId() + 1)
		player:teleportTo(toPosition)
		if player:getStorageValue(I.QuestCounter) == -1 then
			player:setStorageValue(I.QuestCounter, 20)
		end
	else
		player:sendTextMessage(MESSAGE_INFO_DESCR, SEALED_MESSAGE)
	end
	return true
end
steamdoor:uid(2105)
steamdoor:register()

-- Worm punisher (item 9234) used ON crucibles: hot (9244) -> heats the
-- punisher into 9201; off (9242/9243) -> cancel. Hot/cold mapping is
-- decay-reasoned (see header); VERIFY-BY-MAP.
local wormPunisher = Action()
function wormPunisher.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local targetId = target:getId()
	if targetId == 9244 then
		item:transform(9201)
		toPosition:sendMagicEffect(6)
		player:say("You've heated up the hammer for a short while.", TALKTYPE_MONSTER_SAY)
	elseif targetId == 9242 or targetId == 9243 then
		player:sendCancelMessage("The crucible is off, wait until it starts.")
	end
	return true
end
wormPunisher:id(9234)
wormPunisher:register()
