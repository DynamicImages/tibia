-- Pits of Inferno native switches — QUEST IMPLEMENTATION BATCH 1.
--
-- Handlers for the live map's native-series POI switches that previously had
-- no script. Two mechanisms only; everything else in the POI region is
-- documented in readiness/QUEST-INVENTORY-2026-10-25/poi-batch/MAPPING.md
-- and deliberately NOT handled here:
--   * Dreamer's Challenge switches (2004, 2246-2249, 2272, 3041-3047, 8033)
--     belong to a Dreamer's batch file, not this one.
--   * Thais exhibition switches (aids 50030-50056) belong to a Thais batch.
--   * UNPROVEN POI switches (2025-2028, 3300, 3301, 3302, 3304, 50105, 50106,
--     aid 50057) get NO handler until their targets are identified.
--   * MoveEvents (thrones, fire tiles, traps, teleports) belong to a
--     movement batch, not this Action file.
--
-- Mechanism sources (logic ported, code never copied, no foreign keys):
--   * Wiki Pits of Inferno walkthrough ("The Levers"): 15 switches in order
--     arm the final switch, which makes the 2 rocks near the entrance vanish;
--     rocks reappear after 15 minutes.
--   * Zimbadev levers.lua / maze.stone.lua (format reference only).
--
-- Design deviation from the reference, deliberate: lever order is enforced
-- STATELESSLY (lever N flips only if levers 2050..N-1 are currently pulled,
-- read off the map), not via a global counter. No storage key is minted and
-- none is imported. Consequence: when a lever reverts after 15 minutes the
-- sequence breaks and must be re-pulled in order. Wrong-order pulls are
-- silent (no flip, no message), as in the reference. Pulled levers do not
-- flip back by hand; they revert only via the 15-minute timer.
--
-- Fork conventions honoured: Action() with :uid()/:aid() bindings only;
-- getId()/getUniqueId() only (never item.itemid/item.uid — this engine does
-- not support property access); switches are 2772/2773 (our 1945/1946 are
-- mills, not levers).

local LEVER_OFF, LEVER_ON = 2772, 2773
local STONE = 1791
local REVERT_MS = 15 * 60 * 1000

-- Live-map switch positions (uid -> {x, y, z}), from the map scan.
local LEVER_POS = {
    [2050] = {32874, 32334, 12},
    [2051] = {32891, 32328, 14},
    [2052] = {32843, 32352, 14},
    [2053] = {32889, 32349, 15},
    [2054] = {32887, 32330, 12},
    [2055] = {32846, 32318, 12},
    [2056] = {32887, 32355, 13},
    [2057] = {32853, 32359, 14},
    [2058] = {32843, 32359, 12},
    [2059] = {32847, 32332, 13},
    [2060] = {32886, 32337, 13},
    [2061] = {32874, 32365, 13},
    [2062] = {32850, 32366, 13},
    [2063] = {32859, 32364, 13},
    [2064] = {32874, 32354, 14},
    [2065] = {32848, 32335, 12},
}

local ORDINALS = {
    "first", "second", "third", "fourth", "fifth", "sixth", "seventh",
    "eighth", "ninth", "tenth", "eleventh", "twelfth", "thirteenth",
    "fourteenth", "fifteenth",
}

-- The 2 rocks the final lever removes: the only adjacent 1791 pair in the
-- levers region (see MAPPING.md section 1a for the evidence chain).
local FINAL_STONES = {
    {32851, 32333, 12},
    {32852, 32333, 12},
}

local function tileAt(pos)
    return Tile(Position(pos[1], pos[2], pos[3]))
end

local function switchIsOn(pos)
    local tile = tileAt(pos)
    return tile and tile:getItemById(LEVER_ON) ~= nil
end

local function revertLever(pos)
    local tile = tileAt(pos)
    local sw = tile and tile:getItemById(LEVER_ON)
    if sw then
        sw:transform(LEVER_OFF)
    end
end

local function respawnStone(pos)
    local tile = tileAt(pos)
    if tile and not tile:getItemById(STONE) then
        Game.createItem(STONE, 1, Position(pos[1], pos[2], pos[3]))
    end
end

local puzzle = Action()

function puzzle.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local id = item:getId()
    if id ~= LEVER_OFF and id ~= LEVER_ON then
        return false
    end
    -- Already pulled: no flip-back by hand (reference behaviour); the
    -- 15-minute timer reverts it.
    if id == LEVER_ON then
        return false
    end

    local uid = item:getUniqueId()

    if uid == 2065 then
        for u = 2050, 2064 do
            if not switchIsOn(LEVER_POS[u]) then
                player:say("The final lever won't budge... yet.", TALKTYPE_MONSTER_SAY)
                return false
            end
        end
        item:transform(LEVER_ON)
        for _, p in ipairs(FINAL_STONES) do
            local tile = tileAt(p)
            local stone = tile and tile:getItemById(STONE)
            if stone then
                stone:remove()
                Position(p[1], p[2], p[3]):sendMagicEffect(CONST_ME_HITAREA)
            end
        end
        addEvent(revertLever, REVERT_MS, LEVER_POS[2065])
        for _, p in ipairs(FINAL_STONES) do
            addEvent(respawnStone, REVERT_MS, p)
        end
        return true
    end

    -- Sequential lever: every lower lever must currently be pulled.
    for u = 2050, uid - 1 do
        if not switchIsOn(LEVER_POS[u]) then
            return false
        end
    end
    item:transform(LEVER_ON)
    player:say("You flipped the " .. ORDINALS[uid - 2049] .. " lever. Hurry up and find the next one!", TALKTYPE_MONSTER_SAY)
    addEvent(revertLever, REVERT_MS, LEVER_POS[uid])
    return true
end

puzzle:uid(2050, 2051, 2052, 2053, 2054, 2055, 2056, 2057, 2058, 2059, 2060, 2061, 2062, 2063, 2064, 2065)
puzzle:register()

-- Maze stone: one-way removal of the stone southwest-adjacent to the switch.
-- Switch (32853, 32318, 9) -> stone (32852, 32319, 9). Re-pull does nothing.
local MAZE_STONE_POS = {32852, 32319, 9}

local mazeStone = Action()

function mazeStone.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local id = item:getId()
    if id ~= LEVER_OFF and id ~= LEVER_ON then
        return false
    end
    if id == LEVER_ON then
        return false
    end
    local tile = tileAt(MAZE_STONE_POS)
    local stone = tile and tile:getItemById(STONE)
    if stone then
        stone:remove()
    end
    item:transform(LEVER_ON)
    return true
end

mazeStone:aid(50160)
mazeStone:register()
