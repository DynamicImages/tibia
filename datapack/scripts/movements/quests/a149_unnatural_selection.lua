-- Unnatural Selection: Mission 2 "All Around the World" (aid 12332)
-- and Mission 3 "Dance Dance Evolution" (aid 12333).
-- Fork keys: Storage.Quest.U8_54.UnnaturalSelection.
-- NOTE on the all-around config: the pack's target positions match
-- our aid tiles except two entries, which are off by one tile and by
-- a whole location respectively ((32711, 31668, 1) vs our aid tile
-- (32710, 31668, 1); (32588, 32801, 4) vs our aid tile
-- (32580, 32741, 4)). A stepin handler only fires on the aid tile
-- the player actually steps on, so the config below uses OUR map's
-- 11 aid tiles, in the pack's order and with the pack's texts.
-- Reported with this batch; a mapper may correct the map instead.
-- NOTE on the skull: the step advances only while the player carries
-- the pack's skull item 11076 ("skull of a caveman"). No item of
-- that name exists in this fork's items.xml, so the positive branch
-- cannot fire until the item definition exists; the check is kept
-- faithful rather than inventing a substitute id.
local UNNATURAL = Storage.Quest.U8_54.UnnaturalSelection
local SKULL_ITEM = 11076

local allAround = MoveEvent()
local allAroundConfig = {
	{ text = "You hold the skull up high. You can resist the urge to have it look through a telescope though.", position = Position(33263, 31834, 1) },
	{ text = "You hold up the skull and let it take a peek over the beautiful elven town through the dense leaves.", position = Position(32710, 31668, 1) },
	{ text = "Thanita gives you a really strange look as you hold up the skull, but oh well.", position = Position(32537, 31772, 1) },
	{ text = "That was a real easy one. And you are used to getting strange looks now, so whatever!", position = Position(33216, 32450, 1) },
	{ text = "Wow, it's hot up here. Luckily the skull can't get a sunburn any more, but you can, so you better descend again!", position = Position(33151, 32845, 2) },
	{ text = "Considering that higher places around here aren't that easy to reach, you think the view from here is tolerably good.", position = Position(32580, 32741, 4) },
	{ text = "Yep, that's a pretty high spot. If Lazaran ever sees what the skull sees, he'd be pretty satisfied with that nice view.", position = Position(32346, 32808, 2) },
	{ text = "Well, there are higher spots around here, but none of them is as easily reachable as this one. It just has to suffice.", position = Position(32789, 31238, 3) },
	{ text = "Nice! White in white as far as the eye can see. Time to leave before your fingers turn into icicles.", position = Position(32236, 31096, 2) },
	{ text = "That's definitely one of the highest spots in whole Tibia. If that's not simply perfect you don't know what it is.", position = Position(32344, 32265, 0) },
	{ text = "What a beautiful view. Worthy of a Queen indeed! Time to head back to Lazaran and show him what you got.", position = Position(32316, 31752, 0) },
}
function allAround.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local target = allAroundConfig[player:getStorageValue(UNNATURAL.Mission02)]
	if not target then
		return true
	end
	if player:getPosition() == target.position and player:getItemCount(SKULL_ITEM) >= 1 then
		player:setStorageValue(UNNATURAL.Mission02,
			player:getStorageValue(UNNATURAL.Mission02) + 1)
		player:say(target.text, TALKTYPE_MONSTER_SAY)
	end
	return true
end
allAround:type("stepin")
allAround:aid(12332)
allAround:register()

-- Dance floor: 3x3 grid (32990-32992, 31496-31498, 1), 16 steps.
-- A wrong step resets DanceStatus to 1 with a message; completing
-- the sequence sets Mission03 = 3, Questline = 7, speaks the
-- completion line and grants the "Talented Dancer" achievement
-- (fork achievements table entry 80, via Player:addAchievement).
local dance = MoveEvent()
local danceConfig = {
	Position(32991, 31497, 1),
	Position(32990, 31498, 1),
	Position(32991, 31497, 1),
	Position(32992, 31498, 1),
	Position(32991, 31497, 1),
	Position(32991, 31498, 1),
	Position(32990, 31497, 1),
	Position(32991, 31496, 1),
	Position(32992, 31497, 1),
	Position(32991, 31496, 1),
	Position(32991, 31497, 1),
	Position(32990, 31496, 1),
	Position(32991, 31497, 1),
	Position(32992, 31496, 1),
	Position(32991, 31497, 1),
	Position(32991, 31496, 1),
}
function dance.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local expected = danceConfig[player:getStorageValue(UNNATURAL.DanceStatus)]
	if not expected then
		return true
	end
	if position ~= expected then
		player:setStorageValue(UNNATURAL.DanceStatus, 1)
		player:say("You did it wrong. now you have to start again.", TALKTYPE_MONSTER_SAY)
		danceConfig[1]:sendMagicEffect(CONST_ME_SMALLPLANTS)
		return true
	end
	local status = player:getStorageValue(UNNATURAL.DanceStatus)
	if status == 1 then
		player:say("Dance for the mighty Krunus!", TALKTYPE_MONSTER_SAY)
	end
	player:setStorageValue(UNNATURAL.DanceStatus, status + 1)
	local nextPos = danceConfig[player:getStorageValue(UNNATURAL.DanceStatus)]
	if nextPos then
		nextPos:sendMagicEffect(CONST_ME_SMALLPLANTS)
	end
	if status + 1 > #danceConfig then
		player:setStorageValue(UNNATURAL.Mission03, 3)
		player:setStorageValue(UNNATURAL.Questline, 7)
		player:say("Krunus should be pleased.", TALKTYPE_MONSTER_SAY)
		player:addAchievement("Talented Dancer")
	end
	return true
end
dance:type("stepin")
dance:aid(12333)
dance:register()
