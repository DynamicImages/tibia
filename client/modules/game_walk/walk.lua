local smartWalkDirs = {}
local smartWalkDir = nil
local lastTurn = 0
local firstStep = true

local keys = {
    { "Up",      North },
    { "Right",   East },
    { "Down",    South },
    { "Left",    West },
    { "Numpad8", North },
    { "Numpad9", NorthEast },
    { "Numpad6", East },
    { "Numpad3", SouthEast },
    { "Numpad2", South },
    { "Numpad1", SouthWest },
    { "Numpad4", West },
    { "Numpad7", NorthWest },
}

local turnKeys = {
    { "Ctrl+Up",    North },
    { "Ctrl+Right", East },
    { "Ctrl+Down",  South },
    { "Ctrl+Left",  West },
}

WalkController = Controller:new()

--- Stops the smart walking process.
local function stopSmartWalk()
    smartWalkDirs = {}
    smartWalkDir = nil
end

--- Makes the player walk in the given direction.
--- The C++ Game::walk() now handles pre-walking, canWalk checks,
--- walk scheduling, and floor change detection.
local function walk(dir)
    if g_keyboard.getModifiers() ~= KeyboardNoModifier then
        return false
    end

    local dire = smartWalkDir or dir
    g_game.walk(dire, firstStep)
    firstStep = false
    return true
end

--- Initiates a smart walk in the given direction.
function smartWalk(dir)
    walk(dir)
end

--- Changes the current walking direction.
local function changeWalkDir(dir, pop)
    -- Remove all occurrences of the specified direction
    while table.removevalue(smartWalkDirs, dir) do end

    if pop then
        if #smartWalkDirs == 0 then
            stopSmartWalk()
            return
        end
    else
        table.insert(smartWalkDirs, 1, dir)
    end

    smartWalkDir = smartWalkDirs[1]

    if modules.client_options.getOption('smartWalk') and #smartWalkDirs > 1 then
        local diagonalMap = {
            [North] = { [West] = NorthWest, [East] = NorthEast },
            [South] = { [West] = SouthWest, [East] = SouthEast },
            [West]  = { [North] = NorthWest, [South] = SouthWest },
            [East]  = { [North] = NorthEast, [South] = SouthEast }
        }

        for _, d in ipairs(smartWalkDirs) do
            if diagonalMap[smartWalkDir] and diagonalMap[smartWalkDir][d] then
                smartWalkDir = diagonalMap[smartWalkDir][d]
                break
            end
        end
    end
end

--- Handles turning the player.
local function turn(dir, repeated)
    local player = g_game.getLocalPlayer()
    if player:isWalking() and player:getDirection() == dir then
        return
    end

    local TURN_DELAY_REPEATED = 150
    local TURN_DELAY_DEFAULT = 50

    local delay = repeated and TURN_DELAY_REPEATED or TURN_DELAY_DEFAULT

    if lastTurn + delay < g_clock.millis() then
        g_game.turn(dir)
        changeWalkDir(dir)
        lastTurn = g_clock.millis()
        player:lockWalk(g_settings.getNumber("walkTurnDelay"))
    end
end

--- Binds movement keys to their respective directions.
local function bindKeys()
    modules.game_interface.getRootPanel():setAutoRepeatDelay(80)

    for _, keyDir in ipairs(keys) do bindWalkKey(keyDir[1], keyDir[2]) end
    for _, keyDir in ipairs(turnKeys) do bindTurnKey(keyDir[1], keyDir[2]) end
end

local function unbindKeys()
    for _, keyDir in ipairs(keys) do unbindWalkKey(keyDir[1]) end
    for _, keyDir in ipairs(turnKeys) do unbindTurnKey(keyDir[1]) end
end

--- Handles player teleportation events.
local function onTeleport(player, newPos, oldPos)
    if not newPos or not oldPos then
        return
    end

    -- A teleport (ladder climb, teleport tile, ...) moves the player
    -- without walking, so an auto walk that is still pending belongs to
    -- the old position/floor and will never complete. Leaving it set
    -- wedges Game::walk: isAutoWalking() stays true forever and every
    -- arrow-key press takes the "cancel auto walk" branch, restarting a
    -- one-tile auto walk that the next key repeat restarts again before
    -- it can step -- the player appears stuck and can only move by
    -- clicking a tile (a fresh auto walk). Clear the stale auto walk.
    if player:isAutoWalking() then
        player:stopAutoWalk()
    end

    local offsetX, offsetY, offsetZ =
        Position.offsetX(newPos, oldPos), Position.offsetY(newPos, oldPos), Position.offsetZ(newPos, oldPos)

    local TELEPORT_DELAY = g_settings.getNumber("walkTeleportDelay")
    local STAIRS_DELAY = g_settings.getNumber("walkStairsDelay")

    local delay = (offsetX >= 3 or offsetY >= 3 or offsetZ >= 2) and TELEPORT_DELAY or STAIRS_DELAY
    player:lockWalk(delay)
end

-- Autowalk stall watchdog: if the server silently abandons an autowalk
-- path mid-route (a creature or player steps onto the next path tile, a
-- door closes on it, ...), the client keeps isAutoWalking() true forever
-- with no step ever completing, and arrow keys degrade into
-- cancel-autowalk no-ops -- the same wedge as the ladder bug, reached
-- without any teleport. Nothing else in the client times a stalled
-- autowalk out, so poll for it: autowalking + not stepping + able to
-- walk + position frozen for a few seconds means the path is dead.
-- Clear it and hand control back to the player.
local autoWalkWatchEvent = nil
local autoWalkLastPos = nil
local autoWalkLastMove = 0

local function autoWalkWatchdog()
    local player = g_game.getLocalPlayer()
    if not player then
        return
    end
    if not player:isAutoWalking() or player:isWalking() or not player:canWalk() then
        autoWalkLastPos = nil
        return
    end
    local pos = player:getPosition()
    local now = g_clock.millis()
    if autoWalkLastPos and pos.x == autoWalkLastPos.x and pos.y == autoWalkLastPos.y
        and pos.z == autoWalkLastPos.z then
        if now - autoWalkLastMove >= 3500 then
            player:stopAutoWalk()
            autoWalkLastPos = nil
        end
    else
        autoWalkLastPos = {x = pos.x, y = pos.y, z = pos.z}
        autoWalkLastMove = now
    end
end

--- Handles the end of a walking event.
local function onWalkFinish(player)
end

local function onAutoWalk(player)
end

--- Handles cancellation of a walking event.
local function onCancelWalk(player)
    player:lockWalk(50)
end

--- Initializes the WalkController.
function WalkController:onInit()
    bindKeys()
end

function WalkController:onTerminate()
    unbindKeys()
end

--- Sets up game-related events for the WalkController.
function WalkController:onGameStart()
    self:registerEvents(g_game, {
        onGameStart = onGameStart,
        onTeleport = onTeleport,
        onAutoWalk = onAutoWalk
    })

    self:registerEvents(LocalPlayer, {
        onCancelWalk = onCancelWalk,
        onWalkFinish = onWalkFinish,
        onAutoWalk = onAutoWalk
    })

    modules.game_interface.getRootPanel().onFocusChange = stopSmartWalk
    modules.game_joystick.addOnJoystickMoveListener(function(dir) g_game.walk(dir) end)

    if not g_game.isOfficialTibia() then
        g_game.enableFeature(GameForceFirstAutoWalkStep)
    else
        g_game.disableFeature(GameForceFirstAutoWalkStep)
    end

    if not autoWalkWatchEvent then
        autoWalkWatchEvent = cycleEvent(autoWalkWatchdog, 500)
    end
end

--- Cleans up resources when the game ends.
function WalkController:onGameEnd()
    stopSmartWalk()
    if autoWalkWatchEvent then
        removeEvent(autoWalkWatchEvent)
        autoWalkWatchEvent = nil
    end
    autoWalkLastPos = nil
end

--- Utility functions for binding and unbinding keys.
function bindWalkKey(key, dir)
    local gameRootPanel = modules.game_interface.getRootPanel()

    g_keyboard.bindKeyDown(key, function()
        if modules.client_options.getOption('autoChaseOverride') then
            if g_game.isAttacking() and g_game.getChaseMode() == ChaseOpponent then
                g_game.setChaseMode(DontChase)
            end
        end
        firstStep = true
        changeWalkDir(dir)
    end, gameRootPanel, true)

    g_keyboard.bindKeyUp(key, function()
        changeWalkDir(dir, true)
    end, gameRootPanel, true)

    g_keyboard.bindKeyPress(key, function() smartWalk(dir) end, gameRootPanel)
end

function bindTurnKey(key, dir)
    local gameRootPanel = modules.game_interface.getRootPanel()

    g_keyboard.bindKeyDown(key, function() turn(dir, false) end, gameRootPanel)
    g_keyboard.bindKeyPress(key, function() turn(dir, true) end, gameRootPanel)
    g_keyboard.bindKeyUp(key, function()
        local player = g_game.getLocalPlayer()
        if player then player:lockWalk(200) end
    end, gameRootPanel)
end

function unbindWalkKey(key)
    local gameRootPanel = modules.game_interface.getRootPanel()
    g_keyboard.unbindKeyDown(key, gameRootPanel)
    g_keyboard.unbindKeyUp(key, gameRootPanel)
    g_keyboard.unbindKeyPress(key, gameRootPanel)
end

function unbindTurnKey(key)
    local gameRootPanel = modules.game_interface.getRootPanel()
    g_keyboard.unbindKeyDown(key, gameRootPanel)
    g_keyboard.unbindKeyPress(key, gameRootPanel)
    g_keyboard.unbindKeyUp(key, gameRootPanel)
end
