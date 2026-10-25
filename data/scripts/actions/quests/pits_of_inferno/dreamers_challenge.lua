-- Dreamer's Challenge switches — QUEST IMPLEMENTATION BATCH 2.
--
-- Action handlers for the Dreamer's Challenge switch triggers that POI
-- Batch 1 mapped but deliberately did not write (they are a separate quest,
-- not POI). Authority: readiness/QUEST-INVENTORY-2026-10-25/poi-batch/
-- MAPPING.md section 3 (positions, mechanisms, remaps); mechanisms ported
-- from orts2 data/scripts/quests/missions/dreamer_challenge.lua (logic
-- ported, code never copied) and the TibiaWiki Dreamer's Challenge
-- walkthrough. No foreign storage key is imported.
--
-- Scope (14 handlers' worth, 13 switch triggers + 1 item-use handler):
--   uid 2004  stoneTeleport lever (wells + sacrifices + stone/teleport)
--   uid 2246-2249  walls levers (south / west / east / north drops)
--   uid 2272  ticTac lever (create X/O tokens)
--   uid 3041-3043, 3045-3047  documentsLevers (diamond -> document)
--   aid 8033  ticTacTeleport (pillar toggle + token-check teleport)
--   itemids 768/769/770  documents use (nightmare/brotherhood outfits)
--
-- Deliberately NOT in this file (their own batches):
--   * All Dreamer's MoveEvents: stoneTeleport additem (aid 8034) + stepin
--     (aid 9031), ticTeleport stepin (aid 9032), wallsTeleport (uid 9030),
--     tower (uid 3048-3056), carrot (uid 2241-2242), teleports (2250-2255),
--     deathRing (uid 2244) + deathRingTeleport (uid 9234), riddleTeleport
--     (uid 50147), clockTile (aid 9049), bazir/pumin/shortcut tiles, and
--     the riddle stepin/out (aids 2245/2246 — tiles FOUND this batch: 6
--     item-431 tiles each, (32816,32334-32339,9) and (32818-32823,32332,9);
--     presence now confirmed for the movement batch).
--   * POI triggers (poi_native_switches.lua), Thais exhibition (50030-50056),
--     UNPROVEN POI switches (2025-2028, 3300-3302, 3304, 50105, 50106, 50057).
--
-- Fork remaps applied (orts2/zimbadev id -> our id; see MAPPING.md section 6):
--   levers 1945/1946 -> switches 2772/2773 (our 1945/1946 are mills)
--   created teleport 1387 -> 1949 (our 1387 is "ornamented wall")
--   diamond 2145 -> 3028 "small diamond" (our 2145 is "slits")
--   documents 7844/7845/7846 -> 768/769/770 (follower/officer/leader)
--   pillars 1515 -> 2153 "marble pillar"; crack 6299 -> 6298 "cracks"
--   (our 6299 is "death ring"); walls 1025-1030 -> read off the tile at
--   runtime (1270-1275 "brick wall" range), never hardcoded
--   wells 3729-3732 -> 2094-2097 "dried well" (see deviation below)
--   sacrifice ids ported verbatim: 2016 "sign", 2168 "stone railing",
--   6300 "death ring", 1487 "stone wall" (positions match orts2 exactly)
--   tokens 2638/2639 kept (our names "wall mirror"/"picture" — the
--   ticTacTeleport check only cares about presence by id)
--
-- Deviations from orts2, deliberate and documented:
--   1. Well visual flip SKIPPED in stoneTeleport: orts2 flips wells
--      3729-3732 <-> 3733-3736, but our fork has no filled-well counterpart
--      (2098-2101 are "poison well", never transform into those). The lever
--      flip + sacrifice check + stone/teleport creation are unchanged.
--   2. ticTacTeleport sets aid 9032 on the created teleport. orts2 creates
--      the teleport without an aid, which would leave it inert — the
--      movement batch's ticTeleport stepin (aid 9032) needs the aid to fire.
--   3. Faction progress uses the fork's native keys, which the serving
--      Dream/Bone Master NPC dialogue already sets (verified in
--      data/npc/crystalserver/quests/the_dream_master.lua and
--      the_bone_master.lua): Storage.Quest.U7_9.NightmareOutfits.Outfits
--      (41012) and Storage.Quest.U7_9.BrotherhoodOutfits.Outfits (41015).
--      Base outfit needs >= 1, addon 1 needs >= 2, addon 2 needs >= 3,
--      exactly as orts2 gates on its OutfitQuest keys.
--   4. Pre-transform lever id is captured with getId() BEFORE transforming.
--      (orts2 reads item.itemid, a snapshot this engine does not support.)
--
-- Fork conventions honoured: Action() with :uid()/:aid()/:id() bindings
-- only; getId()/getUniqueId() only (never item.itemid/item.uid — this
-- engine does not support property access); switches are 2772/2773.
--
-- Verification owed (in-game, after the twin gate): every mechanism below —
-- documentsLever diamond consumption + document creation + 4 s revert;
-- documents use for both factions at each tier; stoneTeleport with all 4
-- sacrifices present vs missing; walls drops + 7 s respawn + 8 s revert;
-- ticTac token creation; ticTacTeleport pillar toggle + teleport creation
-- only when all 9 tokens are present. Outfit lookTypes 268/269/278/279 are
-- real-Tibia values (nightmare male/female, brotherhood male/female);
-- server-side addOutfit does not validate them, so confirm visually
-- in-game that the outfits render.

local LEVER_OFF, LEVER_ON = 2772, 2773
local DIAMOND = 3028
local TELEPORT = 1949
local STONE_WALL = 1355
local PILLAR = 2153
local CRACK = 6298

local function tileAt(x, y, z)
    return Tile(Position(x, y, z))
end

local function itemAt(x, y, z, id)
    local tile = tileAt(x, y, z)
    return tile and tile:getItemById(id) or nil
end

local function revertLever(pos)
    local tile = tileAt(pos[1], pos[2], pos[3])
    local sw = tile and tile:getItemById(LEVER_ON)
    if sw then
        sw:transform(LEVER_OFF)
    end
end

-- ---------------------------------------------------------------------------
-- documentsLever: uid 3041-3043, 3045-3047.
-- Diamond on the altar tile -> document on the altar, lever reverts after 4 s.
-- Altar positions are the orts2-exact ones (3043's switch sits 1 south of
-- orts2's switch position, but its altar is the orts2 altar — bind by uid,
-- use the altar table).
-- ---------------------------------------------------------------------------
local DOCUMENT_ALTARS = {
    [3041] = { altar = {32836, 32221, 14}, doc = 768, switch = {32837, 32221, 14} },
    [3042] = { altar = {32837, 32229, 14}, doc = 770, switch = {32836, 32229, 14} },
    [3043] = { altar = {32833, 32225, 14}, doc = 769, switch = {32833, 32224, 14} },
    [3045] = { altar = {32784, 32222, 14}, doc = 768, switch = {32785, 32222, 14} },
    [3046] = { altar = {32785, 32230, 14}, doc = 770, switch = {32784, 32230, 14} },
    [3047] = { altar = {32781, 32226, 14}, doc = 769, switch = {32781, 32225, 14} },
}

local documentsLever = Action()

function documentsLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= LEVER_OFF then
        return true
    end
    local row = DOCUMENT_ALTARS[item:getUniqueId()]
    if not row then
        return true
    end
    local a = row.altar
    local diamond = itemAt(a[1], a[2], a[3], DIAMOND)
    if diamond then
        diamond:remove(1)
        Position(a[1], a[2], a[3]):sendMagicEffect(CONST_ME_TELEPORT)
        Game.createItem(row.doc, 1, Position(a[1], a[2], a[3]))
        item:transform(LEVER_ON)
        addEvent(revertLever, 4 * 1000, row.switch)
    end
    return true
end

documentsLever:uid(3041, 3042, 3043, 3045, 3046, 3047)
documentsLever:register()

-- ---------------------------------------------------------------------------
-- documents use: itemids 768 (base), 769 (addon 1), 770 (addon 2).
-- Grants nightmare outfit (268 male / 269 female) or brotherhood outfit
-- (278 male / 279 female), whichever faction's progress is higher.
-- ---------------------------------------------------------------------------
local NIGHTMARE_OUTFITS = { male = 268, female = 269 }
local BROTHERHOOD_OUTFITS = { male = 278, female = 279 }
local NIGHTMARE_KEY = Storage.Quest.U7_9.NightmareOutfits.Outfits
local BROTHERHOOD_KEY = Storage.Quest.U7_9.BrotherhoodOutfits.Outfits

local DOCUMENTS = {
    [768] = { addon = nil, storageValue = 1, msg = "outfit" },
    [769] = { addon = 1, storageValue = 2, msg = "first" },
    [770] = { addon = 2, storageValue = 3, msg = "second" },
}

local documents = Action()

function documents.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local doc = DOCUMENTS[item:getId()]
    if not doc then
        return true
    end
    local nightmare = player:getStorageValue(NIGHTMARE_KEY)
    local brotherhood = player:getStorageValue(BROTHERHOOD_KEY)
    local outfit = NIGHTMARE_OUTFITS
    local faction = "nightmare"
    if brotherhood > nightmare then
        outfit = BROTHERHOOD_OUTFITS
        faction = "brotherhood"
    end
    local sexOutfit = player:getSex() == PLAYERSEX_FEMALE and outfit.female or outfit.male
    if doc.addon then
        if player:hasOutfit(sexOutfit) then
            if not player:hasOutfit(sexOutfit, doc.addon) then
                if nightmare >= doc.storageValue or brotherhood >= doc.storageValue then
                    player:addOutfitAddon(outfit.female, doc.addon)
                    player:addOutfitAddon(outfit.male, doc.addon)
                    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have received the " .. doc.msg .. " " .. faction .. " addon!")
                    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
                    item:remove(1)
                else
                    return false
                end
            else
                player:sendCancelMessage("You have already obtained this addon!")
            end
        else
            return false
        end
    else
        if not player:hasOutfit(sexOutfit) then
            if nightmare >= 1 or brotherhood >= 1 then
                player:addOutfit(outfit.female)
                player:addOutfit(outfit.male)
                player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have received the " .. faction .. " outfit!")
                player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
                item:remove(1)
            else
                return false
            end
        else
            player:sendCancelMessage("You have already obtained this outfit!")
        end
    end
    return true
end

documents:id(768, 769, 770)
documents:register()

-- ---------------------------------------------------------------------------
-- stoneTeleport lever: uid 2004.
-- Toggle flip; on off->on with all 4 sacrifices present, remove the
-- sandstone wall and create the 1949 teleport (aid 9031, whose stepin half
-- belongs to the movement batch). Well visual flip skipped (see header).
-- ---------------------------------------------------------------------------
local SACRIFICES = {
    {32878, 32270, 14, 2016},
    {32881, 32267, 14, 2168},
    {32881, 32273, 14, 6300},
    {32884, 32270, 14, 1487},
}
local STONE_POS = {32881, 32270, 14}

local stoneTeleport = Action()

function stoneTeleport.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local wasOff = item:getId() == LEVER_OFF
    item:transform(wasOff and LEVER_ON or LEVER_OFF)
    if not wasOff then
        return true
    end
    for _, s in ipairs(SACRIFICES) do
        if not itemAt(s[1], s[2], s[3], s[4]) then
            return true
        end
    end
    local stone = itemAt(STONE_POS[1], STONE_POS[2], STONE_POS[3], STONE_WALL)
    if stone then
        stone:remove()
    end
    if not itemAt(STONE_POS[1], STONE_POS[2], STONE_POS[3], TELEPORT) then
        local tp = Game.createItem(TELEPORT, 1, Position(STONE_POS[1], STONE_POS[2], STONE_POS[3]))
        if tp then
            tp:setActionId(9031)
        end
    end
    return true
end

stoneTeleport:uid(2004)
stoneTeleport:register()

-- ---------------------------------------------------------------------------
-- ticTac lever: uid 2272. Off->on creates both tokens on the board start
-- tile; on->off just flips back (no tokens).
-- ---------------------------------------------------------------------------
local TICTAC_TILE = {32838, 32264, 14}

local ticTac = Action()

function ticTac.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local wasOff = item:getId() == LEVER_OFF
    item:transform(wasOff and LEVER_ON or LEVER_OFF)
    if wasOff then
        Game.createItem(2638, 1, Position(TICTAC_TILE[1], TICTAC_TILE[2], TICTAC_TILE[3]))
        Game.createItem(2639, 1, Position(TICTAC_TILE[1], TICTAC_TILE[2], TICTAC_TILE[3]))
        Position(TICTAC_TILE[1], TICTAC_TILE[2], TICTAC_TILE[3]):sendMagicEffect(CONST_ME_MAGIC_BLUE)
    end
    return true
end

ticTac:uid(2272)
ticTac:register()

-- ---------------------------------------------------------------------------
-- ticTacTeleport: aid 8033 (both switches fire the same handler).
-- Toggle pillars on the row, then if all 9 token positions hold their
-- tokens: off->on turns the crack into a teleport (aid 9032, whose stepin
-- half belongs to the movement batch); on->off turns it back into a crack.
-- ---------------------------------------------------------------------------
local PILLAR_ROW = { x1 = 32835, x2 = 32838, y = 32285, z = 14 }
local TICTAC_TELEPORT_TILE = {32836, 32288, 14}
local TOKEN_CHECKS = {
    {32845, 32264, 14, 2639},
    {32843, 32266, 14, 2639},
    {32843, 32268, 14, 2639},
    {32845, 32268, 14, 2639},
    {32844, 32267, 14, 2639},
    {32840, 32269, 14, 2639},
    {32841, 32269, 14, 2638},
    {32840, 32268, 14, 2638},
    {32842, 32267, 14, 2638},
}

local ticTacTeleport = Action()

function ticTacTeleport.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local wasOff = item:getId() == LEVER_OFF
    item:transform(wasOff and LEVER_ON or LEVER_OFF)
    for x = PILLAR_ROW.x1, PILLAR_ROW.x2 do
        local pillar = itemAt(x, PILLAR_ROW.y, PILLAR_ROW.z, PILLAR)
        if pillar then
            pillar:remove()
        else
            Game.createItem(PILLAR, 1, Position(x, PILLAR_ROW.y, PILLAR_ROW.z))
        end
    end
    for _, t in ipairs(TOKEN_CHECKS) do
        if not itemAt(t[1], t[2], t[3], t[4]) then
            return true
        end
    end
    local tt = TICTAC_TELEPORT_TILE
    if wasOff then
        local crack = itemAt(tt[1], tt[2], tt[3], CRACK)
        if crack then
            crack:remove()
            local tp = Game.createItem(TELEPORT, 1, Position(tt[1], tt[2], tt[3]))
            if tp then
                tp:setActionId(9032)
            end
        end
    else
        local tp = itemAt(tt[1], tt[2], tt[3], TELEPORT)
        if tp then
            tp:remove()
            Game.createItem(CRACK, 1, Position(tt[1], tt[2], tt[3]))
        end
    end
    return true
end

ticTacTeleport:aid(8033)
ticTacTeleport:register()

-- ---------------------------------------------------------------------------
-- walls levers: uid 2246 (south), 2247 (west), 2248 (east), 2249 (north).
-- Off-only (orts2 returns false when already pulled); walls drop, respawn
-- after 7 s, lever reverts after 8 s. Wall ids are read off each tile at
-- pull time (1270-1275 "brick wall") and re-created with the recorded id.
-- ---------------------------------------------------------------------------
local WALL_IDS = { [1270] = true, [1271] = true, [1272] = true, [1273] = true, [1274] = true, [1275] = true }

local WALLS = {
    [2246] = { switch = {32763, 32291, 14}, tiles = { {32763, 32292, 14}, {32762, 32292, 14}, {32761, 32292, 14} } },
    [2247] = { switch = {32761, 32291, 14}, tiles = { {32760, 32289, 14}, {32760, 32290, 14}, {32760, 32291, 14}, {32760, 32292, 14} } },
    [2248] = { switch = {32763, 32289, 14}, tiles = { {32764, 32292, 14}, {32764, 32291, 14}, {32764, 32290, 14}, {32764, 32289, 14} } },
    [2249] = { switch = {32761, 32289, 14}, tiles = { {32760, 32288, 14}, {32761, 32288, 14}, {32762, 32288, 14}, {32763, 32288, 14}, {32764, 32288, 14} } },
}

local function respawnWall(id, pos)
    local tile = tileAt(pos[1], pos[2], pos[3])
    if tile and not tile:getItemById(id) then
        Game.createItem(id, 1, Position(pos[1], pos[2], pos[3]))
    end
end

local walls = Action()

function walls.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= LEVER_OFF then
        return false
    end
    local row = WALLS[item:getUniqueId()]
    if not row then
        return false
    end
    item:transform(LEVER_ON)
    addEvent(revertLever, 8 * 1000, row.switch)
    for _, p in ipairs(row.tiles) do
        local tile = tileAt(p[1], p[2], p[3])
        if tile then
            for id in pairs(WALL_IDS) do
                local wall = tile:getItemById(id)
                if wall then
                    wall:remove()
                    addEvent(respawnWall, 7 * 1000, id, p)
                    break
                end
            end
        end
    end
    return true
end

walls:uid(2246, 2247, 2248, 2249)
walls:register()
