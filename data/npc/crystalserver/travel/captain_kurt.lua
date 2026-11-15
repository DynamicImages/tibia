-- Captain Kurt -- s2ward transcript port (Isle_of_Destiny/Captain_Kurt.txt), legacy KeywordHandler pattern (skeleton-preserving).
-- Greet wired is the generic repeatable hi (#1); hi #2 (adventurer's stone), #3 (no vocation), #4 (sorcerer) are state-gated: OPEN, not wired.
-- City descriptions wired flat; repeating a sailable city name is a CHILD keyword giving the transcript confirmation text, and yes/no children of that confirmation node now wire the travel itself (Oracle IoD flag follow-up, spec §2.6 / §4 Step 4).
-- The later standalone 'sail' turn, and the hi->no / hi->(any) greet branches, are context-gated: OPEN. 'traver'/'sactle' spellings are verbatim from the transcript. See npc-leak-program/specs/s2ward/captain_kurt.md.
-- GOLD GATE HELD / UNWIRED (see kurtTravelHandler): TibiaWiki contradicts itself (2000 vs 1000) and no second source settles it. PREMIUM-REFUSAL WORDING: plain, flagged for parent approval (no transcript refusal turn exists).
local internalNpcName = "Captain Kurt"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

-- Kurt travel (Oracle IoD flag follow-up; npc-leak-program/specs/oracle-iod-flag-spec.md §2.6, §4 Step 4).
-- Town ids are the World.otbm town nodes from the spec (Venore 1, Thais 2, Carlin 4,
-- Ab'Dendriel 5, Liberty Bay 7, Port Hope 8, Ankrahmun 9, Darashia 10, Edron 11) --
-- NOT data/npc/lib/npc.lua TOWNS_LIST (a legacy enum where Venore = 14, Thais = 13, ...).
-- Premium flags come from the transcript city lines themselves (research-inputs/s2ward-tibia/
-- data/npcs/text/Isle_of_Destiny/Captain_Kurt.txt): the five towns whose description opens
-- "Only for premium travellers!" are premium; the other four are free-account towns.
-- Gate order on yes: vocation FIRST, then premium, then sail. No level gate (none sourced,
-- spec §2.6). No fare: the single Kurt sailing is free (transcript ship line: "The traver
-- is fo' free. Just once though!"); no fare table exists for later sailings (there are none).
-- GOLD GATE HELD / UNWIRED: TibiaWiki contradicts itself (2000 in one sentence, 1000 in the
-- next) and no second source settles it (the orts2 Kurt script is a bare skeleton; web search
-- only repeats the same TibiaWiki note; the in-tree 'donate' line is not a gate). The player
-- can deposit at Raffael, whose serving file keeps classic bank lines, so this is a known
-- divergence, not a stranding risk. Do NOT wire a cap from either figure without a settling source.
-- No sailed-once storage key is used or proposed: Kurt can only ever sail an IoD player once
-- (no return to IoD exists), so the single sailing needs no flag; no storages.lua edit is needed.
-- Sailing order mirrors the_oracle.lua (say, setTown, effect, teleport, effect) so no state
-- is read after the teleport (FocusModule releases the interaction on teleport).
-- 5-arg crystal KeywordNode callback form: KeywordNode:processMessage calls
-- callback(cid, message, keywords, parameters, node). The previous 6-arg legacy
-- form (npc, creature, ...) received the "yes"/"no" string as creature, so
-- Player(creature) was nil and every yes/no child silently returned false.
local function kurtTravelHandler(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return false
	end

	if parameters.decline == true then
		-- Transcript 'no' turn, verbatim (Captain_Kurt.txt, final 'no' turn). "Thais Peninsula"
		-- inside this quoted line is NOT wired as a destination (it has no description turn of
		-- its own and no town id); the line is quoted speech, not a destination list.
		npcHandler:say("Changed yer mind? What city d'ya wanna head to, Ab'Dendriel, {Ankrahmun}, {Carlin}, {Darashia}, {Edron}, {Liberty Bay}, {Port Hope}, {Thais}, {Thais} Peninsula or {Venore}?", cid)
		-- Back to city choice (captain_dreadnought.lua decline idiom); no state changed, no town set.
		npcHandler.keywordHandler:moveUp(cid, 1)
		return true
	end

	-- Gate 1 (FIRST): vocation. Transcript passage/sail/travel refusal, verbatim.
	if player:getVocation():getId() == VOCATION.ID.NONE then
		npcHandler:say("Nope, yer not going anywhere. Can't transport ya without a {vocation}, y'know?", cid)
		return true
	end

	-- Gate 2: premium towns only. Refusal wording is PLAIN, not transcript wording:
	-- the transcript has NO premium-refusal turn (spec §4 Step 4 / table row 4c). The only
	-- sourced premium texts are the city-line prefix ("Only for premium travellers!") and the
	-- 'premium'-topic line; neither is a refusal turn. PARENT APPROVAL OWED on this wording.
	if parameters.premium == true and not player:isPremium() then
		npcHandler:say("Only for {premium} travellers! You need a {premium} account to {sail} to " .. parameters.townName .. ".", cid)
		return true
	end

	-- Sail (free, once; no money taken). Sail line is the transcript's only sail-outcome
	-- line, verbatim (Captain_Kurt.txt, final 'yes' turn).
	-- The sail line is NOT said synchronously: NpcHandler:say queues one pending
	-- say per focus and every new say cancels the pending one, so the teleport
	-- farewell (fired when focus releases on teleport) always cancels the
	-- synchronous sail line and only the farewell reaches the wire. The sail
	-- line goes out on its own tick via addEvent (500 ms, beholder idiom):
	-- the callback re-fetches the player by id and bails if gone, then says
	-- directly on the NPC object, so it neither cancels nor is cancelled by
	-- the farewell's pending say. Travel itself stays immediate, so the
	-- farewell still fires on its own later tick.
	local sailPlayerId = cid
	local sailNpcId = Npc():getId()
	addEvent(function(pid, nid)
		local sailPlayer = Player(pid)
		if not sailPlayer then
			return
		end
		local sailNpc = Npc(nid)
		if not sailNpc then
			return
		end
		sailNpc:say("And off we go! If yer lost, dun forget t'talk to Hector at the port for directions to get a head start!", TALKTYPE_PRIVATE_NP, false, sailPlayer, sailNpc:getPosition())
	end, 500, sailPlayerId, sailNpcId)
	player:setTown(Town(parameters.townId))
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:teleportTo(Town(parameters.townId):getTemplePosition())
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

keywordHandler:addKeyword({ "kurt" }, StdModule.say, { npcHandler = npcHandler, text = "Hrm?" })
keywordHandler:addKeyword({ "passage" }, StdModule.say, { npcHandler = npcHandler, text = "Nope, yer not going anywhere. Can't transport ya without a {vocation}, y'know?" })
keywordHandler:addKeyword({ "sail" }, StdModule.say, { npcHandler = npcHandler, text = "Nope, yer not going anywhere. Can't transport ya without a {vocation}, y'know?" })
keywordHandler:addKeyword({ "travel" }, StdModule.say, { npcHandler = npcHandler, text = "Nope, yer not going anywhere. Can't transport ya without a {vocation}, y'know?" })
keywordHandler:addKeyword({ "donate" }, StdModule.say, { npcHandler = npcHandler, text = "Y'dun have more than 1000 gold pieces. Keep yer li'l pennies." })
keywordHandler:addKeyword({ "vocation" }, StdModule.say, { npcHandler = npcHandler, text = "Ya must have one if ya wanna leave here. Need some power before going to the {main} continent, aye!" })
keywordHandler:addKeyword({ "main" }, StdModule.say, { npcHandler = npcHandler, text = "Y'chose a peaceful world. Ain't much danger from other guys. Just beware the monsters, y'know. Wanna go there, ask fo' a {passage}." })
keywordHandler:addKeyword({ "masters" }, StdModule.say, { npcHandler = npcHandler, text = "Lemme get this right, ahum. {Estrella}, {Hykrion}, {Narai} and {Yandur}. Aye, that's it." })
keywordHandler:addKeyword({ "ship" }, StdModule.say, { npcHandler = npcHandler, text = "She's pretty, ain't she? Will bring ya almost anywhere. Though a young seadog such as you should consider to {travel} to Hector's Peninsula first. The traver is fo' free. Just once though! Gotta ask fo' a {passage}." })
keywordHandler:addKeyword({ "hykrion" }, StdModule.say, { npcHandler = npcHandler, text = "Harr. My training partner, aye. Talk t'him for {knight} info." })
keywordHandler:addKeyword({ "knight" }, StdModule.say, { npcHandler = npcHandler, text = "Rock solid {vocation}. Easy t'play, hard t'master." })
keywordHandler:addKeyword({ "yandur" }, StdModule.say, { npcHandler = npcHandler, text = "Can be nice t'have a healer around. Talk t'him for {druid} info." })
keywordHandler:addKeyword({ "druid" }, StdModule.say, { npcHandler = npcHandler, text = "Decent {vocation}. Healing's always nice." })
keywordHandler:addKeyword({ "estrella" }, StdModule.say, { npcHandler = npcHandler, text = "Scary lady. Makes me feel sorta stupid at times. Talk t'her for {sorcerer} info." })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, { npcHandler = npcHandler, text = "Turns out pretty powerful in the end." })
keywordHandler:addKeyword({ "narai" }, StdModule.say, { npcHandler = npcHandler, text = "Harrrrrrrrrr. Nuff said. Talk t'her for {paladin} info." })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, { npcHandler = npcHandler, text = "I prefer t'have my enemies closer to my face than those distance fighters. Harrr." })
keywordHandler:addKeyword({ "raffael" }, StdModule.say, { npcHandler = npcHandler, text = "A shop without rum or beer ain't a good shop. Just my opinion, man." })
keywordHandler:addKeyword({ "tibia" }, StdModule.say, { npcHandler = npcHandler, text = "That's how the whole place is called." })
keywordHandler:addKeyword({ "rookgaard" }, StdModule.say, { npcHandler = npcHandler, text = "Nah, y'dun wanna go back there." })
local city_abdendriel = keywordHandler:addKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "Ab... Den... wha'ever, I never get that spelling right. {Main} city of the elves, lots of trees 'n stuff. Very cosy and safe I guess if yer fond of nature. I can {sail} there if ya like." })
local city_abdendriel_confirm = city_abdendriel:addChildKeyword({ "ab'dendriel" }, StdModule.say, { npcHandler = npcHandler, text = "So it's Ab'Dendriel the tree city of the elves y'wanna live in? What y'say, yes or no?" })
city_abdendriel_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 5, premium = false, townName = "Ab'Dendriel" })
city_abdendriel_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_ankrahmun = keywordHandler:addKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "Only for {premium} travellers! Desert pyramid city close to the ocean, far too hot and dry for my taste. But word is there are good hunting grounds nearby. I can {sail} there if ya like." })
local city_ankrahmun_confirm = city_ankrahmun:addChildKeyword({ "ankrahmun" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Ankrahmun}, the pyramid city in the desert y'wanna live in? What y'say, yes or no?" })
city_ankrahmun_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 9, premium = true, townName = "Ankrahmun" })
city_ankrahmun_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_carlin = keywordHandler:addKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "A city ruled by crazy amazon women! Blimey! Depends on yer taste whether ya think that's good or not. Harr. I can {sail} there if ya like." })
local city_carlin_confirm = city_carlin:addChildKeyword({ "carlin" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Carlin}, the city under womens rule, a rival to {Thais} y'wanna live in? What y'say, yes or no?" })
city_carlin_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 4, premium = false, townName = "Carlin" })
city_carlin_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_darashia = keywordHandler:addKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "Only for {premium} travellers! One of the two desert cities. Built around an oasis. Decent location for a newcomer. I can {sail} there if ya like." })
local city_darashia_confirm = city_darashia:addChildKeyword({ "darashia" }, StdModule.say, { npcHandler = npcHandler, text = "So it's oasis town of {Darashia} y'wanna live in? What y'say, yes or no?" })
city_darashia_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 10, premium = true, townName = "Darashia" })
city_darashia_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_edron = keywordHandler:addKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "Only for {premium} travellers! Quiet little castle city on an island in the north-eastern part of {Tibia}. Good place for starters, really. I can {sail} there if ya like." })
local city_edron_confirm = city_edron:addChildKeyword({ "edron" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Edron}, the sactle city of knightly valor and the academy of magic y'wanna live in? What y'say, yes or no?" })
city_edron_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 11, premium = true, townName = "Edron" })
city_edron_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_liberty_bay = keywordHandler:addKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "Only for {premium} travellers! {Liberty Bay} is on an island group in the South Seas. Pirates 'n stuff, y'know. Gotta be careful, but good hunting location. I can {sail} there if ya like." })
local city_liberty_bay_confirm = city_liberty_bay:addChildKeyword({ "liberty bay" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Liberty Bay}, the sailors city y'wanna live in? What y'say, yes or no?" })
city_liberty_bay_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 7, premium = true, townName = "Liberty Bay" })
city_liberty_bay_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_port_hope = keywordHandler:addKeyword({ "port hope" }, StdModule.say, { npcHandler = npcHandler, text = "Only for {premium} travellers! {Port Hope} is an outpost right in the middle of the jungle. Who'd want to go there?? Except for really crazy adventurers? I can {sail} there if ya like." })
local city_port_hope_confirm = city_port_hope:addChildKeyword({ "port hope" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Port Hope}, the pioneers city in the jungle y'wanna live in? What y'say, yes or no?" })
city_port_hope_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 8, premium = true, townName = "Port Hope" })
city_port_hope_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_thais = keywordHandler:addKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "Old-school city. Actually the oldest {main} city in {Tibia}. Be careful on those streets, there're bandits everywhere. I can {sail} there if ya like." })
local city_thais_confirm = city_thais:addChildKeyword({ "thais" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Thais}, the oldest of the human kingdoms y'wanna live in? What y'say, yes or no?" })
city_thais_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 2, premium = false, townName = "Thais" })
city_thais_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
local city_venore = keywordHandler:addKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "Harrr, one of the richest cities, filled with merchants. Dunno though why they built it over a stinking swamp though. I can {sail} there if ya like." })
local city_venore_confirm = city_venore:addChildKeyword({ "venore" }, StdModule.say, { npcHandler = npcHandler, text = "So it's {Venore}, the rich swampcity of traders y'wanna live in? What y'say, yes or no?" })
city_venore_confirm:addChildKeyword({ "yes" }, kurtTravelHandler, { townId = 1, premium = false, townName = "Venore" })
city_venore_confirm:addChildKeyword({ "no" }, kurtTravelHandler, { decline = true })
keywordHandler:addKeyword({ "hectors peninsula" }, StdModule.say, { npcHandler = npcHandler, text = "So it's Hector's Peninsula to the east of {Thais}, recommended for new heroes, as yer new home? I can {sail} there if ya like." })
keywordHandler:addKeyword({ "kazordoon" }, StdModule.say, { npcHandler = npcHandler, text = "The underground dwarven city. Doesn't have a real harbour, so I can't bring ya there, y'know." })
keywordHandler:addKeyword({ "yalahar" }, StdModule.say, { npcHandler = npcHandler, text = "Now that must be one o' the biggest cities I've ever seen. Might be not cosy for a newcomer like yerself though. And I can't {sail} there anyway... they don't let everyone enter their fine pretty harbour, y'know." })
keywordHandler:addKeyword({ "rathleton" }, StdModule.say, { npcHandler = npcHandler, text = "Curious place for sure. Full of strange machines and monsters. Would be quite dangerous for ye'. I don't know who to traverse the treacherous reefs around the isle anyway." })
keywordHandler:addKeyword({ "svargrond" }, StdModule.say, { npcHandler = npcHandler, text = "Nah, can't bring ya there. Those nordic barbarians have their own rules of who they wanna let live in their city. But go there sometime, heard it's quite interesting." })
keywordHandler:addKeyword({ "roshamuul" }, StdModule.say, { npcHandler = npcHandler, text = "Dangerous area, for sure. Far too dangerous for someone like you. A place of demons and nightmares they say. The inquisition would never allow me to drop you into your sure death." })
keywordHandler:addKeyword({ "krailos" }, StdModule.say, { npcHandler = npcHandler, text = "That's a faraway grassland, inhabited by savage ogres." })
keywordHandler:addKeyword({ "premium" }, StdModule.say, { npcHandler = npcHandler, text = "Some regions in the world can't be accessed by everyone. Gotta pay, y'know? If y'spend some real cash fo' {premium} time, I can bring ya t'much cooler locations." })

npcHandler:setMessage(MESSAGE_GREET, "Harr! Wanna go off this island? Need me an' my {ship}!")

npcHandler:setMessage(MESSAGE_FAREWELL, "Hrrrm. Better y'stay here for a bit, aight.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
