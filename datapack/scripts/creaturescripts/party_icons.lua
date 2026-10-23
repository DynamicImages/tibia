-- Party Icons server (opcode 136) -- poll design after the Hellgrave
-- production datapack (same engine lineage): the client asks, the server
-- answers with the full member list. No party event hooks, no onThink spam.
-- Improvement on Hellgrave: always reply, even with no party (empty list),
-- so clients clear stale icons deterministically.
local OPCODE_PARTY = 136

local loginEvent = CreatureEvent("PartyIconsLogin")
local extendedEvent = CreatureEvent("PartyIconsExtended")

function loginEvent.onLogin(player)
	player:registerEvent("PartyIconsExtended")
	return true
end

function extendedEvent.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= OPCODE_PARTY then
		return true
	end

	local members = {}
	local party = player:getParty()
	if party then
		local seen = {}
		local function addMember(member)
			if member and not seen[member:getId()] then
				seen[member:getId()] = true
				table.insert(members, {
					name = member:getName(),
					vocation = member:getVocation():getClientId(),
					pos = member:getPosition(),
				})
			end
		end
		addMember(party:getLeader())
		for _, member in ipairs(party:getMembers()) do
			addMember(member)
		end
	end

	player:sendExtendedOpcode(OPCODE_PARTY, json.encode(members))
	return true
end

loginEvent:type("login")
loginEvent:register()
extendedEvent:type("extendedopcode")
extendedEvent:register()
