-- !aol -- buy an Amulet of Loss for gold, the classic companion to
-- !bless. Price is a single named constant so it is trivial to retune.
local AOL_PRICE = 10000
local AOL_ITEM_ID = 3057 -- Amulet of Loss (8.6 id; 2173 is a fence in 8.6)

local talkaction = TalkAction("!aol")

function talkaction.onSay(player, words, param)
	if not player then
		return false
	end

	if player:getItemCount(AOL_ITEM_ID) > 0 then
		player:sendCancelMessage("You already have an Amulet of Loss.")
		return false
	end

	if player:getMoney() < AOL_PRICE then
		player:sendCancelMessage("You need " .. AOL_PRICE .. " gold coins to buy an Amulet of Loss.")
		return false
	end

	if player:removeMoney(AOL_PRICE) then
		player:addItem(AOL_ITEM_ID, 1)
		player:sendTextMessage(MESSAGE_INFO_DESCR, "You bought an Amulet of Loss for " .. AOL_PRICE .. " gold coins.")
		player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
	else
		player:sendCancelMessage("Error processing your purchase.")
	end

	return false
end

talkaction:register()
