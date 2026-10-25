-- !help / /help -- access-aware command listing WITH usage text.
--
-- Why this exists next to !commands: !commands already enumerates the
-- live talkaction registry (good -- always current), but prints bare
-- command words. Staff kept having to ask "what does /c take again?".
-- This command runs the same live enumeration and annotates every
-- command it knows with a one-line usage note from the table below.
-- Commands missing from the table still list (bare), so the output can
-- never silently lose a command when a new one is registered -- add a
-- line to USAGE when you add a command players/staff should understand.
--
-- Output mirrors !commands' access rules: you only see access commands
-- your own account type qualifies for, grouped by tier.

local USAGE = {
	-- Player
	["!online"] = "List the players currently online.",
	["!uptime"] = "Show how long the server has been running.",
	["!serverinfo"] = "Show server information (rates, world, version).",
	["!deathlist"] = "Show recent deaths: !deathlist [player name].",
	["!frags"] = "Show your frag / unjustified-kill status.",
	["!bless"] = "Buy all five blessings for 100,000 gold, wherever you are.",
	["!aol"] = "Buy an Amulet of Loss for 10,000 gold.",
	["!promotion"] = "Buy promotion for your character (level 20+, 20,000 gold).",
	["!quickloot"] = "Toggle quick loot on or off.",
	["!buyhouse"] = "Buy the house you are standing in front of.",
	["!sellhouse"] = "Sell your house: !sellhouse <player name>.",
	["!leavehouse"] = "Leave (abandon) your house.",
	["!houseguest"] = "Manage your house guest list.",
	["!protecthouse"] = "Toggle protection for your house.",
	["!unwrap"] = "Unwrap a wrapped item or furniture package.",
	["!buygh"] = "Buy a guild hall.",
	["!guild"] = "Guild management -- see /guildhelp for the guild commands.",
	["!changesex"] = "Change your character's sex (costs premium days).",
	["!rank"] = "Show the server rank / leaderboard.",
	["!reset"] = "Reset (reborn) your character -- see !resetinfo first.",
	["!resetinfo"] = "Explain the character reset system and your status.",
	["!commands"] = "List every command available to you (names only).",
	["!help"] = "This listing, with a usage note per command.",
	-- Gamemaster
	["/a"] = "Teleport forward: /a <number of tiles>.",
	["/up"] = "Teleport one floor up.",
	["/down"] = "Teleport one floor down.",
	["/t"] = "Teleport to your home temple.",
	["/town"] = "Teleport to a town: /town <town name>.",
	["/goto"] = "Teleport to a player or creature: /goto <name>.",
	["/c"] = "Bring a player or creature to you: /c <name>.",
	["/pos"] = "Show your current position.",
	["/B"] = "Broadcast a message to the whole server: /B <text>.",
	["/info"] = "Show a player's account and character info: /info <name>.",
	["/kick"] = "Kick a player from the game: /kick <name>.",
	["/clean"] = "Clean loose items and corpses from the map.",
	["/raid"] = "Force a raid to start: /raid <raid name>.",
	["/summon"] = "Summon a monster under your control: /summon <name>.",
	["/addaddon"] = "Grant an outfit or addon to a player.",
	["/addmount"] = "Grant a mount to a player.",
	["/addpremium"] = "Add premium days to a player.",
	["/addtutor"] = "Promote a player to tutor: /addtutor <name>.",
	["/removetutor"] = "Remove a player's tutor rank: /removetutor <name>.",
	["/condition"] = "Inspect or apply conditions on a creature.",
	["/looktype"] = "Preview looktypes on yourself.",
	["/x"] = "Play an animated-text effect (visual test).",
	["/y"] = "Play an animated text (visual test).",
	["/z"] = "Play a magic effect (visual test).",
	["!kills"] = "Show a player's kill statistics: !kills <name>.",
	-- God
	["/i"] = "Create an item: /i <item id or name>[, <count>].",
	["/m"] = "Place a monster: /m <monster name>.",
	["/s"] = "Place an NPC: /s <npc name>.",
	["/r"] = "Remove the thing you are looking at.",
	["/ban"] = "Ban a player: /ban <name>.",
	["/unban"] = "Lift a ban: /unban <name>.",
	["/ipban"] = "Ban a player's IP address: /ipban <name>.",
	["/add"] = "Add Tibia Coins to a player.",
	["/coins"] = "Add Tibia Coins to a player.",
	["/addskill"] = "Add skill tries/levels to a player.",
	["/addexperience"] = "Add experience to a player.",
	["/donate"] = "Register a donation for a player.",
	["/ghost"] = "Toggle ghost mode (invisible, nothing collides with you).",
	["/hide"] = "Hide or unhide yourself.",
	["/attr"] = "View or set attributes on the item you look at (advanced).",
	["/check"] = "Show the unique id and data of the item you look at.",
	["/storage"] = "Inspect or set a player's storage values.",
	["/reload"] = "Reload server content: /reload <scripts|talkactions|...>.",
	["/closeserver"] = "Close the server to new logins.",
	["/openserver"] = "Reopen the server to logins.",
	["/shutdown"] = "Shut the server down.",
	["/time"] = "Show the in-game time and world light state.",
	["/owner"] = "Set the owner of the house you are in.",
	["/promote"] = "Promote a player's account type.",
	["/mccheck"] = "Check a player for multiclient use.",
}

local accountTitles = {
	[ACCOUNT_TYPE_NORMAL] = "Player",
	[ACCOUNT_TYPE_TUTOR] = "Tutor",
	[ACCOUNT_TYPE_SENIORTUTOR] = "Senior Tutor",
	[ACCOUNT_TYPE_GAMEMASTER] = "Gamemaster",
	[ACCOUNT_TYPE_GOD] = "God",
}

local talkaction = TalkAction("!help", "/help")

function talkaction.onSay(player, words, param)
	local talkactions = Game.getTalkActions()
	if #talkactions == 0 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "There are no talkactions.")
		return false
	end

	local accountType = player:getAccountType()
	local isAccess = player:getGroup():getAccess()

	-- Split the live registry the same way !commands does: access
	-- commands grouped by the account type they require, normal
	-- commands in the Player section.
	local byTier = {}
	local playerCommands = {}
	for _, talk in ipairs(talkactions) do
		if talk:access() then
			if isAccess and accountType >= talk:accountType() then
				local tier = talk:accountType()
				byTier[tier] = byTier[tier] or {}
				byTier[tier][#byTier[tier] + 1] = talk:getWords()
			end
		else
			playerCommands[#playerCommands + 1] = talk:getWords()
		end
	end

	local function emit(word)
		local note = USAGE[word]
		if note then
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format("%s -- %s", word, note))
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, word)
		end
	end

	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Commands available to you (live list from the server registry):")

	-- Access tiers first for staff (highest first), like !commands.
	local tiers = {}
	for tier in pairs(byTier) do
		tiers[#tiers + 1] = tier
	end
	table.sort(tiers, function(a, b) return a > b end)
	for _, tier in ipairs(tiers) do
		table.sort(byTier[tier])
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format("--- %s ---", accountTitles[tier] or "Access"))
		for _, word in ipairs(byTier[tier]) do
			emit(word)
		end
	end

	table.sort(playerCommands)
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "--- Player ---")
	for _, word in ipairs(playerCommands) do
		emit(word)
	end

	return false
end

talkaction:register()
