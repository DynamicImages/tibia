-- Blessings status client (opcode 138) -- shows the 8 canonical blessing
-- slots (slot 1 = Twist of Fate, slots 2-8 the regulars, per the
-- 2026-10-23 slot remap). Names come from the server: it owns the
-- numbering ground truth, so this window renders whatever it is sent.
--
-- CONTRACT (server lane implements to this; agreed 2026-10-23):
--   Client -> Server (JSON opcode 138):  { action = "get" }
--     Sent when the window opens and on Refresh.
--   Server -> Client (JSON opcode 138), full state every time, pushed on:
--     login (once the player is loaded), ANY change to the player's
--     blessing set (NPC purchase, store delivery, talkaction purchase,
--     a blessing lost on death -- Twist of Fate consumption included),
--     and in reply to "get".
--   Payload:
--     {
--       slots = {
--         { slot = 1, name = "Twist of Fate", owned = true },
--         { slot = 2, name = "...",           owned = false },
--         ... all 8 slots, in display order ...
--       }
--     }
--   Payload is ~380 bytes in practice; no chunking concerns either way.
local OPCODE_BLESSINGS = 138

local window = nil
local blessButton = nil
local state = nil

function init()
    connect(g_game, {
        onGameStart = onGameStart,
        onGameEnd = destroyWindow
    })

    window = g_ui.displayUI('blessings')
    window:setVisible(false)

    blessButton = modules.client_topmenu.addLeftGameButton('blessingsButton', tr('Blessings'),
        '/mods/game_blessings/icon', toggleWindow)
    ProtocolGame.registerExtendedJSONOpcode(OPCODE_BLESSINGS, onBlessingsData)
end

function terminate()
    disconnect(g_game, {
        onGameStart = onGameStart,
        onGameEnd = destroyWindow
    })
    if blessButton then
        blessButton:destroy()
        blessButton = nil
    end
    ProtocolGame.unregisterExtendedJSONOpcode(OPCODE_BLESSINGS)
    destroyWindow()
end

function onGameStart()
    destroyWindow()
    window = g_ui.displayUI('blessings')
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
            protocol:sendExtendedJSONOpcode(OPCODE_BLESSINGS, { action = 'get' })
        end
    end
end

function onBlessingsData(protocol, opcode, data)
    state = data
    updateUI()
end

function updateUI()
    if not window then
        return
    end
    local rowsPanel = window:recursiveGetChildById('rowsPanel')
    local emptyLabel = window:recursiveGetChildById('emptyLabel')

    rowsPanel:destroyChildren()

    if not state or not state.slots then
        emptyLabel:setVisible(true)
        return
    end
    emptyLabel:setVisible(false)

    for _, slotInfo in ipairs(state.slots) do
        local row = g_ui.createWidget('BlessRow', rowsPanel)
        local nameLabel = row:recursiveGetChildById('name')
        local statusLabel = row:recursiveGetChildById('status')
        nameLabel:setText(slotInfo.name or ('Slot ' .. tostring(slotInfo.slot)))
        if slotInfo.owned then
            statusLabel:setText('Yes')
            statusLabel:setColor('#7ac74f')
        else
            statusLabel:setText('No')
            statusLabel:setColor('#9a9a9a')
        end
    end
end
