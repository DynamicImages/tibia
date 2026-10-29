-- A149 B7 — Thais exhibition levers (27 aids: 50030-50056)
-- Source mechanism + sound lines: research-inputs/angelion-86
--   data/actions/scripts/other/thaisExhibition.lua (359 lines, read in full).
--   Sound lines are pack script content, ported verbatim (like Batch 1's
--   ported pack say lines) — NOT wiki text. Crystalserver-zimbadev's
--   thais_exhibition.lua exists but was NOT used (format-reference-only
--   rule for zimbadev; its text is never reproduced).
-- Fork translations:
--   * Lever pair 1945/1946 (pack) -> 2772/2773 (fork). Lever tiles
--     confirmed on the live map (switch 2772 with correct aids, sampled
--     50030/50031/50032/50034/50040/50042).
--   * Exhibit lookup order: OUR map's exhibit itemid first, then
--     angelion's itemid (so a mapper-placed angelion item later still
--     works), then toggle pairs. TRANSFORMS APPLY ONLY when the matched
--     item IS the angelion source id (or its toggle counterpart) — for
--     our-id matches, transforms are DROPPED (e.g. 50032's 10063->10064
--     and 50037's 8976->9003 must NOT morph our 9144/8148 exhibits into
--     unrelated items; 10064 is absent from fork items anyway).
--   * Exhibit direction: lever position stepped 1 tile in the entry's dir
--     (Position:getNextPosition, verified in fork position.lua). A copy
--     of fromPosition is stepped, never fromPosition itself.
-- Map status (2026-10-26 live map, lever pos + dir tile):
--   * 12 aids HAVE an exhibit item (all on ground 2187 + trophy stand 872,
--     all carrying aid 8000): 50030 -> 9802, 50031 -> 9189 hand puppets,
--     50032 -> 9144 Epaminondas doll, 50033 -> 8154 DOLLZINHO,
--     50035 -> 8153 golden newspaper, 50036 -> 8149 Tibiacity encyclopedia,
--     50037 -> 8148 golden falcon, 50038 -> 10477 dragon goblet,
--     50039 -> 10798, 50054 -> 10800, 50055 -> 10817, 50056 -> 3997 dead rat.
--     Sounds themes match for 50031/50035/50036 — good sign the
--     aid->sounds mapping is right despite id skew.
--   * 15 aids have NO exhibit item on the adjacent tile (ground + stand
--     only): 50034, 50040, 50041, 50042, 50043, 50044, 50045, 50046,
--     50047, 50048, 50049, 50050, 50051, 50052, 50053. Their handlers are
--     still written (faithful mechanism: no exhibit -> return false,
--     lever stays off) and the aids are reported EXHIBIT-ABSENT (mapper
--     placement owed).
-- One Action per aid (loop factory; each aid gets its own Action object,
-- aid bind, and registration — never a single multi-aid bind).

local LEVER_OFF = 2772
local LEVER_ON = 2773
local DEFAULT_LEVER_DURATION = 6000
local DEFAULT_TRANSFORM_DURATION = 6000

-- ourId: exhibit itemid found on OUR map (or nil). angelionId/transformid:
-- angelion's pair (transforms apply only to these). pairs: toggle entries.
local exhibits = {
	[50030] = { ourId = 9802, angelionId = 10719, dir = DIRECTION_NORTH, sounds = {
		{ text = "Hail |PLAYERNAME|, my friend!" },
		{ text = "Friends forever!" },
		{ text = "Look, how our friendship shines!" },
		{ text = "Hail Tibiafriends!" },
	} },
	[50031] = { ourId = 9189, angelionId = 10107, dir = DIRECTION_WEST, sounds = {
		{ text = "Why so serious?" },
		{ text = "These are not the puppets you are looking for..." },
		{ text = "May the roleplay be with you." },
		{ text = "An age of roleplay, and all will know, that three hundred puppets gave their last breath to defend it!" },
		{ text = "They stoles it! Sneaky little puppetses!" },
		{ text = "There was a dream that was roleplay. You could only whisper it. Anything more than a whisper and it would vanish." },
	} },
	[50032] = { ourId = 9144, angelionId = 10063, transformid = 10064, dir = DIRECTION_NORTH, sounds = {
		{ text = "Hauopa!" },
		{ text = "Yala Boom", exhibitEffect = CONST_ME_SOUND_RED },
		{ text = "Hail Portal Tibia!" },
	} },
	[50033] = { ourId = 8154, angelionId = 8982, dir = DIRECTION_WEST, sounds = {
		{ text = "Hail TibiaNordic!" },
		{ text = "So cold..." },
		{ text = "Run, mammoth!" },
	} },
	[50034] = { angelionId = 20624, dir = DIRECTION_NORTH, sounds = {
		{ text = "Hail Tibia Library!" },
		{ text = "Shhhhhh, please be quiet!" },
		{ text = "Books are great!! Aren't they?" },
	} },
	[50035] = { ourId = 8153, angelionId = 8981, dir = DIRECTION_NORTH, sounds = {
		{ text = "It's news to me." },
		{ text = "News, updated as infrequently as possible!" },
		{ text = "Extra! Extra! Read all about it!" },
		{ text = "Fresh off the press!" },
	} },
	[50036] = { ourId = 8149, angelionId = 8977, dir = DIRECTION_WEST, sounds = {
		{ text = "I own, Tibiacity owns, perfect match!" },
		{ text = "Weirdo, you're a weirdo! Actually all of you are!" },
		{ text = "All hail the control panel!" },
		{ text = "Pie for breakfast, pie for lunch and pie for dinner!" },
		{ text = "Hug me! Feed me! Hail me!" },
	} },
	[50037] = { ourId = 8148, angelionId = 8976, transformid = 9003, dir = DIRECTION_NORTH, sounds = {
		{ text = "Oh, when I get my claws on you..." },
		{ text = "Let's hunt, |PLAYERNAME|!" },
		{ text = "Hail TibiaBR.com! Flap! Flap!" },
	} },
	[50038] = { ourId = 10477, angelionId = 11394, dir = DIRECTION_NORTH, sounds = {
		{ text = "I WILL PROTECT YOUR KNOWLEDGEZZZ." },
		{ text = "FCHHH - FEEEEED ME AT TIBIAVENEZUELA.COM" },
		{ text = "I SENSE WISDOM...HUMILITY...AND...PERSEVERANCE!!!" },
		{ text = "MAY MY ETERNAL FLAME BE YOUR SHIELD AND PATH OF SUCCESS, |PLAYERNAME|!" },
	} },
	[50039] = { ourId = 10798, angelionId = 11754, dir = DIRECTION_NORTH, sounds = {
		{ text = "Mwahaha!" },
		{ text = "NO ONE WILL STOP ME THIS TIME!" },
		{ text = "THE POWER IS IN TIBIOPEDIA!" },
		{ text = "THE POWER IS MINE!" },
	} },
	[50040] = { angelionId = 13028, transformid = 13029, transformDuration = 13000, dir = DIRECTION_NORTH, sounds = {
		{ text = "Could a dead, frozen heart beat again? It felt like mine was about to." },
		{ text = "The world was born from Tibiasula's love." },
		{ text = "Look after TibiaTR's frozen heart. I've left it with you." },
		{ text = "Hail TibiaTR.net!" },
	} },
	[50041] = { angelionId = 13030, dir = DIRECTION_NORTH, sounds = {
		{ text = "For zze emperor!" },
		{ text = "Hail TibiaJourney.com!" },
		{ text = "Hail |PLAYERNAME|!" },
	} },
	[50042] = { dir = DIRECTION_NORTH, pairs = {
		{ itemid = 13032, transformid = 13033 },
		{ itemid = 13033, transformid = 13032 },
	} },
	[50043] = { angelionId = 16107, dir = DIRECTION_NORTH, sounds = {
		{ text = "My powers are limitless!" },
		{ text = "Hail Tibia Bariloche!" },
	} },
	[50044] = { angelionId = 18526, dir = DIRECTION_NORTH, sounds = {
		{ text = "Do not trade me!" },
		{ text = "Hail |PLAYERNAME|!" },
		{ text = "Hail Tibia-Market!" },
	} },
	[50045] = { angelionId = 21731, transformid = 21732, transformDuration = 7000, dir = DIRECTION_WEST, sounds = {
		{ text = "Uploading to TibiaEvents.... processing..." },
		{ text = "Say \"Rat CHeese!\"" },
		{ text = "I got the perfect shot!" },
		{ text = "Hold still...got it!" },
		{ text = "Look at this one! Wasn't this your first battle with a dragon?" },
		{ text = "This picture reminds me of the latest event." },
	} },
	[50046] = { angelionId = 18550, transformid = 18551, dir = DIRECTION_NORTH },
	[50047] = { angelionId = 16105, dir = DIRECTION_NORTH, sounds = {
		{ text = "I will petrify thisss moment! Sstonesss are forever!!!" },
		{ text = "Where isss my body?!? I'll kill you!!!" },
	} },
	[50048] = { angelionId = 16103, transformid = 16104, dir = DIRECTION_NORTH, sounds = {
		{ exhibitEffect = CONST_ME_LOSEENERGY },
	} },
	[50049] = { angelionId = 13948, transformid = 13949, dir = DIRECTION_WEST, sounds = {
		{ text = "Now you will see, |PLAYERNAME|!" },
		{ text = "More eyes for many numbers!" },
		{ text = "469!? So easy..." },
		{ text = "Numbers for Exhiti..." },
	} },
	[50050] = { dir = DIRECTION_NORTH, pairs = {
		{ itemid = 13950, transformid = 13951, sounds = {
			{ text = "Now Tibia bffff... has sound." },
			{ text = "Hail bffff... RadioTibia!" },
			{ text = "Hello bffff... |PLAYERNAME|." },
		} },
		{ itemid = 13951, transformid = 13950 },
	} },
	[50051] = { angelionId = 13946, dir = DIRECTION_NORTH, sounds = {
		{ text = "MY BRAIN... TOO MUCH... KNOWLEDGE! AAAAH!", playerEffect = CONST_ME_STUN },
		{ text = "Excalibug is lying at the heart of every true fighter." },
		{ text = "Fire is fascinating. But whether it is going to light your path or burning you till death, you can never tell." },
	} },
	[50052] = { angelionId = 13559, dir = DIRECTION_NORTH, sounds = {
		{ text = "Mhausheausheu! What a FAIL! Mwahaha!" },
		{ text = "Hail |PLAYERNAME|! You are wearing old socks!" },
		{ text = "ou are so unpopular even your own shadow refuses to follow you." },
		{ text = "Have fun with FunTibia.com!" },
	} },
	[50053] = { angelionId = 12667, dir = DIRECTION_WEST, sounds = {
		{ text = "Come closer, I will show some Tibian mysteries to you!" },
		{ text = "Feel the eternity of Tibiafans.se!" },
		{ text = "|PLAYERNAME|, you are worthy to feel the power of Tibiafans.se! HAIL TIBIAFANS!" },
	} },
	[50054] = { ourId = 10800, angelionId = 11756, dir = DIRECTION_NORTH, sounds = {
		{ text = "Hail |PLAYERNAME|!" },
		{ text = "Hail TibiaSpy.com!" },
		{ text = "Wrrrzzzgggrrzzzz..." },
		{ text = "Yummy..." },
	} },
	[50055] = { ourId = 10817, angelionId = 11773, dir = DIRECTION_NORTH, sounds = {
		{ text = "According to tibia-wiki.net, Jalapeño Peppers are as hot and famous as the place they come from - Ankrahmun." },
		{ text = "According to tibia-wiki.net, a Bulb of Garlic is a great spice AND protection against vampires." },
		{ text = "According to tibia-wiki.net, star and sling herbs taste like cinnamon and vanilla." },
	} },
	[50056] = { ourId = 3997, angelionId = 11401, transformid = 11402, transformDuration = 7000, dir = DIRECTION_NORTH, sounds = {
		{ text = "Click! You don't seem experienced enough to open this properly." },
		{ text = "Click! The box won't open for you." },
		{ text = "Click! This item is too precious for a newbie. You are unable to open it." },
	} },
}

local function resetExhibit(exhibitPosition, aid)
	local entry = exhibits[aid]
	if not entry or not entry.transformid then
		return
	end
	local tile = Tile(exhibitPosition)
	local transformed = tile and tile:getItemById(entry.transformid)
	if transformed then
		transformed:transform(entry.angelionId)
	end
end

local function resetLever(leverPosition)
	local tile = Tile(leverPosition)
	local lever = tile and tile:getItemById(LEVER_ON)
	if lever then
		lever:transform(LEVER_OFF)
	end
end

for aid, entry in pairs(exhibits) do
	local exhibition = Action()
	function exhibition.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if item:getId() == LEVER_ON then
			return false
		end
		local exhibitPosition = Position(fromPosition.x, fromPosition.y, fromPosition.z)
		exhibitPosition:getNextPosition(entry.dir)
		local exhibitTile = Tile(exhibitPosition)
		if not exhibitTile then
			return false
		end
		local exhibitItem = nil
		local isToggle = false
		local active = entry
		if entry.ourId then
			exhibitItem = exhibitTile:getItemById(entry.ourId)
		end
		if not exhibitItem and entry.angelionId then
			exhibitItem = exhibitTile:getItemById(entry.angelionId)
		end
		if not exhibitItem and entry.pairs then
			for i = 1, #entry.pairs do
				local candidate = exhibitTile:getItemById(entry.pairs[i].itemid)
				if candidate then
					exhibitItem = candidate
					isToggle = true
					active = entry.pairs[i]
					break
				end
			end
		end
		if not exhibitItem then
			return false
		end
		local sounds = active.sounds or entry.sounds
		if sounds and #sounds > 0 then
			local sound = sounds[math.random(#sounds)]
			if sound.text then
				player:say(sound.text:gsub("|PLAYERNAME|", player:getName()), TALKTYPE_MONSTER_SAY, false, nil, exhibitPosition)
			end
			if sound.exhibitEffect then
				exhibitPosition:sendMagicEffect(sound.exhibitEffect)
			end
			if sound.playerEffect then
				player:getPosition():sendMagicEffect(sound.playerEffect)
			end
		end
		-- Transforms fire ONLY for angelion-id / toggle matches, never
		-- for our-id matches (see header).
		local transformed = false
		if active.transformid and exhibitItem:getId() ~= entry.ourId then
			exhibitItem:transform(active.transformid)
			transformed = true
		end
		item:transform(LEVER_ON)
		addEvent(resetLever, DEFAULT_LEVER_DURATION, toPosition)
		if transformed and not isToggle then
			addEvent(resetExhibit, entry.transformDuration or DEFAULT_TRANSFORM_DURATION, exhibitPosition, aid)
		end
		return true
	end
	exhibition:aid(aid)
	exhibition:register()
end
