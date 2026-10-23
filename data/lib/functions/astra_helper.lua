AstraHelper = AstraHelper or {}

-- Extended opcodes 210 (cavebot), 211 (cast on foot) and 212 (smart follow)
-- are ENGINE-reserved: src/protocolgame.cpp consumes them natively
-- (HELPER_OPCODE_* constants, storages 99997/99998) before Lua dispatch.
-- They are not free numbers and no Lua registration for them exists or is
-- needed; the old Lua mirror table and its never-called helpers were
-- removed 2026-10-23 (opcode hygiene audit) after a repo-wide caller proof
-- showed zero references. Opcode 230 (bot check alert) had no sender calls
-- anywhere and was removed with them.
AstraHelper.OPCODES = {
	NpcConversationEnd = 213,
}

-- An explicit focus-release signal; do not infer farewell from localized text
-- or mistake a shop-close packet for the end of a conversation.
function AstraHelper.sendNpcConversationEnd(player, npc)
	if not player or not npc or not player:isUsingAstraClient() then
		return false
	end
	return player:sendExtendedOpcode(AstraHelper.OPCODES.NpcConversationEnd, npc:getName())
end
