
local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

-- OTServ event handling functions
function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)		end
function onThink()				npcHandler:onThink()					end

	function FocusModule:init(handler)
	FOCUS_GREETSWORDS = {'charach'}
	FOCUS_FAREWELLSWORDS = {'xbxyxeewzzxxwe'}
		self.npcHandler = handler
		for i, word in pairs(FOCUS_GREETSWORDS) do
			local obj = {}
			table.insert(obj, word)
			obj.callback = FOCUS_GREETSWORDS.callback or FocusModule.messageMatcher
			handler.keywordHandler:addKeyword(obj, FocusModule.onGreet, {module = self})
		end
		
		for i, word in pairs(FOCUS_FAREWELLSWORDS) do
			local obj = {}
			table.insert(obj, word)
			obj.callback = FOCUS_FAREWELLSWORDS.callback or FocusModule.messageMatcher
			handler.keywordHandler:addKeyword(obj, FocusModule.onFarewell, {module = self})
		end
		
		return true
	end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

function creatureSayCallback(cid, type, msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end

if msgcontains(msg, 'goshak charcha') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 101
elseif msgcontains(msg, 'goshak burka bata') then
npcHandler:say("Maruk goshak ta?", 1)
npcHandler.topic[cid] = 103
elseif msgcontains(msg, 'goshak burka') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 102						
elseif msgcontains(msg, 'goshak hakhak') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 104
elseif msgcontains(msg, 'goshak bora') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 105
elseif msgcontains(msg, 'goshak tulak bora') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 106
elseif msgcontains(msg, 'goshak grofa') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 107
elseif msgcontains(msg, 'goshak donga') then
	npcHandler:say("Maruk goshak ta?", 1)
	npcHandler.topic[cid] = 108	
elseif msgcontains(msg, 'goshak batuk') then
	npcHandler:say("Ahhhh, maruk goshak batuk?", 1)
	npcHandler.topic[cid] = 109
elseif msgcontains(msg, 'goshak pixo') then
	npcHandler:say("Maruk goshak tefar pixo ul batuk?", 1)
	npcHandler.topic[cid] = 110
elseif npcHandler.topic[cid] == 101 and msgcontains(msg, 'mok') == true then
	if doPlayerRemoveMoney(cid, 25) then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2385)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end
elseif npcHandler.topic[cid] == 102 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 30) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2406)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end
elseif npcHandler.topic[cid] == 103 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 85) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2376)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end
elseif npcHandler.topic[cid] == 104 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 85) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2388)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end
elseif npcHandler.topic[cid] == 105 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 25) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2467)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end	
elseif npcHandler.topic[cid] == 106 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 90) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2484)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end	
elseif npcHandler.topic[cid] == 107 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 60) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2482)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end	
elseif npcHandler.topic[cid] == 108 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 65) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2511)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end	
elseif npcHandler.topic[cid] == 109 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 400) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	doPlayerAddItem(cid, 2456)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end	
elseif npcHandler.topic[cid] == 110 and msgcontains(msg, 'mok') then
	if doPlayerRemoveMoney(cid, 30) == true then
	npcHandler:say("Maruk rambo zambo!", 1)
	Player(cid):addItem(2544, 10)
	npcHandler.topic[cid] = 806
	else
	npcHandler:say("Maruk nixda!", 1)
	npcHandler.topic[cid] = 806
	end
	
end		
    return true
end

keywordHandler:addKeyword({'ikem'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Ikem pashak porak, bata, dora. Ba goshak maruk?"})
keywordHandler:addKeyword({'goshak porak'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Ikem pashak charcha, burka, burka bata, hakhak. Ba goshak maruk?"})
keywordHandler:addKeyword({'goshak bata'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Ikem pashak aka bora, tulak bora, grofa. Ba goshak maruk?"})
keywordHandler:addKeyword({'goshak dora'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "Ikem pashak donga. Ba goshak maruk?"})
keywordHandler:addKeyword({'yes'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "huh?"})
keywordHandler:addKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = "huh?"})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())