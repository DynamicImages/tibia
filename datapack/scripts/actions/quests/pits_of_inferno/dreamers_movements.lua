-- Dreamer's Challenge movements — QUEST IMPLEMENTATION BATCH 3.
--
-- MoveEvent halves for the Dreamer's Challenge triggers that POI Batch 1
-- mapped (§3b) and Batch 2 deliberately left to this batch. Authority:
-- readiness/QUEST-INVENTORY-2026-10-25/poi-batch/MAPPING.md §3b +
-- orts2 data/scripts/quests/missions/dreamer_challenge.lua (logic ported,
-- code never copied) + the Batch 2 file's header (dreamers_challenge.lua).
-- No foreign storage key is imported; only fork-native keys already in
-- storages.lua are read or written.
--
-- Scope (this file, and nothing else):
--   carrot stepin (uid 2241, 2242)
--   riddle stepin/stepout (aid 2245, 2246)
--   stoneTeleport additem (aid 8034) + stepin (aid 9031)
--   teleports stepin (uid 2250-2255)
--   ticTeleport stepin (aid 9032)
--   tower stepin (uid 3048-3056)
--   wallsTeleport stepin (uid 9030)
--   deathRing additem (uid 2244) + deathRingTeleport stepin (uid 9234)
--   riddleTeleport stepin (uid 50147)
--   shortcut stepin (aid 8816, 8817)
--
-- Deliberately NOT in this file (each with its reason, not an oversight):
--   * fireBugTeleport (uid 2243): orts2's handler is EMPTY (returns true).
--     Nothing to implement.
--   * clockTile (aid 9049): orts2's handler references undefined
--     `creature`/`player` — it cannot run as written, and onAddItem scope
--     has no player to speak through. Skipped, not guessed. Owed: a fork
--     precedent for a positional say from a moveevent, or a deliberate
--     decision to use a text message instead (mapper call).
--   * bazir tiles (aid 50082, 50083): zimbadev's destinations are
--     zimbadev-space coordinates (490,242,14 etc.) — untransferable to our
--     map. Skipped. Owed: destination rooms identified on OUR map.
--   * pumin teleport (aid 50087): destination is zimbadev-space AND the
--     permission key is unresolved (our fork has ThePitsOfInferno.Pumin
--     41019, ThronePumin 41026, and PlayerStorageKeys
--     .pitsOfInfernoPuminBureaucrats 600571 — which one gates, and at what
--     value, is a throne-batch decision). Skipped. Owed: destination +
--     permission-key semantics.
--
-- ENGINE FACTS this file depends on (verified in this fork, not assumed):
--   * :type("stepin") / :type("stepout") is MANDATORY on every MoveEvent —
--     no :type() means MOVE_EVENT_NONE and the handler never fires.
--   * AddItem handlers bound to an EXISTING tile item (deathRing's 563 tile,
--     stoneTeleport's 431 tiles) MUST use :tileItem(1). Proof in
--     src/movement.cpp: onItemMove fires existing-tile-item events with
--     MOVE_EVENT_ADD_ITEM_ITEMTILE, and registration only converts
--     ADD_ITEM to that type when getTileItem() is true. Without it, the
--     uid/aid-bound additem handler never fires. (dough.lua, the fork's
--     only other additem handler, uses :tileItem(1) for the same reason.)
--   * Action-range binds do NOT shadow MoveEvent binds: quest_reward_common
--     binds Action uids 5000-9000 / 10000-12000, a separate registry from
--     movement. None of this file's uids fall in those ranges anyway, and
--     a repo-wide grep found no existing MoveEvent bind on any trigger
--     used here. Already-bound/shadowed count: 0.
--
-- DESTINATION SAFETY (read before doubting a bounce): the trusted map
-- reader parses several teleport-destination tiles with EMPTY children
-- (live-agreed, not a local-file artifact — e.g. the orts2 temple
-- coordinates and several Dreamer's destinations). Whether those tiles
-- lack ground in-engine or the reader misparses them is UNPROVEN, so every
-- teleport in this file checks Tile:getGround() at runtime first and
-- bounces to fromPosition when the check fails, instead of stranding a
-- player on a groundless tile. Tower checks the destination BEFORE
-- consuming the pearl. If in-game testing shows systematic bounces on a
-- destination, that destination needs remapping — the bounce is the
-- signal, not the failure. In-game landing proofs are owed for EVERY
-- destination in this file.
--
-- Other deviations from orts2, deliberate and documented:
--   * Well transforms SKIPPED in stoneTeleport stepin (Batch 2 precedent:
--     our fork has no filled-well counterpart; 2098-2101 are poison wells).
--     The lever revert (2773 -> 2772) is kept.
--   * Carrot bounce damage via doTargetCombatHealth(0, ...) — the fork's
--     proven combat path (demon_oak.lua cid-0 form). doAreaCombatHealth
--     (orts2's call) is absent from this fork's src.
--   * stoneTeleport stepin checks the destination BEFORE consuming the
--     sacrifices (orts2 consumes first). A failed destination must not eat
--     the sacrifices.
--   * riddleTeleport fixes orts2's undefined-`player` bug
--     (creature:getPlayer() instead of player:getPlayer()).
--   * Shortcut tiles SET their storages (zimbadev shortcut.lua source) —
--     this CORRECTS MAPPING.md §3b, which describes them as bouncing.
--     The bounce, if any, belongs to shortcut DOORS, a separate future row.
--   * Non-player stepins return true (fork pattern), where orts2 sometimes
--     returns false; stepin return values do not gate movement here.
--
-- Fork conventions honoured: MoveEvent() with :uid()/:aid() bindings only;
-- getId()/getUniqueId()/getActionId() only (never item.itemid/item.uid);
-- fork remaps from MAPPING.md §6 (teleport 1387 -> 1949, crack 6299 -> 6298,
-- trees 2722 -> 3636, pearl 5022 -> 5021, carrot 2684 -> 3595, pillars
-- 1515 -> 2153, walls 1025-1030 -> read off the tile, never hardcoded).
--
-- Verification owed (in-game, after the twin gate): every destination
-- landing in this file; carrot with/without carrot; riddle row shifts
-- (Tile:getDownItemCount/getTopItemCount/getThing are engine API, unused
-- elsewhere in-tree — confirm the shifts move the right items); stone
-- additem path (sacrifices placed after the lever pull); wallsTeleport
-- back/forward gating; tower at each tier for both factions; pillow puzzle
-- accept/reject/shuffle; shortcut storage sets.

local TELEPORT = 1949
local CARROT = 3595
local PEARL = 5021
local STONE_WALL = 1355
local CRACK = 6298
local DEATH_RING = 6300
local OLD_TREE = 3636

local NIGHTMARE_KEY = Storage.Quest.U7_9.NightmareOutfits.Outfits
local BROTHERHOOD_KEY = Storage.Quest.U7_9.BrotherhoodOutfits.Outfits
local SHORTCUT_HUB_KEY = Storage.Quest.U7_9.ThePitsOfInferno.ShortcutHubDoor
local SHORTCUT_LEVER_KEY = Storage.Quest.U7_9.ThePitsOfInferno.ShortcutLeverDoor

local function tileAt(x, y, z)
    return Tile(Position(x, y, z))
end

local function itemAt(x, y, z, id)
    local tile = tileAt(x, y, z)
    return tile and tile:getItemById(id) or nil
end

-- Destination is safe to land on: tile exists and has a ground item.
local function groundOk(pos)
    local tile = tileAt(pos[1], pos[2], pos[3])
    return tile ~= nil and tile:getGround() ~= nil
end

local function bounce(player, fromPosition)
    player:teleportTo(fromPosition)
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
end

local function stepTo(player, dest, fromPosition)
    if groundOk(dest) then
        player:teleportTo(Position(dest[1], dest[2], dest[3]))
        player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
        return true
    end
    bounce(player, fromPosition)
    return false
end

-- ---------------------------------------------------------------------------
-- carrot: uid 2241 / 2242 stepin.
-- 2241: carrot carried -> consume 1, teleport forward; else bounce + fire
-- damage. 2242: teleport back. Destinations ground-checked (see header).
-- ---------------------------------------------------------------------------
local CARROT_DEST = {
    [2241] = {32861, 32235, 9},
    [2242] = {32861, 32240, 9},
}

local carrot = MoveEvent()

function carrot.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    local uid = item:getUniqueId()
    if uid == 2241 then
        if player:getItemCount(CARROT) > 0 then
            if not groundOk(CARROT_DEST[2241]) then
                bounce(player, fromPosition)
                return true
            end
            player:removeItem(CARROT, 1)
            player:teleportTo(Position(32861, 32235, 9))
        else
            player:teleportTo(fromPosition)
            doTargetCombatHealth(0, player, COMBAT_FIREDAMAGE, -20, -10, CONST_ME_HITBYFIRE)
        end
    elseif uid == 2242 then
        stepTo(player, CARROT_DEST[2242], fromPosition)
        return true
    else
        return true
    end
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    return true
end

carrot:type("stepin")
carrot:uid(2241, 2242)
carrot:register()

-- ---------------------------------------------------------------------------
-- riddle: aid 2245 / 2246 stepin + stepout.
-- Tiles verified on live: 2245 = 6 item-431 tiles at x32816, y32334-32339,
-- z9; 2246 = 6 item-431 tiles at y32332, x32818-32823, z9. Aid and uid are
-- separate namespaces: aid 2246 here is NOT uid 2246 (walls lever).
-- Stepin: tile -> 425, shift the row's items; stepout: tile -> 426.
-- (The tile never returns to 431 — that is the reference behavior; the aid
-- survives transforms, so the handlers keep firing.)
-- ---------------------------------------------------------------------------
local riddleIn = MoveEvent()

function riddleIn.onStepIn(creature, item, position, fromPosition)
    item:transform(425)
    local index = item:getActionId() == 2245 and 'x' or 'y'
    local new_position = Position(position.x, position.y, position.z)
    for i = 1, 6 do
        new_position[index] = position[index] + 2 + i - 1
        local tile = Tile(new_position)
        if tile then
            local itemCount = tile:getDownItemCount()
            if itemCount > 0 then
                new_position[index] = position[index] + 2 + i % 6
                local thing = tile:getThing(tile:getTopItemCount() + tile:getCreatureCount() + itemCount)
                if thing then
                    thing:moveTo(new_position)
                end
            end
        end
    end
    return true
end

riddleIn:type("stepin")
riddleIn:aid(2245, 2246)
riddleIn:register()

local riddleOut = MoveEvent()

function riddleOut.onStepOut(creature, item, position, fromPosition)
    item:transform(426)
    return true
end

riddleOut:type("stepout")
riddleOut:aid(2245, 2246)
riddleOut:register()

-- ---------------------------------------------------------------------------
-- stoneTeleport additem: aid 8034 (the 4 sacrifice tiles).
-- Any additem to a sacrifice tile re-checks: all 4 sacrifices present ->
-- remove the sandstone wall, create the 1949 teleport (aid 9031) if absent.
-- :tileItem(1) is REQUIRED (see header: engine ITEMTILE dispatch).
-- ---------------------------------------------------------------------------
local SACRIFICES = {
    {32878, 32270, 14, 2016},
    {32881, 32267, 14, 2168},
    {32881, 32273, 14, 6300},
    {32884, 32270, 14, 1487},
}
local STONE_POS = {32881, 32270, 14}

local function sacrificesPresent()
    for _, s in ipairs(SACRIFICES) do
        if not itemAt(s[1], s[2], s[3], s[4]) then
            return false
        end
    end
    return true
end

local stoneAdd = MoveEvent()

function stoneAdd.onAddItem(moveitem, tileitem, position)
    if not sacrificesPresent() then
        return true
    end
    local stone = itemAt(STONE_POS[1], STONE_POS[2], STONE_POS[3], STONE_WALL)
    if stone then
        stone:remove()
    end
    if not itemAt(STONE_POS[1], STONE_POS[2], STONE_POS[3], TELEPORT) then
        local tp = Game.createItem(TELEPORT, 1, Position(STONE_POS[1], STONE_POS[2], STONE_POS[3]))
        if tp then
            tp:setActionId(9031)
            Position(STONE_POS[1], STONE_POS[2], STONE_POS[3]):sendMagicEffect(CONST_ME_MAGIC_BLUE)
        end
    end
    return true
end

stoneAdd:type("additem")
stoneAdd:aid(8034)
stoneAdd:tileItem(1)
stoneAdd:register()

-- ---------------------------------------------------------------------------
-- stoneTeleport stepin: aid 9031 (the created teleport).
-- Destination checked BEFORE consuming (see header). Missing sacrifices ->
-- bounce. Else consume sacrifices, teleport, close the passage (teleport
-- becomes sandstone wall), revert the lever. Well transforms skipped (no
-- filled-well counterpart in this fork).
-- ---------------------------------------------------------------------------
local STONE_DEST = {32920, 32296, 13}
local STONE_LEVER = {32873, 32263, 14}

local stoneStep = MoveEvent()

function stoneStep.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    if not groundOk(STONE_DEST) then
        bounce(player, fromPosition)
        return true
    end
    if not sacrificesPresent() then
        bounce(player, fromPosition)
        return true
    end
    for _, s in ipairs(SACRIFICES) do
        local sacrifice = itemAt(s[1], s[2], s[3], s[4])
        if sacrifice then
            sacrifice:remove()
        end
    end
    player:teleportTo(Position(STONE_DEST[1], STONE_DEST[2], STONE_DEST[3]))
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    item:transform(STONE_WALL)
    local lever = itemAt(STONE_LEVER[1], STONE_LEVER[2], STONE_LEVER[3], 2773)
    if lever then
        lever:transform(2772)
    end
    return true
end

stoneStep:type("stepin")
stoneStep:aid(9031)
stoneStep:register()

-- ---------------------------------------------------------------------------
-- teleports: uid 2250-2255 stepin (orts2 destinations, ground-checked).
-- ---------------------------------------------------------------------------
local TELEPORT_DEST = {
    [2250] = {32915, 32263, 14},
    [2251] = {32946, 32270, 13},
    [2252] = {32976, 32270, 14},
    [2253] = {32933, 32282, 13},
    [2254] = {32753, 32344, 14},
    [2255] = {32753, 32344, 14},
}

local teleports = MoveEvent()

function teleports.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    local dest = TELEPORT_DEST[item:getUniqueId()]
    if not dest then
        return true
    end
    stepTo(player, dest, fromPosition)
    return true
end

teleports:type("stepin")
teleports:uid(2250, 2251, 2252, 2253, 2254, 2255)
teleports:register()

-- ---------------------------------------------------------------------------
-- ticTeleport stepin: aid 9032 (teleport created by Batch 2's ticTacTeleport).
-- Destination checked BEFORE any state change: a failed check leaves the
-- teleport, levers and tokens untouched for a retry. On success: teleport
-- becomes a crack again, both 8033 levers revert, tokens cleared.
-- ---------------------------------------------------------------------------
local TIC_DEST = {32874, 32275, 14}
local TIC_TILE = {32836, 32288, 14}
local TIC_LEVERS = { {32836, 32278, 14}, {32834, 32285, 14} }
local TIC_TOKENS = {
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

local ticStep = MoveEvent()

function ticStep.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    if not groundOk(TIC_DEST) then
        bounce(player, fromPosition)
        return true
    end
    local tp = itemAt(TIC_TILE[1], TIC_TILE[2], TIC_TILE[3], TELEPORT)
    if tp then
        tp:remove()
        Game.createItem(CRACK, 1, Position(TIC_TILE[1], TIC_TILE[2], TIC_TILE[3]))
    end
    for _, l in ipairs(TIC_LEVERS) do
        local lever = itemAt(l[1], l[2], l[3], 2773)
        if lever then
            lever:transform(2772)
        end
    end
    for _, t in ipairs(TIC_TOKENS) do
        local token = itemAt(t[1], t[2], t[3], t[4])
        if token then
            token:remove()
        end
    end
    player:teleportTo(Position(TIC_DEST[1], TIC_DEST[2], TIC_DEST[3]))
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    return true
end

ticStep:type("stepin")
ticStep:aid(9032)
ticStep:register()

-- ---------------------------------------------------------------------------
-- tower: uid 3048-3056 stepin (1949 tiles stacked at z4/5/6).
-- Faction tier (Nightmare OR Brotherhood >= value) + orichalcum pearl (1)
-- -> town/dream destination; else bounce. Destination ground-checked
-- BEFORE the pearl is consumed. Temple coordinates are orts2's — they
-- parse with empty children under the map reader (see header), so landing
-- proofs are owed per destination; a bounce here means remap, not retry.
-- ---------------------------------------------------------------------------
local TOWER = {
    [3048] = { value = 1, dest = {32360, 31782, 7} }, -- Carlin
    [3049] = { value = 1, dest = {32369, 32241, 7} }, -- Thais
    [3050] = { value = 1, dest = {32750, 32344, 14} }, -- Dream Realm
    [3051] = { value = 2, dest = {32649, 31925, 11} }, -- Kazordoon
    [3052] = { value = 2, dest = {32732, 31634, 7} }, -- Ab'Dendriel
    [3053] = { value = 2, dest = {32181, 32436, 7} }, -- Fibula
    [3054] = { value = 4, dest = {33213, 32454, 1} }, -- Darashia
    [3055] = { value = 4, dest = {33194, 32853, 8} }, -- Ankrahmun
    [3056] = { value = 4, dest = {32417, 32139, 15} }, -- Mintwallin
}

local tower = MoveEvent()

function tower.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    local row = TOWER[item:getUniqueId()]
    if not row then
        return true
    end
    if not groundOk(row.dest) then
        bounce(player, fromPosition)
        return true
    end
    local nightmare = player:getStorageValue(NIGHTMARE_KEY)
    local brotherhood = player:getStorageValue(BROTHERHOOD_KEY)
    if (nightmare >= row.value or brotherhood >= row.value) and player:removeItem(PEARL, 1) then
        player:teleportTo(Position(row.dest[1], row.dest[2], row.dest[3]))
    else
        player:teleportTo(fromPosition)
    end
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    return true
end

tower:type("stepin")
tower:uid(3048, 3049, 3050, 3051, 3052, 3053, 3054, 3055, 3056)
tower:register()

-- ---------------------------------------------------------------------------
-- wallsTeleport: uid 9030 stepin (1949 at (32762,32290,14)).
-- Any of the 16 wall tiles solid -> back; else forward (ground-checked,
-- falling back to back when the forward tile fails the check).
-- ---------------------------------------------------------------------------
local WALLS_RECT = {
    {32760, 32288, 14}, {32761, 32288, 14}, {32762, 32288, 14}, {32763, 32288, 14}, {32764, 32288, 14},
    {32764, 32289, 14}, {32764, 32290, 14}, {32764, 32291, 14}, {32764, 32292, 14},
    {32763, 32292, 14}, {32762, 32292, 14}, {32761, 32292, 14}, {32760, 32292, 14},
    {32760, 32291, 14}, {32760, 32290, 14}, {32760, 32289, 14},
}
local WALLS_BACK = {32762, 32305, 14}
local WALLS_FWD = {32852, 32287, 14}

local wallsTeleport = MoveEvent()

function wallsTeleport.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    for _, w in ipairs(WALLS_RECT) do
        local tile = tileAt(w[1], w[2], w[3])
        if tile and tile:hasFlag(TILESTATE_IMMOVABLEBLOCKSOLID) then
            player:teleportTo(Position(WALLS_BACK[1], WALLS_BACK[2], WALLS_BACK[3]))
            player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
            return true
        end
    end
    if groundOk(WALLS_FWD) then
        player:teleportTo(Position(WALLS_FWD[1], WALLS_FWD[2], WALLS_FWD[3]))
    else
        player:teleportTo(Position(WALLS_BACK[1], WALLS_BACK[2], WALLS_BACK[3]))
    end
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    return true
end

wallsTeleport:type("stepin")
wallsTeleport:uid(9030)
wallsTeleport:register()

-- ---------------------------------------------------------------------------
-- deathRing additem: uid 2244 (wooden tile 563 at (32857,32225,11)).
-- Death ring dropped on the tile -> ring consumed, trees removed.
-- :tileItem(1) REQUIRED (see header).
-- ---------------------------------------------------------------------------
local DEATH_TREES = {
    {32857, 32231, 11}, {32857, 32232, 11}, {32857, 32233, 11},
}

local deathRing = MoveEvent()

function deathRing.onAddItem(moveitem, tileitem, position)
    if moveitem:getId() ~= DEATH_RING then
        return true
    end
    moveitem:remove()
    for _, t in ipairs(DEATH_TREES) do
        local tree = itemAt(t[1], t[2], t[3], OLD_TREE)
        if tree then
            tree:remove()
            Position(t[1], t[2], t[3]):sendMagicEffect(CONST_ME_MAGIC_BLUE)
        end
    end
    return true
end

deathRing:type("additem")
deathRing:uid(2244)
deathRing:tileItem(1)
deathRing:register()

-- ---------------------------------------------------------------------------
-- deathRingTeleport: uid 9234 stepin (1949 at (32857,32230,11)).
-- Teleport + replant any missing trees. Destination ground-checked.
-- ---------------------------------------------------------------------------
local DEATHRING_DEST = {32819, 32347, 9}

local deathRingTeleport = MoveEvent()

function deathRingTeleport.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    stepTo(player, DEATHRING_DEST, fromPosition)
    for _, t in ipairs(DEATH_TREES) do
        if not itemAt(t[1], t[2], t[3], OLD_TREE) then
            Game.createItem(OLD_TREE, 1, Position(t[1], t[2], t[3]))
            Position(t[1], t[2], t[3]):sendMagicEffect(CONST_ME_MAGIC_BLUE)
        end
    end
    return true
end

deathRingTeleport:type("stepin")
deathRingTeleport:uid(9234)
deathRingTeleport:register()

-- ---------------------------------------------------------------------------
-- riddleTeleport: uid 50147 stepin (1949 at (32826,32347,9)).
-- Pillow puzzle: 4 pillow types, each filling its 3x3 block around the
-- block centers, else bounce. On success: teleport + shuffle all 36
-- pillows into the 6x6 grid. Fixes orts2's undefined-`player` bug.
-- Destination ground-checked BEFORE the pillow check (a failed check
-- bounces without shuffling).
-- ---------------------------------------------------------------------------
local RIDDLE_DEST = {32766, 32275, 14}
local RIDDLE_TOPLEFT = {32817, 32333, 9}
local RIDDLE_BLOCKS = {
    { id = 1686, cx = 2, cy = 2 },
    { id = 1687, cx = 2, cy = 5 },
    { id = 1688, cx = 5, cy = 2 },
    { id = 1689, cx = 5, cy = 5 },
}

local riddleTeleport = MoveEvent()

function riddleTeleport.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    if not groundOk(RIDDLE_DEST) then
        bounce(player, fromPosition)
        return true
    end
    local pillows = {}
    for _, block in ipairs(RIDDLE_BLOCKS) do
        for dx = -1, 1 do
            for dy = -1, 1 do
                local cell = tileAt(RIDDLE_TOPLEFT[1] + block.cx + dx, RIDDLE_TOPLEFT[2] + block.cy + dy, RIDDLE_TOPLEFT[3])
                local cellItem = cell and cell:getThing(1) or nil
                if not cellItem or cellItem:getId() ~= block.id then
                    bounce(player, fromPosition)
                    return true
                end
                pillows[#pillows + 1] = cellItem
            end
        end
    end
    player:teleportTo(Position(RIDDLE_DEST[1], RIDDLE_DEST[2], RIDDLE_DEST[3]))
    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    for x = 1, 6 do
        for y = 1, 6 do
            local index = math.random(#pillows)
            pillows[index]:moveTo(Position(RIDDLE_TOPLEFT[1] + x, RIDDLE_TOPLEFT[2] + y, RIDDLE_TOPLEFT[3]))
            table.remove(pillows, index)
        end
    end
    return true
end

riddleTeleport:type("stepin")
riddleTeleport:uid(50147)
riddleTeleport:register()

-- ---------------------------------------------------------------------------
-- shortcuts: aid 8816 / 8817 stepin.
-- SET semantics per zimbadev shortcut.lua (this corrects MAPPING.md §3b):
-- stepping on the tiles OPENS the shortcut (sets the storage to 1); the
-- tiles do not bounce. ShortcutHubDoor = 8816 (floor tiles 409/410 at
-- (32823-32825,32249,12)); ShortcutLeverDoor = 8817 (355 tile at
-- (32852,32333,12), sharing the tile with a 2065 lever-puzzle stone).
-- The gates stay closed until the future throne batch sets them — these
-- tiles are one way they get set (thrones set them too, per zimbadev
-- throne.lua). No effect in the reference; none added.
-- ---------------------------------------------------------------------------
local SHORTCUT_KEYS = {
    [8816] = SHORTCUT_HUB_KEY,
    [8817] = SHORTCUT_LEVER_KEY,
}

local shortcuts = MoveEvent()

function shortcuts.onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end
    local key = SHORTCUT_KEYS[item:getActionId()]
    if key and player:getStorageValue(key) ~= 1 then
        player:setStorageValue(key, 1)
    end
    return true
end

shortcuts:type("stepin")
shortcuts:aid(8816, 8817)
shortcuts:register()
