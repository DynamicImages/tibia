-- Task Tracker client (opcode 137) -- companion to the server's
-- killing-in-the-name-of task system. Read-only: accepting tasks stays
-- with Grizzly Adams; this window only presents state.
--
-- CONTRACT (server lane implements to this; agreed 2026-10-23):
--   Client -> Server (JSON opcode 137):  { action = "get" }
--     Sent when the window opens and on Refresh.
--   Server -> Client (JSON opcode 137), full state every time, pushed on:
--     login (once the player is loaded), task accepted, a kill that
--     increments the current task (throttling to 1 push/second is fine,
--     but the completion state must be exact), task completed/turned in,
--     points change, and in reply to "get".
--   Payload:
--     {
--       points    = <number>,                    -- task points balance
--       current   = { name = <string>,           -- task/creature display name
--                     kills = <number>,
--                     target = <number> }        -- or nil when no task
--       completed = <number>                     -- OPTIONAL lifetime count;
--                                                -- omit and the row hides
--     }
local OPCODE_TASK = 137

local window = nil
local taskButton = nil
local state = nil

function init()
    connect(g_game, {
        onGameStart = onGameStart,
        onGameEnd = destroyWindow
    })

    window = g_ui.displayUI('tasktracker')
    window:setVisible(false)

    taskButton = modules.client_topmenu.addLeftGameButton('taskTrackerButton', tr('Task Tracker'),
        '/mods/game_taskTracker/icon', toggleWindow)
    ProtocolGame.registerExtendedJSONOpcode(OPCODE_TASK, onTaskData)
end

function terminate()
    disconnect(g_game, {
        onGameStart = onGameStart,
        onGameEnd = destroyWindow
    })
    if taskButton then
        taskButton:destroy()
        taskButton = nil
    end
    ProtocolGame.unregisterExtendedJSONOpcode(OPCODE_TASK)
    destroyWindow()
end

function onGameStart()
    destroyWindow()
    window = g_ui.displayUI('tasktracker')
    window:setVisible(false)
    if state then
        updateUI()
    end
end

function destroyWindow()
    if window then
        window:destroy()
        window = nil
    end
end

function toggleWindow()
    if not g_game.isOnline() then
        return
    end
    if window:isVisible() then
        window:setVisible(false)
    else
        window:setVisible(true)
        window:raise()
        window:focus()
        refresh()
    end
end

function refresh()
    if g_game.isOnline() then
        local protocol = g_game.getProtocolGame()
        if protocol then
            protocol:sendExtendedJSONOpcode(OPCODE_TASK, { action = 'get' })
        end
    end
end

function onTaskData(protocol, opcode, data)
    state = data
    updateUI()
end

function updateUI()
    if not window then
        return
    end
    local pointsLabel = window:recursiveGetChildById('pointsLabel')
    local taskNameLabel = window:recursiveGetChildById('taskNameLabel')
    local progressLabel = window:recursiveGetChildById('progressLabel')
    local completedLabel = window:recursiveGetChildById('completedLabel')
    local barBg = window:recursiveGetChildById('barBg')
    local barFill = window:recursiveGetChildById('barFill')

    if not state then
        pointsLabel:setText(tr('Task points: -'))
        taskNameLabel:setText(tr('No active task'))
        progressLabel:setText('')
        completedLabel:setText(tr('Completed tasks: -'))
        barFill:setWidth(0)
        return
    end

    pointsLabel:setText(tr('Task points: ') .. tostring(state.points or 0))

    if state.current then
        local kills = state.current.kills or 0
        local target = state.current.target or 0
        taskNameLabel:setText(state.current.name or tr('Unknown task'))
        progressLabel:setText(tr('%d / %d killed', kills, target))
        local frac = 0
        if target > 0 then
            frac = kills / target
            if frac > 1 then frac = 1 end
        end
        barFill:setWidth(math.floor(barBg:getWidth() * frac))
    else
        taskNameLabel:setText(tr('No active task'))
        progressLabel:setText('')
        barFill:setWidth(0)
    end

    if state.completed ~= nil then
        completedLabel:setText(tr('Completed tasks: ') .. tostring(state.completed))
        completedLabel:setVisible(true)
    else
        completedLabel:setVisible(false)
    end
end
