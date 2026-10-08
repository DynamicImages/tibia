local aolShop = TalkAction("!aol")

function aolShop.onSay(player, words, param)
    if not player then
        return false
    end

    local price = 15000
    local itemId = 2173 -- Amulet of Loss

    -- Verificar se tem gold
    if player:getMoney() < price then
        player:sendCancelMessage("You need " .. price .. " gold coins to buy an Amulet of Loss.")
        return false
    end

    -- Verificar capacidade
    if player:getFreeCapacity() < ItemType(itemId):getWeight(1) then
        player:sendCancelMessage("You don't have enough capacity.")
        return false
    end

    -- Remover gold e adicionar item
    if player:removeMoney(price) then
        player:addItem(itemId, 1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You bought an Amulet of Loss for " .. price .. " gold coins.")
        player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
    else
        player:sendCancelMessage("Error processing your purchase.")
    end

    return false
end

aolShop:register()