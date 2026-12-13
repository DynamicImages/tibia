-- DISABLED 2026-12-13 (quest_lint fixes): renamed with '#' prefix; loader skips
-- '#' filenames (src/script.cpp). This is the modern 10.10 Gravedigger of Drefia
-- port; its aids 4630/4631/4636/4650/4662/4669 + uid 4663 have no map items on
-- the 8.6 map. File kept; rename back only with grounded map bindings.
-- Pilgrimage of Ashes (Gravedigger of Drefia) -- quest mechanisms.
-- Port-queue 2026-10-30. Authority: Klonera2 (OTLand 10.98) full modern form,
-- data/actions/scripts/quests/gravedigger/*.lua (24 files) + actions.xml binds
-- 318-344. ADAPTED to 8.6, not copied verbatim:
--   * Dialect: RevScript Action():id()/:aid()/:uid() + :register() (Klonera
--     binds are kept; Klonera files are already RevScript-shaped).
--   * Storage: symbolic Storage.Quest.U10_10.TheGravediggerOfDrefia.* --
--     Klonera's raw numbers (QuestStart 9990, Mission01-09 9991-9999,
--     Mission10-43 9950-9989, Mission44+ 9920+) are FOREIGN and never imported.
--   * Pack slop CLEANED, not copied: sacrifici.lua's "Teste" fallback and
--     Portuguese comment dropped; statue.lua's commented-out 0.4 version
--     dropped; pyramids2.lua's commented-out fromaid bind ignored (live bind
--     is itemid 18932 + target aids 4663-4667); estante.lua's 0.4 dialect
--     modernized and its raw key 157443 mapped to Bookcase (44285) -- see
--     BOOKCASE NOTE below.
--   * sacrifici.lua's LIVE Klonera branch is a no-op bug (checks Mission74==1
--     then sets Mission74=1); the port adopts Klonera's own commented
--     fallback ("SE DER RUIM AI EM CIMA, COLOCAR ESSE"): Mission73==1 ->
--     Mission74=1. Flagged for prover verification.
--   * key.lua: nil guard added around the 9624 tile lookup (Klonera
--     dereferences unguarded; a missing map object would Lua-error).
--   * One Action per binding (never multi-arg :aid()/:id() -- the fork's
--     multi-arg :aid() fired for the first aid only, a149 precedent).
--   * NPC mission grants are NOT in this file: Omrabas
--     (data/npc/crystalserver/quests/omrabas.lua) grants QuestStart through
--     Mission76 in the same U10_10 family. Blessers need no work: Humphrey
--     (embrace, bless 6), Norf (spiritual, 5), Edala (suns, 4), Eremo
--     (solitude, 2), Pydar (spark of the phoenix, 3) are all served.
--
-- F1+F4 APPLIED 2026-11-12: the 26 quest items below now exist in items.xml
-- + items.otb (Canary numbering, restored from canary-src items.xml and
-- items.otb.bak node bytes). Present in our items.xml: 2817 (parchment),
-- 9624 (limestone railing), 9625 (statue of Fafnar).
--
-- PACK-EVIDENCE positions (Klonera 10.98 map; map check owed on OUR map):
-- brain tiles (33025,32332,10) + (33020,32332,10), create (33022,32332,10);
-- chalk creates ashes at (32983,32376,11); key transforms 9624->9625 at
-- (33071,32442,11); key2 teleports (33011,32392,10) / (33008,32392,10);
-- sacrifici skull at (33015,32418,11).
--
-- OTB check owed at prover pass for every bound itemid/aid (fork trap:
-- plain use 0x82 REJECTS USEABLE-flag items; use-with 0x83 REQUIRES it).
--
-- BOOKCASE NOTE: estante (Portuguese for shelf/bookcase) is the only
-- Klonera gravedigger step without a named U10_10 key; the table already
-- carries Bookcase = 44285, and nothing in data/scripts or data/npc reads
-- or writes it, so mapping estante -> Bookcase is collision-free. It is
-- still an INFERENCE (name match, not a pack statement) -- prover must
-- confirm no other step claims Bookcase.

local G = Storage.Quest.U10_10.TheGravediggerOfDrefia

-- Mission 05 -> 06: amphora (aid 4630). 1/30 chance to draw the heart.
local amforas = Action()
function amforas.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission05) == 1 and player:getStorageValue(G.Mission06) ~= 1 then
		if math.random(30) == 1 then
			player:setStorageValue(G.Mission06, 1)
			player:say("You've got an amazing heart!", TALKTYPE_MONSTER_SAY)
			fromPosition:sendMagicEffect(CONST_ME_HEARTS)
			player:addItem(19077, 1)
		else
			player:say("Keep it trying!", TALKTYPE_MONSTER_SAY)
			fromPosition:sendMagicEffect(CONST_ME_POFF)
		end
	else
		player:say("You've already got your heart", TALKTYPE_MONSTER_SAY)
	end
	return true
end
amforas:aid(4630)
amforas:register()

-- Mission 08 -> 09: brain (aid 4631). Both brain tiles must hold item 9659.
local brain = Action()
function brain.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission08) == 1 and player:getStorageValue(G.Mission09) < 1 then
		local leftTile = Tile(Position(33025, 32332, 10))
		local rightTile = Tile(Position(33020, 32332, 10))
		if leftTile and rightTile and leftTile:getItemById(9659) and rightTile:getItemById(9659) then
			player:setStorageValue(G.Mission09, 1)
			player:say("<brzzl> <frzzp> <fsssh>", TALKTYPE_MONSTER_SAY)
			leftTile:getItemById(9659):remove(1)
			rightTile:getItemById(9659):remove(1)
			Game.createItem(19078, 1, Position(33022, 32332, 10))
		else
			player:say("No brains", TALKTYPE_MONSTER_SAY)
		end
	else
		player:say("You have already got your brain", TALKTYPE_MONSTER_SAY)
	end
	return true
end
brain:aid(4631)
brain:register()

-- Mission 11 -> 12: flask (item 19085) on parchment (item 2817).
local flask = Action()
function flask.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission11) == 1 and player:getStorageValue(G.Mission12) < 1 and target:getId() == 2817 then
		player:setStorageValue(G.Mission12, 1)
		player:say("Done! Report back to Omrabas.", TALKTYPE_MONSTER_SAY)
		player:addItem(19086, 1)
		item:remove(1)
	end
	return true
end
flask:id(19085)
flask:register()

-- Mission 14 -> 15: dragon tears (item 19084) on aid 4632. Costs 3 tears.
local tears = Action()
function tears.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission14) == 1 and player:getStorageValue(G.Mission15) < 1 and target:getActionId() == 4632 then
		player:setStorageValue(G.Mission15, 1)
		player:say("The dragon tears glow and disappear. The old powers are appeased.", TALKTYPE_MONSTER_SAY)
		item:remove(3)
	end
	return true
end
tears:id(19084)
tears:register()

-- Mission 17 -> 19: bones (item 19090) on aid 4633. Grants hallowed bone.
local bones = Action()
function bones.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission17) == 1 and player:getStorageValue(G.Mission19) < 1 and target:getActionId() == 4633 then
		player:setStorageValue(G.Mission19, 1)
		player:addItem(19089, 1)
		item:remove(1)
	end
	return true
end
bones:id(19090)
bones:register()

-- Mission 19 -> 20: hallowed bone (item 19089) on aid 4634.
local hallowed = Action()
function hallowed.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission19) == 1 and player:getStorageValue(G.Mission20) < 1 and target:getActionId() == 4634 then
		player:setStorageValue(G.Mission20, 1)
		player:say("The flames roar and eat the bone hungrily. The Dark Lord is satisfied with your gift", TALKTYPE_MONSTER_SAY)
		item:remove(1)
	end
	return true
end
hallowed:id(19089)
hallowed:register()

-- Mission 20 -> 25: statue (aid 4636).
local statue = Action()
function statue.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission20) >= 1 and player:getStorageValue(G.Mission25) < 1 then
		player:setStorageValue(G.Mission25, 1)
		player:say("<BOOOOOOOONGGGGGG> A slow throbbing, like blood pulsing, runs through the floor.", TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_SOUND_GREEN)
	end
	return true
end
statue:aid(4636)
statue:register()

-- Mission 23 -> 24: blood tincture (item 18928) on aid 4635.
local tincture = Action()
function tincture.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission23) == 1 and player:getStorageValue(G.Mission24) < 1 and target:getActionId() == 4635 then
		player:setStorageValue(G.Mission24, 1)
		player:say("You crash the vial and spill the blood tincture. This altar is anointed.", TALKTYPE_MONSTER_SAY)
		item:remove(1)
	end
	return true
end
tincture:id(18928)
tincture:register()

-- Mission 27 -> 28: chalk (item 18930) on aid 4637. Creates ashes 19129.
local chalk = Action()
function chalk.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission27) == 1 and player:getStorageValue(G.Mission28) < 1 and target:getActionId() == 4637 then
		player:setStorageValue(G.Mission28, 1)
		player:say("The flame wavers as it engulfs the chalk. Strange ashes appear beside it.", TALKTYPE_MONSTER_SAY)
		Game.createItem(19129, 1, Position(32983, 32376, 11))
		item:remove(1)
	end
	return true
end
chalk:id(18930)
chalk:register()

-- Mission 28 -> 29: ashes (item 19129) on aid 4638.
local ashes = Action()
function ashes.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission28) == 1 and player:getStorageValue(G.Mission29) < 1 and target:getActionId() == 4638 then
		player:setStorageValue(G.Mission29, 1)
		player:say("The ashes swirl with a life of their own, mixing with the sparks of the altar.", TALKTYPE_MONSTER_SAY)
		item:remove(1)
	end
	return true
end
ashes:id(19129)
ashes:register()

-- Mission 31: key (item 19166) on aid 4639. Transforms statue 9624 -> 9625.
local key = Action()
function key.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission31) == 1 and target:getActionId() == 4639 then
		player:say("<swoosh> <oomph> <cough, cough>", TALKTYPE_MONSTER_SAY)
		item:remove(1)
		local statueTile = Tile(Position(33071, 32442, 11))
		local oldStatue = statueTile and statueTile:getItemById(9624)
		if oldStatue then
			oldStatue:transform(9625)
		end
	end
	return true
end
key:id(19166)
key:register()

-- Mission 31 -> 32: candles (item 19132) on aid 4640. Grants 3 tallow candles.
local candles = Action()
function candles.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if player:getStorageValue(G.Mission31) == 1 and player:getStorageValue(G.Mission32) < 1 and target:getActionId() == 4640 then
		player:setStorageValue(G.Mission32, 1)
		player:say("Reading the parchment, you identify three human tallow candles and pocket them.", TALKTYPE_MONSTER_SAY)
		player:addItem(18931, 3)
		item:remove(1)
	end
	return true
end
candles:id(19132)
candles:register()

-- Mission 32 -> 32a -> 32b -> 33: tallow candle (item 18931) used ON the
-- monk statues (target aids 4641/4642/4643, in order). Bound by the USED
-- itemid, not by the target aids (use-with fires the used item's action).
local monkSteps = {
	[4641] = { from = G.Mission32, to = G.Mission32a, text = "Shadows rise and engulf the candle. The statue flickers in an unearthly light." },
	[4642] = { from = G.Mission32a, to = G.Mission32b, text = "The shadows of the statue swallow the candle hungrily." },
	[4643] = { from = G.Mission32b, to = G.Mission33, text = "A shade emerges and snatches the candle from your hands." },
}
local monks = Action()
function monks.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local step = monkSteps[target:getActionId()]
	if step and player:getStorageValue(step.from) == 1 and player:getStorageValue(step.to) < 1 then
		player:setStorageValue(step.to, 1)
		player:say(step.text, TALKTYPE_MONSTER_SAY)
		item:remove(1)
	end
	return true
end
monks:id(18931)
monks:register()

-- Mission 36 -> 36a -> 37: blood vial (item 19100) used ON target aids
-- 4644/4645. Bound by the USED itemid.
local bloodSteps = {
	[4644] = { from = G.Mission36, to = G.Mission36a, grant = 19101, text = "The blood in the vial is of a deep, ruby red." },
	[4645] = { from = G.Mission36a, to = G.Mission37, grant = 19102, text = "The blood in the vial is of a strange colour, as if tainted." },
}
local blood = Action()
function blood.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local step = bloodSteps[target:getActionId()]
	if step and player:getStorageValue(step.from) == 1 and player:getStorageValue(step.to) < 1 then
		player:setStorageValue(step.to, 1)
		player:say(step.text, TALKTYPE_MONSTER_SAY)
		player:addItem(step.grant, 1)
		item:remove(1)
	end
	return true
end
blood:id(19100)
blood:register()

-- Mission 38 -> 38a -> 38b -> 38c -> 39: pyramid (item 19133) used ON target
-- aids 4646/4647/4648/4649 (in order). Bound by the USED itemid.
local pyramidSteps = {
	[4646] = { from = G.Mission38, to = G.Mission38a },
	[4647] = { from = G.Mission38a, to = G.Mission38b },
	[4648] = { from = G.Mission38b, to = G.Mission38c },
	[4649] = { from = G.Mission38c, to = G.Mission39 },
}
local pyramids = Action()
function pyramids.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local step = pyramidSteps[target:getActionId()]
	if step and player:getStorageValue(step.from) == 1 and player:getStorageValue(step.to) < 1 then
		player:setStorageValue(step.to, 1)
		player:say("<sizzle> <fizz>", TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_ENERGYHIT)
	end
	return true
end
pyramids:id(19133)
pyramids:register()

-- Mission 39 -> 40: lever (aid 4650).
local palanca = Action()
function palanca.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission39) == 1 and player:getStorageValue(G.Mission40) < 1 then
		player:setStorageValue(G.Mission40, 1)
		player:say("<sizzle> <fizz>", TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_ENERGYHIT)
	end
	return true
end
palanca:aid(4650)
palanca:register()

-- Mission 45 -> 46 -> 47 -> 48: inscriptions (aids 4651/4652/4653, in order).
local inscriptionSteps = {
	[4651] = { from = G.Mission45, to = G.Mission46, text = "The words seem to breathe, stangely. One word stays in your mind: bronze" },
	[4652] = { from = G.Mission46, to = G.Mission47, text = "The words seem to glow slightly. A name fixes in your mind: Takesha Antishu" },
	[4653] = { from = G.Mission47, to = G.Mission48, text = "The words seem to flutter. One word stays in your mind: floating" },
}
local function inscriptionsOnUse(player, item, fromPosition, target, toPosition, isHotkey)
	local step = inscriptionSteps[item:getActionId()]
	if step and player:getStorageValue(step.from) == 1 and player:getStorageValue(step.to) < 1 then
		player:setStorageValue(step.to, 1)
		player:say(step.text, TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_ENERGYHIT)
	end
	return true
end
for aid, _ in pairs(inscriptionSteps) do
	local action = Action()
	action.onUse = inscriptionsOnUse
	action:aid(aid)
	action:register()
end

-- Mission 52 -> 53, and 53 -> 55: second key (item 19173) on aid 4661.
local key2 = Action()
function key2.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	if target:getActionId() ~= 4661 then
		return true
	end
	if player:getStorageValue(G.Mission52) == 1 and player:getStorageValue(G.Mission53) < 1 then
		player:setStorageValue(G.Mission53, 1)
		player:say("An invisible hand pulls you inside.", TALKTYPE_MONSTER_SAY)
		player:teleportTo(Position(33011, 32392, 10))
		fromPosition:sendMagicEffect(CONST_ME_POFF)
	elseif player:getStorageValue(G.Mission53) == 1 then
		player:setStorageValue(G.Mission55, 1)
		player:say("Get out of my room!", TALKTYPE_MONSTER_SAY)
		player:teleportTo(Position(33008, 32392, 10))
		fromPosition:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end
key2:id(19173)
key2:register()

-- Mission 53 -> 54 (+55): scroll (aid 4662).
local scroll = Action()
function scroll.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission53) == 1 and player:getStorageValue(G.Mission54) < 1 then
		player:setStorageValue(G.Mission54, 1)
		player:setStorageValue(G.Mission55, 1)
		player:say("Somebody left a card. It says: Looking for the scroll? Come find me. Take the stairs next to the students. Dorm.", TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end
scroll:aid(4662)
scroll:register()

-- Mission 59 -> 60: necromancer cape (item 19148, used on self).
local cape = Action()
function cape.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission59) == 1 and player:getStorageValue(G.Mission60) < 1 then
		player:setStorageValue(G.Mission60, 1)
		player:say("You now look like a Necromancer.", TALKTYPE_MONSTER_SAY)
		fromPosition:sendMagicEffect(CONST_ME_POFF)
		item:remove(1)
	end
	return true
end
cape:id(19148)
cape:register()

-- Mission 61 -> 62 -> 63 -> 64 -> 65 -> 66: second pyramid (item 18932)
-- used ON target aids 4663/4664/4665/4666/4667 (in order). Klonera's
-- fromaid bind is commented out; the live bind is the used itemid +
-- target aids. Bound by the USED itemid.
local pyramid2Steps = {
	[4663] = { from = G.Mission61, to = G.Mission62 },
	[4664] = { from = G.Mission62, to = G.Mission63 },
	[4665] = { from = G.Mission63, to = G.Mission64 },
	[4666] = { from = G.Mission64, to = G.Mission65 },
	[4667] = { from = G.Mission65, to = G.Mission66 },
}
local pyramids2 = Action()
function pyramids2.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target then
		return false
	end
	local step = pyramid2Steps[target:getActionId()]
	if step then
		if player:getStorageValue(step.from) == 1 and player:getStorageValue(step.to) < 1 then
			player:setStorageValue(step.to, 1)
			player:say("<screeeech> <squeak> <squeaaaaal>", TALKTYPE_MONSTER_SAY)
		else
			player:say("Mission already completed here!", TALKTYPE_MONSTER_SAY)
		end
	end
	return true
end
pyramids2:id(18932)
pyramids2:register()

-- Mission 67 -> 68: box (uid 4663). Grants incantation fragment.
local caixa = Action()
function caixa.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission67) == 1 and player:getStorageValue(G.Mission68) < 1 then
		player:setStorageValue(G.Mission68, 1)
		player:say("You have found an incantation fragment.", TALKTYPE_MONSTER_SAY)
		player:addItem(18933, 1)
	end
	return true
end
caixa:uid(4663)
caixa:register()

-- Bookcase step: bookshelf (aid 4669). Klonera raw key 157443 -> Bookcase
-- (44285); see BOOKCASE NOTE in the header.
local estante = Action()
function estante.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Bookcase) < 1 then
		player:setStorageValue(G.Bookcase, 1)
		player:addItem(19158, 1)
		player:say("You have found a crumpled paper.", TALKTYPE_MONSTER_SAY)
	else
		player:say("You've picked up here.", TALKTYPE_MONSTER_SAY)
	end
	return true
end
estante:aid(4669)
estante:register()

-- Mission 73 -> 74: sacrifice scroll (item 18934). Klonera's live branch is
-- a no-op bug (checks Mission74==1, sets Mission74=1); this port adopts
-- Klonera's own commented fallback (Mission73==1 -> Mission74=1). The
-- "Teste" debug fallback is dropped: without Mission73 the use is a silent
-- no-op and consumes nothing. Spawns a Chicken at the skull's old tile.
-- FORCE FLAG (run54, 2026-11-12): createMonster(..., false, true).
-- The skull tile (33015,32418,11) and all 8 neighbours have ground
-- 101 earth / 373-382 stone wall, whose OTB entries are blockSolid +
-- immovable (all three OTBs agree: serving, .bak, OTG, Angelion).
-- Tile::queryAdd (src/tile.cpp:730-734) rejects creature placement on
-- such ground even with FLAG_IGNOREBLOCKITEM, so the default call
-- returns nil silently and no chicken ever appears (proven: pass2g
-- run5 B12 + diags 2/3/5 all fired M74 with no chicken; /m Chicken
-- one tile over landed on 354 muddy floor, flags 0x00, and worked).
-- force=true is the engine's own bypass (map.placeCreature honours
-- forceLogin) and keeps the exact Klonera position.
local sacrifici = Action()
function sacrifici.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(G.Mission73) == 1 and player:getStorageValue(G.Mission74) < 1 then
		local skullTile = Tile(Position(33015, 32418, 11))
		local skull = skullTile and skullTile:getItemById(19160)
		if skull then
			skull:remove(1)
		end
		player:say("The scroll burns to dust. The magic stutters. Omrabas' soul flees to his old hideaway.", TALKTYPE_MONSTER_SAY)
		item:remove(1)
		player:setStorageValue(G.Mission74, 1)
		Game.createMonster("Chicken", Position(33015, 32418, 11), false, true)
	end
	return true
end
sacrifici:id(18934)
sacrifici:register()
