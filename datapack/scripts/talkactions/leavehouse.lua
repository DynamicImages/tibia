local talkaction = TalkAction("!leavehouse")

local function houseIsEmpty(house)
	for _, tile in pairs(house:getTiles()) do
		local items = tile:getItems()
		if items then
			for _, item in ipairs(items) do
				
				if item and not item:isNotMoveable() then
					return false
				end
			end
		end
	end
	return true
end

function talkaction.onSay(player, words, param)
	local position = player:getPosition()
	local tile = Tile(position)
	local house = tile and tile:getHouse()

	if not house then
		player:sendCancelMessage("You are not inside a house.")
		position:sendMagicEffect(CONST_ME_POFF)
		return false
	end

	if not houseIsEmpty(house) then
		player:sendCancelMessage("You must remove all items from the house before leaving it.")
		position:sendMagicEffect(CONST_ME_POFF)
		return false
	end

	local REQUIRED_ITEM_ID = ITEM_RECEIPT_SUCCESS
	local houseType = house:getType()

	if houseType == HOUSE_TYPE_NORMAL then
		local ownerGuid = house:getOwnerGuid()
		local playerGuid = player:getGuid()

		if ownerGuid == 0 then
			player:sendCancelMessage("This house has no owner.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		if ownerGuid ~= playerGuid then
			player:sendCancelMessage("You are not the owner of this house.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		house:setOwnerGuid(0)

	elseif houseType == HOUSE_TYPE_GUILDHALL then
		local guild = player:getGuild()
		if not guild then
			player:sendCancelMessage("Only Guild Leader or Vice-Leader of the owning guild can leave this guildhall.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		local houseOwnerGuildId = house:getOwnerGuild()
		local guildId = guild:getId()

		if houseOwnerGuildId == 0 then
			player:sendCancelMessage("This guildhall has no owner.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		if houseOwnerGuildId ~= guildId then
			player:sendCancelMessage("Your guild does not own this guildhall.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		if not (player:isGuildLeader() or player:isGuildVice()) then
			player:sendCancelMessage("Only Guild Leader or Vice-Leader of the owning guild can leave this guildhall.")
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		local function isValidReceipt(item)
			if not item or item:getId() ~= REQUIRED_ITEM_ID then
				return false
			end

			return item:getCustomAttribute("guildhall_receipt") == 1
				and item:getCustomAttribute("guild_id") == guildId
				and item:getCustomAttribute("house_id") == house:getId()
		end

		local function searchInContainer(container)
			for i = 0, container:getSize() - 1 do
				local item = container:getItem(i)
				if item then
					if isValidReceipt(item) then
						return item
					end
					if item:isContainer() then
						local found = searchInContainer(item)
						if found then
							return found
						end
					end
				end
			end
			return nil
		end

		local validReceipt = nil

		for slot = CONST_SLOT_HEAD, CONST_SLOT_AMMO do
			local slotItem = player:getSlotItem(slot)
			if slotItem then
				if isValidReceipt(slotItem) then
					validReceipt = slotItem
					break
				end
				if slotItem:isContainer() then
					local found = searchInContainer(slotItem)
					if found then
						validReceipt = found
						break
					end
				end
			end
		end

		if not validReceipt then
			player:sendCancelMessage(
				"You must have the original guild bank receipt for this guildhall in your inventory to leave it."
			)
			position:sendMagicEffect(CONST_ME_POFF)
			return false
		end

		validReceipt:remove(1)
		house:setOwnerGuid(0)

	else
		player:sendCancelMessage("You cannot leave this property.")
		position:sendMagicEffect(CONST_ME_POFF)
		return false
	end

	player:setStorageValue(PlayerStorageKeys.houseProtectionBase + house:getId(), -1)
	player:sendTextMessage(MESSAGE_INFO_DESCR, "You have successfully left your house.")
	position:sendMagicEffect(CONST_ME_POFF)
	return false
end

talkaction:register()
