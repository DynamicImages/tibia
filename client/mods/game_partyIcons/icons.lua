-- Party Icons client -- finished port of RekzaiSharp game_partyIcons.
-- Design changed from upstream's push events (join/update/leave over party
-- event hooks) to the poll design used by the Hellgrave production server
-- (Mateuzkl's own datapack): the client asks on opcode 136 every 2s while
-- online, the server replies with the FULL member list, and the icon set is
-- rebuilt from scratch each reply. Self-healing: no stale icons, no missed
-- leave events, no server-side per-tick spam.
-- Fork fixes kept from the first port: lazy minimap resolution via
-- game_minimap.mapController (no minimapWindow export here), and the
-- vocation mapping follows this fork's VocationsClient (1=K,2=P,3=S,4=D).
local OPCODE_PARTY = 136
local POLL_INTERVAL = 2000

local minimapWidget = nil
local partyMembers = {}
local pollEventId = nil

local function getMinimapWidget()
  if minimapWidget then return minimapWidget end
  local mc = modules.game_minimap and modules.game_minimap.mapController
  if mc and mc.ui and mc.ui.minimapBorder and mc.ui.minimapBorder.minimap then
    minimapWidget = mc.ui.minimapBorder.minimap
  end
  return minimapWidget
end

function init()
  g_ui.displayUI('icons')
  ProtocolGame.registerExtendedOpcode(OPCODE_PARTY, onPartyUpdate)
  connect(g_game, 'onGameStart', onGameStart)
  connect(g_game, 'onGameEnd', onGameEnd)
end

function terminate()
  disconnect(g_game, 'onGameStart', onGameStart)
  disconnect(g_game, 'onGameEnd', onGameEnd)
  ProtocolGame.unregisterExtendedOpcode(OPCODE_PARTY, onPartyUpdate)
  stopPolling()
  clearIcons()
end

function onGameStart()
  startPolling()
end

function onGameEnd()
  stopPolling()
  clearIcons()
end

function startPolling()
  stopPolling()
  local function poll()
    if g_game.isOnline() then
      local protocol = g_game.getProtocolGame()
      if protocol then
        protocol:sendExtendedOpcode(OPCODE_PARTY, "poll")
      end
    end
    pollEventId = scheduleEvent(poll, POLL_INTERVAL)
  end
  pollEventId = scheduleEvent(poll, 500)
end

function stopPolling()
  if pollEventId then
    removeEvent(pollEventId)
    pollEventId = nil
  end
end

function clearIcons()
  for _, widget in pairs(partyMembers) do
    widget:destroy()
  end
  partyMembers = {}
end

function getIconByVocation(vocation)
  if vocation == 1 then
    return "/mods/game_partyIcons/icons/Knight"
  elseif vocation == 2 then
    return "/mods/game_partyIcons/icons/Paladin"
  elseif vocation == 3 then
    return "/mods/game_partyIcons/icons/Sorcerer"
  elseif vocation == 4 then
    return "/mods/game_partyIcons/icons/Druid"
  else
    return "/mods/game_partyIcons/icons/None"
  end
end

function onPartyUpdate(protocol, opcode, buffer)
  local mm = getMinimapWidget()
  if not mm then return end

  local status, data = pcall(function() return json.decode(buffer) end)
  if not status or type(data) ~= "table" then return end

  local localPlayer = g_game.getLocalPlayer()
  if not localPlayer then return end
  local myName = localPlayer:getName()
  local cameraZ = mm:getCameraPosition().z

  local seen = {}
  for _, member in ipairs(data) do
    if member.name ~= myName then
      seen[member.name] = true
      local widget = partyMembers[member.name]
      if not widget then
        widget = g_ui.createWidget("PlayerIcon", mm)
        widget:setImageSource(getIconByVocation(member.vocation))
        widget.name:setText(member.name)
        widget.name:setMarginTop(-15)
        partyMembers[member.name] = widget
      end
      -- only meaningful on the floor the minimap is showing
      widget:setVisible(member.pos.z == cameraZ)
      if member.pos.z == cameraZ then
        mm:centerInPosition(widget, member.pos)
        mm:centerInPosition(widget.name, member.pos)
      end
    end
  end

  for name, widget in pairs(partyMembers) do
    if not seen[name] then
      widget:destroy()
      partyMembers[name] = nil
    end
  end
end
