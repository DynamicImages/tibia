-- Alawar's Vault lever (Senja Castle cellar, short path).
-- Real mechanism (TibiaWiki + Canary action-lever.lua + 7.7 legacy
-- lever_alawarsvault.lua): the switch 2772 under the fire field, aid 4210
-- on the serving map at (32180, 31633, 8), removes the four magic walls
-- at (32186-32189, 31626, 8) and vanishes itself (wiki: "Pull the lever
-- and it will vanish, the magic walls to the north will also have
-- disappeared").
-- WALL ID NOTE (prover-proven 2026-11-13, run 70): the OTBM stores 2129
-- at those tiles, but the RUNNING server holds 2128 there (fresh boot,
-- no lever use) -- the OTB translation resolves the map's 2129 to the
-- live 2128, which is also what the grade-table run 5 observed. Canary
-- removes 2129 (modern id); this fork must remove the live 2128, so both
-- ids are removed. Replaces the OTG-era script, which fired only on mill
-- 1945/1946 (no mill carries aid 4210 anywhere on the map -- the aid is
-- on the lever) and looked for walls 1498 with an unguarded :remove()
-- that nil-errors if a wall is ever absent (grade-table run 5).
local wallIds = {2128, 2129}
local wallPos = {
    {x = 32186, y = 31626, z = 8},
    {x = 32187, y = 31626, z = 8},
    {x = 32188, y = 31626, z = 8},
    {x = 32189, y = 31626, z = 8},
}

local action = Action()
function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == 2772 then -- the vault lever
        for _, pos in pairs(wallPos) do
            for _, wallId in pairs(wallIds) do
                local wall = Tile(pos):getItemById(wallId)
                if wall then
                    wall:remove()
                end
            end
        end

        toPosition:sendMagicEffect(CONST_ME_POFF)
        item:remove() -- the lever vanishes
    end

    return true
end

action:aid(4210)
action:register()
