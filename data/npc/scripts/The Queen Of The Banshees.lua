-- The Queen of the Banshee -- final NPC of the Banshee Quest (Ghostlands).
-- Verifies the six seals in order (sacrifice -> hidden -> plague -> demonrage
-- -> true path -> logic), then grants the kiss (7th seal) which teleports the
-- player to the reward chamber. Also grants the spectral-dress permission.
-- Dialogue ported from the authentic CipSoft bansheequeen.npc behaviour and
-- realots 7.7 npc/scripts/The Queen of the Banshee.lua; converted to the
-- native OO API with PlayerStorageKeys.
local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local KISS_DEST = Position(32202, 31812, 8)

local function creatureSayCallback(cid, type, msg)
	local player = Player(cid)
	if not npcHandler:isFocused(cid) then
		return false
	end

	if msgcontains(msg, "seventh") or msgcontains(msg, "last") then
		if player:getLevel() < 60 then
			npcHandler:say("You are not experienced enough to master the challenges ahead or to receive knowledge about the seventh seal. Go and learn more before asking me again.", cid)
			npcHandler.topic[cid] = 0
		else
			npcHandler:say("If you have passed the first six seals and entered the blue fires that lead to the chamber of the seal you might receive my kiss ... It will open the last seal. Do you think you are ready?", cid)
			npcHandler.topic[cid] = 1
		end
	elseif msgcontains(msg, "kiss") and player:isPzLocked() then
		npcHandler:say("You have spilled too much blood recently and the dead are hungry for your soul. Perhaps return when you regained you inner balance.", cid)
		npcHandler.topic[cid] = 0
	elseif msgcontains(msg, "kiss") and npcHandler.topic[cid] == 6 then
		if player:getStorageValue(PlayerStorageKeys.bansheeQuestKiss) < 1 then
			npcHandler:say("Are you prepared to receive my kiss, even though this will mean that your death as well as a part of your soul will forever belong to me, my dear?", cid)
			npcHandler.topic[cid] = 7
		else
			npcHandler:say("You have already received my kiss. You should know better then to ask for it.", cid)
			npcHandler.topic[cid] = 0
		end
	elseif msgcontains(msg, "kiss") and player:getStorageValue(PlayerStorageKeys.bansheeQuestKiss) == 1 then
		npcHandler:say("You have already received my kiss. You should know better then to ask for it.", cid)
		npcHandler.topic[cid] = 0
	elseif msgcontains(msg, "kiss") then
		npcHandler:say("To receive my kiss you have to pass all other seals first.", cid)
		npcHandler.topic[cid] = 0
	elseif msgcontains(msg, "spectral dress") then
		npcHandler:say("Your wish for a spectral dress is silly. Allthough I will grant you the permission to take one. My maidens left one in a box in a room, directly south of here.", cid)
		player:setStorageValue(PlayerStorageKeys.bansheeQuestSpectralDress, 1)
		npcHandler.topic[cid] = 0
	elseif msgcontains(msg, "yes") then
		local topic = npcHandler.topic[cid]
		if topic == 7 then
			if player:isPzLocked() then
				npcHandler:say("You have spilled too much blood recently and the dead are hungry for your soul. Perhaps return when you regained you inner balance.", cid)
			else
				npcHandler:say("So be it! Hmmmmmm...", cid)
				player:teleportTo(KISS_DEST, false)
				player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				player:setStorageValue(PlayerStorageKeys.bansheeQuestKiss, 1)
			end
			npcHandler.topic[cid] = 0
		elseif topic == 1 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestSacrificeSeal) == 1 then
				npcHandler:say("Yessss, I can sense you have passed the seal of sacrifice. Have you passed any other seal yet?", cid)
				npcHandler.topic[cid] = 2
			else
				npcHandler:say("You have not passed the seal of sacrifice yet. Return to me when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		elseif topic == 2 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestHiddenSeal) == 1 then
				npcHandler:say("I sense you have passed the hidden seal as well. Have you passed any other seal yet?", cid)
				npcHandler.topic[cid] = 3
			else
				npcHandler:say("You have not found the hidden seal yet. Return when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		elseif topic == 3 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestPlagueSeal) == 1 then
				npcHandler:say("Oh yes, you have braved the plagueseal. Have you passed any other seal yet?", cid)
				npcHandler.topic[cid] = 4
			else
				npcHandler:say("You have not faced the plagueseal yet. Return when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		elseif topic == 4 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestDemonrageSeal) == 1 then
				npcHandler:say("Ah, I can sense the power of the seal of demonrage burning in your heart. Have you passed any other seal yet?", cid)
				npcHandler.topic[cid] = 5
			else
				npcHandler:say("You are not filled with the fury of the imprisoned demon. Return when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		elseif topic == 5 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestTruePathSeal) == 1 then
				npcHandler:say("So, you have managed to pass the seal of the true path. Have you passed any other seal yet?", cid)
				npcHandler.topic[cid] = 6
			else
				npcHandler:say("You have not found your true path yet. Return when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		elseif topic == 6 then
			if player:getStorageValue(PlayerStorageKeys.bansheeQuestLogicSeal) == 1 then
				npcHandler:say("I see! You have mastered the seal of logic. You have made the sacrifice, you have seen the unseen, you possess fortitude, you have filled yourself with power and found your path. You may ask me for my kiss now.", cid)
				-- stay on topic 6: the player must now say 'kiss'
			else
				npcHandler:say("You have not found your true path yet. Return to meh when you are better prepared.", cid)
				npcHandler.topic[cid] = 0
			end
		end
	elseif msgcontains(msg, "no") then
		if npcHandler.topic[cid] == 7 then
			npcHandler:say("Perhaps it is the better choice for you, my dear.", cid)
		elseif npcHandler.topic[cid] >= 1 and npcHandler.topic[cid] <= 6 then
			npcHandler:say("Then try to be better prepared next time we meet.", cid)
		end
		npcHandler.topic[cid] = 0
	end
	return true
end

keywordHandler:addKeyword({ "stay" }, StdModule.say, { npcHandler = npcHandler, text = "It's my curse to be the eternal {guardian} of this ancient {place}." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "It is my curse to be the eternal guardian of this ancient place." })
keywordHandler:addKeyword({ "guardian" }, StdModule.say, { npcHandler = npcHandler, text = "I'm the {guardian} of the {seventh} and final seal. The seal to open the last door before ... but perhaps it's better to see it with your own eyes." })
keywordHandler:addKeyword({ "seal" }, StdModule.say, { npcHandler = npcHandler, text = "I am the guardian of the {seventh} and final seal. The seal to open the last door before ... but perhaps it is better you see it with your own eyes." })
keywordHandler:addKeyword({ "place" }, StdModule.say, { npcHandler = npcHandler, text = "It served as a temple, a source of power and ... as a sender for an ancient {race} which lived a long time ago and has long been forgotten." })
keywordHandler:addKeyword({ "race" }, StdModule.say, { npcHandler = npcHandler, text = "The race that built this edifice came to this place from the stars. They ran from an enemy even more horrible than themselves. But they carried the {seed} of their own destruction in them." })
keywordHandler:addKeyword({ "seed" }, StdModule.say, { npcHandler = npcHandler, text = "This ancient race was annihilated by its own doings, that's all I know. Aeons have passed since then, but the sheer presence of this {complex} is still defiling and desecrating this area." })
keywordHandler:addKeyword({ "complex" }, StdModule.say, { npcHandler = npcHandler, text = "Its constructors were too strange for you or even me to understand. We don't know what this ... thing they built was supposed to be good for. I feel a constant twisting and binding of souls, though, that is probably only a side-effect." })
keywordHandler:addKeyword({ "ghostlands" }, StdModule.say, { npcHandler = npcHandler, text = "The place you know as the Ghostlands had a different name once ... and many names after. Too many to remember them all." })
keywordHandler:addKeyword({ "banshee" }, StdModule.say, { npcHandler = npcHandler, text = "They are my maidens. They give me comfort in my eternal watch over the last seal." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Be greeted, dear visitor. Come and stay ... a while.")
npcHandler:setMessage(MESSAGE_FAREWELL, "We will meet again.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Yes, flee from death. But know it shall be always one step behind you.")
npcHandler:addModule(FocusModule:new())
