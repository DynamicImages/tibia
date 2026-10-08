--- Script corrected by johncorex, now the house can only be sold if the player removes items from the house.

local talkaction = TalkAction("!sellhouse")

local function houseIsEmpty(house)
	for _, tile in pairs(house:getTiles()) do
		local items = tile:getItems()
		if items then
			for _, item in ipairs(items) do
				
				if not item:isNotMoveable() then
					return false
				end
			end
		end
	end
	return true
end

function talkaction.onSay(player, words, param)
	
	local tile = player:getTile()
	if not tile then
		player:sendCancelMessage("You must stand inside your house to sell it.")
		return false
	end

	local house = tile:getHouse()
	if not house then
		player:sendCancelMessage("You must stand inside your house to sell it.")
		return false
	end

	if not houseIsEmpty(house) then
		player:sendCancelMessage(
			"You must remove all items from your house before selling it."
		)
		return false
	end

	local tradePartner = Player(param)
	if not tradePartner or tradePartner == player then
		player:sendCancelMessage("Trade player not found.")
		return false
	end

	local returnValue = house:startTrade(player, tradePartner)
	if returnValue ~= RETURNVALUE_NOERROR then
		player:sendCancelMessage(returnValue)
	end

	return false
end

talkaction:separator(" ")
talkaction:register()