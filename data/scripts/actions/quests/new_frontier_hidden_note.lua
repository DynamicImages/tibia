-- The New Frontier Quest: hidden note in the lizard prison (position action). STAGED ONLY.
-- Source: Canary action_hidden_note.lua, verbatim logic.
-- Storage: Storage.Quest.U8_54.TheNewFrontier.Mission07.HiddenNote (42719 in our tree).
-- Item 8747 "old piece of paper" verified in our data/items/items.xml.
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local hiddenNote = Action()

function hiddenNote.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(TheNewFrontier.Mission07.HiddenNote) < 1 then
		local note = player:addItem(8747, 1)
		note:setAttribute(ITEM_ATTRIBUTE_TEXT, "Go to the secret door to the north")
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a piece of paper.")
		player:setStorageValue(TheNewFrontier.Mission07.HiddenNote, 1)
		return true
	end
end

hiddenNote:position(Position(33165, 31249, 11))
hiddenNote:register()
