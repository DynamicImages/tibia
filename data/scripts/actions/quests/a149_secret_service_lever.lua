-- Secret Service: workshop lever (aid 12574, switch 2772 at
-- (32576, 31862, 14)). Fork lever pair is 2772 (off) / 2773 (on);
-- the pack's 1945/1946 are mills on this fork.
-- Off -> on spawns the full 19-monster table (10 Dwarf Henchmen,
-- 5 Stone Golems, 3 Mechanical Fighters, 1 Mad Technomancer) at the
-- pack's positions, then flips the lever. On -> off flips back and
-- spawns nothing.
local LEVER_OFF = 2772
local LEVER_ON = 2773
local MONSTERS = {
	{ name = "Dwarf Henchman", position = Position(32570, 31858, 14) },
	{ name = "Dwarf Henchman", position = Position(32573, 31861, 14) },
	{ name = "Dwarf Henchman", position = Position(32562, 31860, 14) },
	{ name = "Dwarf Henchman", position = Position(32564, 31856, 14) },
	{ name = "Dwarf Henchman", position = Position(32580, 31860, 14) },
	{ name = "Dwarf Henchman", position = Position(32574, 31850, 14) },
	{ name = "Dwarf Henchman", position = Position(32574, 31870, 14) },
	{ name = "Dwarf Henchman", position = Position(32576, 31856, 14) },
	{ name = "Dwarf Henchman", position = Position(32562, 31858, 14) },
	{ name = "Dwarf Henchman", position = Position(32584, 31868, 14) },
	{ name = "Stone Golem", position = Position(32570, 31861, 14) },
	{ name = "Stone Golem", position = Position(32579, 31868, 14) },
	{ name = "Stone Golem", position = Position(32569, 31852, 14) },
	{ name = "Stone Golem", position = Position(32584, 31866, 14) },
	{ name = "Stone Golem", position = Position(32572, 31851, 14) },
	{ name = "Mechanical Fighter", position = Position(32573, 31858, 14) },
	{ name = "Mechanical Fighter", position = Position(32570, 31868, 14) },
	{ name = "Mechanical Fighter", position = Position(32579, 31852, 14) },
	{ name = "Mad Technomancer", position = Position(32571, 31859, 14) },
}

local lever = Action()
function lever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == LEVER_OFF then
		for i = 1, #MONSTERS do
			Game.createMonster(MONSTERS[i].name, MONSTERS[i].position)
		end
		item:transform(LEVER_ON)
	else
		item:transform(LEVER_OFF)
	end
	return true
end
lever:aid(12574)
lever:register()
