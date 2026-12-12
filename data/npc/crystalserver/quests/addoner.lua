-- Addoner — addon-quest port (MODERN NpcsHandler style) from the in-tree
-- legacy script (data/npc/scripts/addoner.lua, TFS 0.4 API), which does
-- NOT serve under npcSystem="crystal".
-- Gap: SPAWNED but unserved under crystal. Spawn entry verified, never
-- moved: data/world/World-spawn.xml, center (32349, 32219, 7) radius 1,
-- offset (1, 0) next to Benjamin — effective position (32350, 32219, 7),
-- Thais post office. The crystalserver file created here is what makes
-- that existing spawn speak; no spawn entry is added, moved or removed.
-- Why the legacy addon quest and NOT the rl860 shop variant:
-- data/npc/lua/rl860/Addoner.lua (otservme/global860 shop selling addon
-- materials) is in the TFS folder disabled by npcSystem="crystal", and
-- it conflicts with the legacy script's behaviour. The legacy script is
-- the era-faithful Addoner (the NPC whose name is giving addons); the
-- rl860 shop list is preserved in that file for reference and is NOT
-- ported here. Flagged as a judgement call in the spec — if the
-- coordinator wants the shop variant instead, this file is replaced,
-- not supplemented (one NPC, one behaviour).
-- Outfit: lookType 134, head 78, body 88, legs 0, feet 88, addons 3 —
-- data/npc/Addoner.xml AND rl860/Addoner.lua agree. Health 100,
-- walkinterval 2000 likewise.
-- Mechanics (all verbatim from the legacy script, only the API changed):
-- each "first/second <outfit> addon" keyword asks "Did you bring me ...?";
-- "yes" checks already-owned (storage ~= -1), money and items, then
-- removes them, grants BOTH the male and female outfit addons, sets the
-- storage key and says "Here you are."; "no" declines. All legacy
-- entries carry premium = false, so no premium gate exists to port.
-- Storage keys 60001-60028 + 60055/60056 are the legacy numbers,
-- verbatim; they do not collide with fork storages (nearest fork keys
-- are the 60055x inquisition family — different numbers).
-- Deliberate omissions, see npc-leak-program/specs/s2ward/addoner.md:
--   The greet text mentions "addons" and "help", but the legacy script
--   defines NO keyword for either — both are left unwired (OPEN), not
--   answered with invented text. No leak file, no s2ward transcript.

local npcType = Game.createNpcType("Addoner")
npcType:outfit({lookType = 134, lookHead = 78, lookBody = 88, lookLegs = 0, lookFeet = 88, lookAddons = 3})
npcType:health(100)
npcType:maxHealth(100)
npcType:walkInterval(2000)
npcType:walkSpeed(100)
npcType:spawnRadius(3)
npcType:defaultBehavior()

local handler = NpcsHandler(npcType)
handler:setGreetKeywords({"hi", "hello"})
handler:setFarewellKeywords({"bye", "farewell"})
handler:setFarewellResponse({"Good bye, |PLAYERNAME|."})

local greet = handler:keyword(handler.greetWords)
greet:setGreetResponse({"Greetings |PLAYERNAME|. Will you help me? If you do, I'll reward you with nice addons! Just say 'addons' or 'help' if you don't know what to do."})

-- Addon table: {keyword, cost, {{itemId, count}, ...}, outfitMale, outfitFemale, addon, storageID}
-- Verbatim from data/npc/scripts/addoner.lua (legacy order preserved).
local addons = {
    {"first citizen addon", 0, {{5878, 100}}, 128, 136, 1, 60001},
    {"second citizen addon", 0, {{5890, 100}, {5902, 50}, {2480, 1}}, 128, 136, 2, 60002},
    {"first hunter addon", 0, {{5947, 1}, {5876, 100}, {5948, 100}, {5891, 5}, {5887, 1}, {5889, 1}, {5888, 1}}, 129, 137, 1, 60003},
    {"second hunter addon", 0, {{5875, 1}}, 129, 137, 2, 60004},
    {"first knight addon", 0, {{5880, 100}, {5892, 1}}, 131, 139, 1, 60055},
    {"second knight addon", 0, {{5893, 100}, {5924, 1}, {5885, 1}, {5887, 1}}, 131, 139, 2, 60056},
    {"first mage addon", 0, {{2182, 1}, {2186, 1}, {2185, 1}, {8911, 1}, {2181, 1}, {2183, 1}, {2190, 1}, {2191, 1}, {2188, 1}, {8921, 1}, {2189, 1}, {2187, 1}, {5904, 10}, {5809, 1}, {2193, 20}}, 130, 141, 1, 60005},
    {"second mage addon", 0, {{5903, 1}}, 130, 141, 2, 60006},
    {"first summoner addon", 0, {{5958, 1}}, 133, 138, 1, 60009},
    {"second summoner addon", 0, {{5894, 70}, {5911, 20}, {5883, 40}, {5922, 35}, {5879, 10}, {5881, 60}, {5882, 40}, {5904, 1}, {5905, 30}}, 133, 138, 2, 60010},
    {"first barbarian addon", 0, {{5884, 1}, {5885, 1}, {5910, 50}, {5911, 50}, {5886, 10}}, 143, 147, 1, 60011},
    {"second barbarian addon", 0, {{5880, 100}, {5892, 1}, {5893, 50}, {5876, 50}}, 143, 147, 2, 60012},
    {"first druid addon", 0, {{5896, 50}, {5897, 50}}, 144, 148, 1, 60013},
    {"second druid addon", 0, {{5906, 100}, {8303, 1}, {5940, 1}}, 144, 148, 2, 60014},
    {"first nobleman addon", 150000, {}, 132, 140, 1, 60015},
    {"second nobleman addon", 150000, {}, 132, 140, 2, 60016},
    {"first oriental addon", 0, {{5945, 1}}, 146, 150, 1, 60017},
    {"second oriental addon", 0, {{5883, 100}, {5895, 100}, {5891, 2}, {5912, 100}}, 146, 150, 2, 60018},
    {"first warrior addon", 0, {{5925, 100}, {5899, 100}, {5884, 1}, {10020, 1}}, 134, 142, 1, 60019},
    {"second warrior addon", 0, {{5880, 100}, {5887, 1}}, 134, 142, 2, 60020},
    {"first wizard addon", 0, {{2536, 1}, {2492, 1}, {2488, 1}, {2123, 1}}, 145, 149, 1, 60021},
    {"second wizard addon", 0, {{5922, 50}}, 145, 149, 2, 60022},
    {"first assassin addon", 0, {{5912, 50}, {5910, 50}, {5911, 50}, {5913, 50}, {5914, 50}, {5909, 50}, {5886, 10}}, 152, 156, 1, 60023},
    {"second assassin addon", 0, {{5804, 1}, {5930, 1}}, 152, 156, 2, 60024},
    {"first beggar addon", 0, {{5883, 100}, {3043, 2}}, 153, 157, 1, 60025}, -- 2 crystal coins (era 2160 = wooden railing)
    {"second beggar addon", 0, {{6107, 1}}, 153, 157, 2, 60026},
    {"first pirate addon", 0, {{6098, 100}, {6126, 100}, {6097, 100}}, 151, 155, 1, 60027},
    {"second pirate addon", 0, {{6101, 1}, {6102, 1}, {6100, 1}, {6099, 1}}, 151, 155, 2, 60028},
}

local function requirementText(entry)
    local items = entry[3]
    local cost = entry[2]
    local parts = {}
    for _, item in ipairs(items) do
        table.insert(parts, item[2] .. " " .. ItemType(item[1]):getName())
    end
    local list = table.concat(parts, ", ")
    if cost > 0 and #items > 0 then
        return list .. " and " .. cost .. " gp"
    elseif cost > 0 then
        return cost .. " gp"
    else
        return list
    end
end

local function hasAll(entry, player)
    if player:getMoney() < entry[2] then
        return false
    end
    for _, item in ipairs(entry[3]) do
        if player:getItemCount(item[1]) < item[2] then
            return false
        end
    end
    return true
end

for _, entry in ipairs(addons) do
    local keyword = entry[1]
    local outfitMale = entry[4]
    local outfitFemale = entry[5]
    local addon = entry[6]
    local storageId = entry[7]

    local node = greet:keyword(keyword)
    function node:callback(npc, player, message, handler)
        if player:getStorageValue(storageId) ~= -1 then
            return true, "You already have this addon!"
        end
        return true, "Did you bring me " .. requirementText(entry) .. " for " .. keyword .. "?"
    end

    -- Context-gated children of this addon keyword (never flat keywords):
    local yes = node:keyword("yes")
    function yes:callback(npc, player, message, handler)
        if player:getStorageValue(storageId) ~= -1 then
            return true, "You already have this addon!"
        end
        if hasAll(entry, player) then
            if entry[2] > 0 then
                player:removeMoney(entry[2])
            end
            for _, item in ipairs(entry[3]) do
                player:removeItem(item[1], item[2])
            end
            player:addOutfitAddon(outfitMale, addon)
            player:addOutfitAddon(outfitFemale, addon)
            player:setStorageValue(storageId, 1)
            return true, "Here you are."
        end
        return true, "You do not have needed items or cash!"
    end

    local no = node:keyword("no")
    no:respond("Not interested? Maybe other addon?")
end
