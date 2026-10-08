local blessShop = TalkAction("!bless")

function blessShop.onSay(player, words, param)
    if not player then
        return false
    end

    local price = 100000
    local blessings = {
        {id = 1, name = "Twist of Fate"},
        {id = 2, name = "The Spiritual Shielding"},
        {id = 3, name = "The Embrace of Tibia"},
        {id = 4, name = "The Fire of the Suns"},
        {id = 5, name = "The Spark of the Phoenix"}
    }

    -- Contar blessings faltantes
    local missingBlessings = 0
    local missingNames = {}
    
    for _, bless in ipairs(blessings) do
        if not player:hasBlessing(bless.id) then
            missingBlessings = missingBlessings + 1
            table.insert(missingNames, bless.name)
        end
    end

    if missingBlessings == 0 then
        player:sendCancelMessage("You already have all 5 blessings!")
        return false
    end

    -- Verificar gold
    if player:getMoney() < price then
        player:sendCancelMessage("You need " .. price .. " gold coins to buy all 5 blessings. (You're missing " .. missingBlessings .. " blessings)")
        return false
    end

    -- Processar compra
    if player:removeMoney(price) then
        -- Adicionar todas as blessings
        for _, bless in ipairs(blessings) do
            player:addBlessing(bless.id)
        end
        
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You received all 5 blessings for " .. price .. " gold coins.")
        player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
        player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
        
        print("Player " .. player:getName() .. " bought " .. missingBlessings .. " blessings for " .. price .. " gold.")
    else
        player:sendCancelMessage("Error processing your purchase.")
    end

    return false
end

blessShop:register()