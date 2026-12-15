--[[
	Look README.md for see the reserved action/unique numbers
	From range 5000 to 6000 is reserved for keys chest
	From range 6001 to 472 is reserved for script reward
	Path: data\scripts\actions\system\quests_reward_common.lua

	From range 473 to 15000 is reserved for others scripts (varied rewards)

	There is no need to tamper with the chests scripts, just register a new table and configure correctly
	So the quests will work in-game

	Example:
	[xxxx] = {
		-- For use of the map
		itemId = xxxx,
		itemPos = {x = xxxxx, y = xxxxx, z = x},
		-- For use of the script
		container = xxxx (it's for use reward in a container, only put the id of the container here)
		keyAction = xxxx, (it's for use one key in the chest and is reward in container, only put the key in reward and action here)
		reward = {{xxxx, x}},
		storage = xxxxx
	},

	Note:
	The "for use of the map" variables are only used to create the action or unique on the map during startup
	If the reward is an key, do not need to use "keyAction", only set the storage as same action id

	The "for use of the script" variables are used by the scripts
	To allow a single script to manage all rewards
]] ChestAction = {
	--[[
	-- Example of usage
	[5000] = {
		itemId = xxxx,  id of chest
		itemPos = {
			{x = xxxxx, y = xxxxx, z = x},
			{x = xxxxx, y = xxxxx, z = x}
		},
		action = xxxx,
		reward = {{xxxx, 1}},
		storage = storage
	},]]

	-- Keys quests
}

ChestUnique = {
	-- Skull of Ratha quest (crystalserver-zimbadev chest.lua:1214-1232
	-- keys 6083/6084 there; serving map boxes already uid 9184/9183
	-- aid2000, Dec14 probe claim storage=uid -- key by serving uid,
	-- lua setAttribute uid is protected in this fork);
	-- wiki spoiler rev749158: two boxes, bag white pearl+skull /
	-- bag wolf tooth chain+dwarven ring). Bag1 setter for Angus/Mortimer
	-- turn-in (storage 40660 == 1), Bag2 = 40661.
	[9184] = {
		itemId = 2469,
		itemPos = { x = 32845, y = 31917, z = 6 },
		container = 2853,
		weight = 31.00,
		reward = { { 3026, 1 }, { 3207, 1 } },
		storage = Storage.Quest.U7_6.ExplorerSociety.SkullOfRatha.Bag1,
	},
	[9183] = {
		itemId = 2469,
		itemPos = { x = 32847, y = 31917, z = 6 },
		container = 2853,
		weight = 13.00,
		reward = { { 3012, 1 }, { 3097, 1 } },
		storage = Storage.Quest.U7_6.ExplorerSociety.SkullOfRatha.Bag2,
	},
}
