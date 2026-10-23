-- Rookgaard Rat Bridge
-- Toggles the drawbridge over the stream at the rat cave entrance.
-- Two switches at (32098,32204,8) and (32104,32204,8) control the
-- bridge tiles at (32099,32205,8), (32100,32205,8) and (32101,32205,8).
-- Ported from 7.4 "switch/rook-lader-switch.lua" to TFS 1.8.
--
-- 2026-10-22 traversal fix. The 7.4 port was dead three ways on this
-- datapack: (1) it bound AID 15074, which is stamped nowhere on the map
-- (the switch tiles carry no aid/uid); (2) its item ids were raw sid
-- space while the map runs in remapped cid space; (3) it created/removed
-- loose items, but on this map the bridge is the tiles' GROUND.
-- Ground truth from a live server probe of the shipped map state:
-- bridge tiles' ground = 5770 (drawbridge, walkable), switches = item
-- 2772 (cid switch; sid 1945/1946 -> 2772/2773 per the map's own
-- items.otb sid->cid table). Water state = ground 4615, the same
-- shallow-water pair id simple_levers uses for its drawbridges
-- (transformId 5770 <-> 4615). The toggle is driven by the CURRENT
-- bridge ground so every pull visibly flips the bridge, and the
-- switches are set to match (off 2772 = bridge up, as shipped).
-- Binding is by switch POSITION (soulpit idiom). The legacy AID 15074
-- registration was retired 2026-10-23 (verification pilot, mechanical
-- queue): the stamp census proves AID 15074 exists nowhere on the map,
-- and the position binding below is the proven live mechanism — see
-- readiness/MECHANICAL-QUEUE.md.
--
-- 2026-10-23 Exhibit-1 fix: the span is THREE tiles wide, not two.
-- (32099,32205,8) is also ground 5770 (server-probed on the live map
-- file; the 2026-10-22 probe only ever read the two eastern tiles).
-- With only the eastern pair listed, a pull left the western tile up
-- as a permanent plank: the crossing read as "half working" -- the
-- char could step onto (32099,32205,8) and was stuck mid-stream with
-- water ahead. All three tiles are now toggled together.

local bridgePositions = {
    Position(32099, 32205, 8),
    Position(32100, 32205, 8),
    Position(32101, 32205, 8),
}

local switchPositions = {
    Position(32098, 32204, 8),
    Position(32104, 32204, 8),
}

local BRIDGE_ID = 5770  -- drawbridge ground (bridge up)
local WATER_ID = 4615   -- shallow water ground (bridge down)
local SWITCH_OFF = 2772 -- switch, bridge up
local SWITCH_ON = 2773  -- switch, bridge down

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local firstTile = Tile(bridgePositions[1])
    if not firstTile then
        return false
    end

    local ground = firstTile:getGround()
    local bridgeUp = ground and ground:getId() == BRIDGE_ID

    for _, bridgePos in ipairs(bridgePositions) do
        local tile = Tile(bridgePos)
        if tile then
            local g = tile:getGround()
            if g then
                g:transform(bridgeUp and WATER_ID or BRIDGE_ID)
            else
                Game.createItem(bridgeUp and WATER_ID or BRIDGE_ID, 1, bridgePos)
            end
        end
    end

    -- Switches follow the new bridge state
    for _, switchPos in ipairs(switchPositions) do
        local tile = Tile(switchPos)
        if tile then
            local sw = tile:getItemById(SWITCH_OFF) or tile:getItemById(SWITCH_ON)
            if sw then
                sw:transform(bridgeUp and SWITCH_ON or SWITCH_OFF)
            end
        end
    end

    return true
end

for _, switchPos in ipairs(switchPositions) do
    action:position(switchPos)
end
action:register()
