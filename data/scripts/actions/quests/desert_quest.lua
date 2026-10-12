-- Desert Quest (by Colandus)
-- Requires 4 players (knight, paladin, druid, sorcerer) level 20+
-- standing on tiles with sword, crossbow, apple, spellbook on basins.
-- Ported from OTServ 0.6 to TFS 1.8.

local switchUniqueID = 8890
local switchID = 1945
local switch2ID = 1946
local swordID = 2376
local crossbowID = 2455
local appleID = 2674
local spellbookID = 2175

local questlevel = 20

local piece1pos = Position(32673, 32094, 8)
local piece2pos = Position(32673, 32083, 8)
local piece3pos = Position(32667, 32089, 8)
local piece4pos = Position(32679, 32089, 8)

local player1pos = Position(32673, 32093, 8)
local player2pos = Position(32673, 32085, 8)
local player3pos = Position(32669, 32089, 8)
local player4pos = Position(32677, 32089, 8)

local nplayer1pos = Position(32672, 32070, 8)
local nplayer2pos = Position(32671, 32070, 8)
local nplayer3pos = Position(32672, 32069, 8)
local nplayer4pos = Position(32671, 32069, 8)

local function getTopItem(pos)
    local tile = Tile(pos)
    return tile and tile:getTopDownItem() or nil
end

local function getTopCreature(pos)
    local tile = Tile(pos)
    return tile and tile:getTopCreature() or nil
end

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local getpiece1 = getTopItem(piece1pos)
    local getpiece2 = getTopItem(piece2pos)
    local getpiece3 = getTopItem(piece3pos)
    local getpiece4 = getTopItem(piece4pos)

    local player1 = getTopCreature(player1pos)
    local player2 = getTopCreature(player2pos)
    local player3 = getTopCreature(player3pos)
    local player4 = getTopCreature(player4pos)

    -- All 4 players must be present
    if not player1 or not player2 or not player3 or not player4 then
        player:sendCancelMessage("Sorry, all 4 players must be on right positions.")
        return true
    end

    -- Get vocations (0 if not a player)
    local knightvoc = player1:isPlayer() and player1:getVocation():getId() or 0
    local paladinvoc = player2:isPlayer() and player2:getVocation():getId() or 0
    local druidvoc = player3:isPlayer() and player3:getVocation():getId() or 0
    local sorcerervoc = player4:isPlayer() and player4:getVocation():getId() or 0

    local player1level = player1:isPlayer() and player1:getLevel() or 0
    local player2level = player2:isPlayer() and player2:getLevel() or 0
    local player3level = player3:isPlayer() and player3:getLevel() or 0
    local player4level = player4:isPlayer() and player4:getLevel() or 0

    -- Check vocations: knight (4/8), paladin (3/7), druid (2/6), sorcerer (1/5)
    local vocOk = (knightvoc == 4 or knightvoc == 8)
        and (paladinvoc == 3 or paladinvoc == 7)
        and (druidvoc == 2 or druidvoc == 6)
        and (sorcerervoc == 1 or sorcerervoc == 5)

    if not vocOk then
        return false
    end

    -- Check levels
    if player1level < questlevel or player2level < questlevel
        or player3level < questlevel or player4level < questlevel then
        player:sendCancelMessage("Sorry, all players in your team must to be level " .. questlevel .. ".")
        return true
    end

    -- Check switch and items on basins
    if item:getUniqueId() == switchUniqueID and item:getId() == switchID
        and getpiece1 and getpiece1:getId() == swordID
        and getpiece2 and getpiece2:getId() == crossbowID
        and getpiece3 and getpiece3:getId() == appleID
        and getpiece4 and getpiece4:getId() == spellbookID then

        player1pos:sendMagicEffect(2)
        player1:teleportTo(nplayer1pos)
        nplayer1pos:sendMagicEffect(10)
        getpiece1:remove()

        player2pos:sendMagicEffect(2)
        player2:teleportTo(nplayer2pos)
        nplayer2pos:sendMagicEffect(10)
        getpiece2:remove()

        player3pos:sendMagicEffect(2)
        player3:teleportTo(nplayer3pos)
        nplayer3pos:sendMagicEffect(10)
        getpiece3:remove()

        player4pos:sendMagicEffect(2)
        player4:teleportTo(nplayer4pos)
        nplayer4pos:sendMagicEffect(10)
        getpiece4:remove()

        item:transform(item:getId() + 1)
    elseif item:getUniqueId() == switchUniqueID and item:getId() == switch2ID then
        item:transform(item:getId() - 1)
    else
        player:sendCancelMessage("Sorry, you need to put the correct stuffs at the correct basins.")
    end

    return true
end

action:uid(8890)
action:register()
