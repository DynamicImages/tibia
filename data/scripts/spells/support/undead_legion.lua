-- Undead Legion (exana mas mort): 8.6 druid spell, removed in 8.7, so it
-- belongs in an 8.6 tree. Mechanics from the RTS 8.6 script: a 3x3 area
-- around the caster in which every moveable corpse is consumed and raised
-- as a convinced Skeleton. Single-tile logic mirrors our own
-- runes/animate_dead_rune.lua (top-down item, isCorpse + isMovable,
-- Game.createMonster + addSummon). No summon-count cap here by design:
-- real Tibia noted no skeleton limit for this spell (it was used to block
-- passages with skeletons); the prover pass should confirm how many the
-- engine actually allows. Centered on the caster (RTS area semantics).

local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	if creature:getSkull() == SKULL_BLACK then
		creature:getPosition():sendMagicEffect(CONST_ME_POFF)
		creature:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return false
	end

	local raised = 0
	local center = creature:getPosition()
	for dx = -1, 1 do
		for dy = -1, 1 do
			local position = Position(center.x + dx, center.y + dy, center.z)
			local tile = Tile(position)
			if tile then
				local corpse = tile:getTopDownItem()
				if corpse then
					local itemType = corpse:getType()
					if itemType:isCorpse() and itemType:isMovable() then
						local monster = Game.createMonster("Skeleton", position, false, false, CONST_ME_TELEPORT, creature:getInstanceId())
						if monster then
							corpse:remove()
							creature:addSummon(monster)
							position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
							raised = raised + 1
						end
					end
				end
			end
		end
	end

	if raised == 0 then
		creature:getPosition():sendMagicEffect(CONST_ME_POFF)
		creature:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return false
	end
	return true
end


spell:group("support")
spell:id(201)
spell:name("Undead Legion")
spell:words("exana mas mort")
spell:level(30)
spell:mana(500)
spell:magicLevel(15)
spell:isPremium(true)
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:needLearn(false)
spell:vocation("druid", "elder druid")
spell:register()
