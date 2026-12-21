local internalNpcName = "Cranky Lizard Crone"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 339,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

-- Messages
local newAddon = "Here you are, enjoy your brand new addon!"
local noItems = "You do not have all the required items."
local already = "It seems you already have this addon, don't you try to mock me son!"

--WAYFARER START --
function WayfarerFirst(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit) < 1 then
			if player:getItemCount(11701) > 0 then
				if player:removeItem(11701, 1) then
					npcHandler:say(newAddon, cid)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 1)
					player:addOutfitAddon(367, 1)
					player:setStorageValue(Storage.WayfarerOutfit, 1)
				end
			else
				npcHandler:say(noItems, cid)
			end
		else
			npcHandler:say(already, cid)
		end
	end
end

function WayfarerSecond(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit + 1) < 1 then
			if player:getItemCount(11700) > 0 then
				if player:removeItem(11700, 1) then
					npcHandler:say(newAddon, cid)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 2)
					player:addOutfitAddon(367, 2)
					player:setStorageValue(Storage.WayfarerOutfit + 1, 1)
				end
			else
				npcHandler:say(noItems, cid)
			end
		else
			npcHandler:say(already, cid)
		end
	end
end

-- WAYFARER END --

-- THE SPIRIT WILL GET YOU (run943): transcript lines retrieved from
-- TibiaWiki spoiler via tibiaworkshop.com mirror (CC BY-SA 3.0);
-- chest positions in data/scripts/actions/quests/spirit_will_chests.lua.
-- Questline 42967: 1 = accepted, 2 = done. Reward 50 exp/level.
-- Wayfarer addon gate on completion is held until chest tiles are
-- prover-verified, so the addon functions above are unchanged.
local Spirit = Storage.Quest.U8_6.TheSpiritWillGetYou

function SpiritMission(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return
	end
	local questline = player:getStorageValue(Spirit.Questline)
	if questline < 1 then
		npcHandler:say("Yez, yez, I could need your azziztanze indeed. I am all alone, all on my own. But ZEY will not leave me in peaze. Zeir {zpiritz}, zey haunt me. Zeir {ghoztz} long for me. ...", cid)
		npcHandler:say("I need... you to bring me what zey are zearching. Zomezing I can give to zem zat ztopz zem from haunting me. In ziz beautiful {village} I have... lozt zomezing, yez. My {memory}, you know. ...", cid)
		npcHandler:say("Zere are 3 {cheztz} zomewhere in zeze gorgeouz houzez you zee around you. You zee zem, don't you? My eyezight, you know. It iz fading. And I can't remember... which houzez zey were in. ...", cid)
		npcHandler:say("But YOU are young, YOU can zee, YOU can find zem. Each of ze cheztz containz a... paper. A {will}. From memberz of my poor dezeazed family. Pleaze get zem for me, child. Will you help me?", cid)
	elseif questline == 1 then
		if player:getItemCount(11544) >= 3 then
			npcHandler:say("You have returned, I azzume you found ze lazt of ze lazt willz, yez my child? Have you?", cid)
		else
			npcHandler:say("Pleaze hurry. Don't take zo long, will you child.", cid)
		end
	else
		npcHandler:say("Leave me. Leave me... alone.", cid)
	end
end

function SpiritYes(cid, message, keywords, parameters, node)
	local player = Player(cid)
	if not player then
		return
	end
	local questline = player:getStorageValue(Spirit.Questline)
	if questline < 1 then
		player:setStorageValue(Spirit.Questline, 1)
		npcHandler:say("Good, good, pleaze hurry. Don't take zo long, will you child.", cid)
	elseif questline == 1 and player:getItemCount(11544) >= 3 then
		if not player:removeItem(11544, 3) then
			return
		end
		player:setStorageValue(Spirit.Questline, 2)
		player:addExperience(50 * player:getLevel(), true)
		npcHandler:say("Hahahahahahahaaaaaa. You did it. You brought it back. You did what I could not. What I waz forbidden to do. Bound to ziz plaze. Ze very ground I ztood on when dizazter ztruck. ...", cid)
		npcHandler:say("When everyzing waz ztill bright, ze houzez tidy, ze blozzomz blazing, ze waterz pure - I killed zem. ...", cid)
		npcHandler:say("I took care of zeir houzeholdz for zo long, zeir roomz, zeir bedz, zeir offzpring. I had enough. I could not ztand zeir fazez anymore. Ztaring down on me, adorning zemzelvez wiz decadenze. ...", cid)
		npcHandler:say("Yez, I took care of zem one lazt time, each of zem. ...", cid)
		npcHandler:say("And when I waz done and it waz all water under ze bridge, I returned, to collect my reward. My merit, my payoff. If I got my hand on each lazt will, none would benefit from zeir wealz. And I would have my revenge. ...", cid)
		npcHandler:say("AND IT WAZ TAKEN FROM ME. ...", cid)
		npcHandler:say("Zuddenly zomezing happened, ze zky darkened, ze world around me changed, all inhabitantz of ziz poor decal of a village died in ziz horrible cataztrophe. ...", cid)
		npcHandler:say("To zink zat I would've only had to WAIT. Inztead I ended up BURIED under ze remnantz of ziz dump. ...", cid)
		npcHandler:say("My goal moving infinitely far out of reach, I finally breazed my lazt. I died here all zoze yearz ago az well. ...", cid)
		npcHandler:say("Bound to ziz zoil I waz reztlezz wiz ziz unfinished affair. And YOU, YOU achieved what I could not. You retrieved ze lozt willz and NOW I AM THE GAINER. ...", cid)
		npcHandler:say("Haha, ha... ha. ...", cid)
		npcHandler:say("Why... why do I not dizappear? What'z happening? ...", cid)
		npcHandler:say("Hmmm... what? Ziz lazt document readz zat... large partz of ziz one'z heir were meant for... me? He didn't know ...", cid)
		npcHandler:say("Zo ziz iz not about my revenge? I am here for... punishment? PUNISHMENT? ZIZ IZ YOUR FAULT HUMAN! BEGONE. LEAVE. Leave me. Leave me... alone.", cid)
	end
end

keywordHandler:addKeyword({ "addons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you first & second {addons} of the following {outfit}: {Wayfarer}." })

keywordHandler:addKeyword({ "wayfarer" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask about {first addon} or {second addon}." })

keywordHandler:addKeyword({ "storage" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask about {first addon} or {second addon}." })

keywordHandler:addKeyword({ "outfit" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask about {first addon} or {second addon}." })

local missionNode = keywordHandler:addKeyword({ "mission" }, SpiritMission, {})
missionNode:addChildKeyword({ "yes" }, SpiritYes, {})
missionNode:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then. Come back when you got all neccessary items.", reset = true })

keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "llected all the required pieces, say 'yes' and voila - you got yourself an addon!" })

local node1 = keywordHandler:addKeyword({ "first addon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To achieve the first {wayfarer} addon you need to give me the Old Cape. Do you have them with you?" })
node1:addChildKeyword({ "yes" }, WayfarerFirst, {})
node1:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then. Come back when you got all neccessary items.", reset = true })

local node2 = keywordHandler:addKeyword({ "second addon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To achieve the second {wayfarer} addon you need to give me the Sedge Hat. Do you have them with you?" })
node2:addChildKeyword({ "yes" }, WayfarerSecond, {})
node2:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then. Come back when you got all neccessary items.", reset = true })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)
npcHandler:setMessage(MESSAGE_GREET, "Hello zere! Erm, iz... iz zere zomeone zere? Come clozer I can't zee zo good anymore.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Goodbye erm... your name waz... erm...")

-- npcType registering the npcConfig table
npcType:register(npcConfig)
