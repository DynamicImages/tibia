--[[

Look README.md for look the reserved action/unique

]] QuestDoorAction = {
	--[[
    -- Example of usage 
    -- The queens of the banshee door
    [Storage.Quest.U7_2.TheQueenOfTheBanshees.BansheeDoor] = {
        itemId = 5113,
        itemPos = {
            {x = 32246, y = 31861, z = 14},
            {x = 32246, y = 31862, z = 14}
        }
    },
    ]]

	-- Koshei the deathless quest door
	[Storage.Quest.U8_1.KosheiTheDeathless.RewardDoor] = {
		itemId = false,
		itemPos = { { x = 33269, y = 32446, z = 12 } },
	},
	-- White raven monastery door (Canary entry verbatim)
	[Storage.Quest.U7_24.TheWhiteRavenMonastery.Door] = {
		itemId = false,
		itemPos = {
			{ x = 32171, y = 31936, z = 7 },
			{ x = 32169, y = 31933, z = 7 },
		},
	},
	-- Svargrond arena PitDoor doors (run 155, map-verified): the
	-- lobby -> pit-area gate at x32233. Keyed on Canary's PitDoor
	-- (41152), NOT the flat Pit (600295): a door aid is a uint16
	-- (Item::setActionId/getActionId, src/item.h:131-132), so 600295
	-- truncates to 10471 and the door never opens — proven live
	-- 2026-11-16 (staged 10471=1 opened it; Pit=1 did not). Halvar
	-- sets PitDoor=1 on pay; the pit scripts clear it on reward /
	-- coward / kick. Door opens iff storage(PitDoor) != -1.
	[Storage.Quest.U8_0.BarbarianArena.PitDoor] = {
		itemId = false,
		itemPos = {
			{ x = 32233, y = 31098, z = 7 },
			{ x = 32233, y = 31099, z = 7 },
			{ x = 32233, y = 31100, z = 7 },
		},
	},
	-- Svargrond arena reward-room doors (run 155, Canary positions):
	-- set to 1 by the 25200 reward branch on completing that difficulty.
	[Storage.Quest.U8_0.BarbarianArena.GreenhornDoor] = {
		itemId = false,
		itemPos = { { x = 32227, y = 31066, z = 7 } },
	},
	[Storage.Quest.U8_0.BarbarianArena.ScrapperDoor] = {
		itemId = false,
		itemPos = { { x = 32227, y = 31059, z = 7 } },
	},
	[Storage.Quest.U8_0.BarbarianArena.WarlordDoor] = {
		itemId = false,
		itemPos = { { x = 32227, y = 31052, z = 7 } },
	},
}

QuestDoorUnique = {
	--[[
    	--Dawnport
	-- Vocation doors
	-- Sorcerer
	[22001] = {
		itemId = 11239,
		itemPos = {x = 32055, y = 31885, z = 6}
	},
	-- Druid
	[22002] = {
		itemId = 7040,
		itemPos = {x = 32073, y = 31885, z = 6}
	},
	-- Paladin
	[22003] = {
		itemId = 6898,
		itemPos = {x = 32059, y = 31885, z = 6}
	},
	-- Knight
	[22004] = {
		itemId = 8363,
		itemPos = {x = 32069, y = 31885, z = 6}
	},
	-- Secret Service
	[22005] = {
		itemId = 17709,
		itemPos = {x = 32908, y = 32112, z = 7}
	}
    ]]
}
