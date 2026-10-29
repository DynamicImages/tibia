-- Hot Cuisine Quest: cookbook dialog (orts2 mechanism, paraphrased).
-- Use id 10006 -> text dialog of the quest dishes and their ingredients.
-- Recipe content is the pack's cookbook data (quest data, not dialogue).
-- Pack quirk corrected: item.itemid -> item:getId().
local cookbook = Action()

local recipes = {
	"Rotworm Stew\n- 2 Pieces of meat\n- 2 Vials of beer\n- 20 Potatoes\n- 1 Onion\n- 1 Garlic\n- 5 Ounces of flour\n\n",
	"Hydra Tongue Salad\n- 2 Hydra tongues\n- 2 Tomatoes\n- 1 Cucumber\n- 2 Eggs\n- 1 Troll green\n- 1 Vial of wine\n\n",
	"Roasted Dragon Wings\n- 1 Fresh dead bat\n- 3 Jalapeno peppers\n- 5 Brown breads\n- 2 Eggs\n- 1 Powder herb\n- 5 Red mushrooms\n\n",
	"Tropical Fried Terrorbird\n- 1 Fresh dead chicken\n- 2 Lemons\n- 2 Oranges\n- 2 Mangos\n- 2 Vials of coconut milk\n- 1 Stone herb\n\n",
	"Banana Chocolate Shake\n- 1 Bar of chocolate\n- 1 Cream cake\n- 2 Bananas\n- 2 Vials of milk\n- 1 Sling herb\n- 1 Star herb\n\n",
	"Veggie Casserole\n- 2 Carrots\n- 2 Tomatoes\n- 2 Corncobs\n- 2 Cucumbers\n- 1 Onion\n- 1 Garlic\n- 1 Cheese\n- 20 White mushrooms\n- 5 Brown mushrooms\n\n",
	"Filled Jalapeno Peppers\n- 10 Jalapeno peppers\n- 2 Cheese\n- 1 Troll green\n- 1 Shadow herb\n- 1 Vial of mead\n- 2 Eggs\n\n",
	"Blessed Steak\n- 1 Piece of ham\n- 5 Plums\n- 1 Onions\n- 2 Beetroot\n- 1 Pumpkin\n- 2 Jalapeno peppers\n\n",
	"Northern Fishburger\n- 1 Northern pike\n- 1 Rainbow trout\n- 1 Green perch\n- 5 Shrimps\n- 2 Rolls- 1 Fern\n\n",
	"Carrot Cake\n- 5 Carrots\n- 1 Vial of milk\n- 1 Lemon\n- 10 Ounces of flour\n- 2 Eggs\n- 10 Cookies\n- 2 Peanuts",
}

function cookbook.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:showTextDialog(item:getId(), table.concat(recipes))
	return true
end

cookbook:id(10006)
cookbook:register()
