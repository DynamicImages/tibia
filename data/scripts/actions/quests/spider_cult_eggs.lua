-- Against the Spider Cult Quest: Spider Eggs (item 181)
-- Use the egg to break it. Per the wiki, the quest eggs have a 100% chance
-- of releasing a Giant Spider when broken. Tracks eggs destroyed in the
-- player storage so Daniel Steelsoul's mission (4 eggs) can be verified.
-- Map note: the RL 8.6 map carries no AIDs on the eggs, so this is
-- registered on the item id and applies to every spider egg.
--
-- ID CORRECTION 2026-11-14 (hourly driver): the script used 7537, but in
-- this datapack's serving item set 7537 is "remains of Koshei" (which
-- decays on /i grant and would wrongly fire this action when used).
-- The map-placed spider egg is 181 (items.xml: "a spider egg"; OTBM scan
-- of World.otbm: 338 placements of 181 incl. the Edron orc cluster at
-- (32744-32767, 31057-31102), vs 5 of 233). 181 is the id the map uses.

local EGG_ID = 181
local EGGS_REQUIRED = 4

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= EGG_ID then
        return false
    end

    local eggPos = toPosition
    item:remove(1)
    eggPos:sendMagicEffect(CONST_ME_POFF)
    Game.createMonster("Giant Spider", eggPos, false, true)

    local broken = math.max(0, player:getStorageValue(PlayerStorageKeys.spiderCultEggs))
    broken = broken + 1
    player:setStorageValue(PlayerStorageKeys.spiderCultEggs, broken)

    if broken >= EGGS_REQUIRED then
        -- Bridge to Daniel Steelsoul's mission storage: his turn-in fires
        -- on Storage.Quest.U8_1.TibiaTales.AgainstTheSpiderCult == 5, and
        -- nothing ever set it. Set it when the mission is accepted (== 1)
        -- and the 4th egg is destroyed; a player who smashed eggs before
        -- taking the mission completes by smashing one more afterwards.
        if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AgainstTheSpiderCult) == 1 then
            player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AgainstTheSpiderCult, 5)
        end
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "You have destroyed all the spider eggs! Report back to Daniel Steelsoul.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            string.format("You smash the spider egg. (%d/%d destroyed)", broken, EGGS_REQUIRED))
    end
    return true
end

action:id(EGG_ID)
action:register()
