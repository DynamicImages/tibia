-- Pits of Inferno: vocation fire paths (Hall of Five Ways), quest_lint 2026-12-13.
-- Map ground 353 carries aids 2040-2063, no handler existed before this file:
--   2040-2045 sorcerer (voc 1, 5)   2046-2051 druid (voc 2, 6)
--   2052-2057 paladin  (voc 3, 7)   2058-2063 knight (voc 4, 8)
-- Tier = aid offset within the vocation block (0-5).
-- Correct vocation: 300 fire damage at every tier.
-- Wrong vocation: 300 / 600 / 1200 / 2400 / 3600 / 7200 by tier.
-- CANDIDATE: tiers above 300 are candidate values, not era-proven; only the
-- 300 base is grounded. Revisit if an era witness for the escalating tiers
-- surfaces.
-- Stacking: every aid tile also carries searing fire 7466. Its items.xml field
-- attribute has no damage sub-attributes (visual only, damage 0), so this
-- handler is the sole damage source -- no double-count. Prover-verified.
-- One MoveEvent per aid, literal registrations (multi-arg :aid() fired for
-- the first aid only; literal aids keep quest_lint binding checks honest).

local WRONG_DAMAGE = {300, 600, 1200, 2400, 3600, 7200}
local CORRECT_DAMAGE = 300

local function pathHandler(vocations, tier)
	return function(creature, item, position, fromPosition)
		local player = creature:getPlayer()
		if not player then
			return true
		end
		local voc = player:getVocation():getId()
		local correct = false
		for _, v in ipairs(vocations) do
			if voc == v then
				correct = true
				break
			end
		end
		local damage = correct and CORRECT_DAMAGE or WRONG_DAMAGE[tier + 1]
		doTargetCombatHealth(0, player, COMBAT_FIREDAMAGE, -damage, -damage, CONST_ME_HITBYFIRE)
		return true
	end
end


-- sorcerer path, aids 2040-2045

local poiFire2040 = MoveEvent()
poiFire2040.onStepIn = pathHandler({1, 5}, 0)
poiFire2040:aid(2040)
poiFire2040:register()

local poiFire2041 = MoveEvent()
poiFire2041.onStepIn = pathHandler({1, 5}, 1)
poiFire2041:aid(2041)
poiFire2041:register()

local poiFire2042 = MoveEvent()
poiFire2042.onStepIn = pathHandler({1, 5}, 2)
poiFire2042:aid(2042)
poiFire2042:register()

local poiFire2043 = MoveEvent()
poiFire2043.onStepIn = pathHandler({1, 5}, 3)
poiFire2043:aid(2043)
poiFire2043:register()

local poiFire2044 = MoveEvent()
poiFire2044.onStepIn = pathHandler({1, 5}, 4)
poiFire2044:aid(2044)
poiFire2044:register()

local poiFire2045 = MoveEvent()
poiFire2045.onStepIn = pathHandler({1, 5}, 5)
poiFire2045:aid(2045)
poiFire2045:register()

-- druid path, aids 2046-2051

local poiFire2046 = MoveEvent()
poiFire2046.onStepIn = pathHandler({2, 6}, 0)
poiFire2046:aid(2046)
poiFire2046:register()

local poiFire2047 = MoveEvent()
poiFire2047.onStepIn = pathHandler({2, 6}, 1)
poiFire2047:aid(2047)
poiFire2047:register()

local poiFire2048 = MoveEvent()
poiFire2048.onStepIn = pathHandler({2, 6}, 2)
poiFire2048:aid(2048)
poiFire2048:register()

local poiFire2049 = MoveEvent()
poiFire2049.onStepIn = pathHandler({2, 6}, 3)
poiFire2049:aid(2049)
poiFire2049:register()

local poiFire2050 = MoveEvent()
poiFire2050.onStepIn = pathHandler({2, 6}, 4)
poiFire2050:aid(2050)
poiFire2050:register()

local poiFire2051 = MoveEvent()
poiFire2051.onStepIn = pathHandler({2, 6}, 5)
poiFire2051:aid(2051)
poiFire2051:register()

-- paladin path, aids 2052-2057

local poiFire2052 = MoveEvent()
poiFire2052.onStepIn = pathHandler({3, 7}, 0)
poiFire2052:aid(2052)
poiFire2052:register()

local poiFire2053 = MoveEvent()
poiFire2053.onStepIn = pathHandler({3, 7}, 1)
poiFire2053:aid(2053)
poiFire2053:register()

local poiFire2054 = MoveEvent()
poiFire2054.onStepIn = pathHandler({3, 7}, 2)
poiFire2054:aid(2054)
poiFire2054:register()

local poiFire2055 = MoveEvent()
poiFire2055.onStepIn = pathHandler({3, 7}, 3)
poiFire2055:aid(2055)
poiFire2055:register()

local poiFire2056 = MoveEvent()
poiFire2056.onStepIn = pathHandler({3, 7}, 4)
poiFire2056:aid(2056)
poiFire2056:register()

local poiFire2057 = MoveEvent()
poiFire2057.onStepIn = pathHandler({3, 7}, 5)
poiFire2057:aid(2057)
poiFire2057:register()

-- knight path, aids 2058-2063

local poiFire2058 = MoveEvent()
poiFire2058.onStepIn = pathHandler({4, 8}, 0)
poiFire2058:aid(2058)
poiFire2058:register()

local poiFire2059 = MoveEvent()
poiFire2059.onStepIn = pathHandler({4, 8}, 1)
poiFire2059:aid(2059)
poiFire2059:register()

local poiFire2060 = MoveEvent()
poiFire2060.onStepIn = pathHandler({4, 8}, 2)
poiFire2060:aid(2060)
poiFire2060:register()

local poiFire2061 = MoveEvent()
poiFire2061.onStepIn = pathHandler({4, 8}, 3)
poiFire2061:aid(2061)
poiFire2061:register()

local poiFire2062 = MoveEvent()
poiFire2062.onStepIn = pathHandler({4, 8}, 4)
poiFire2062:aid(2062)
poiFire2062:register()

local poiFire2063 = MoveEvent()
poiFire2063.onStepIn = pathHandler({4, 8}, 5)
poiFire2063:aid(2063)
poiFire2063:register()
