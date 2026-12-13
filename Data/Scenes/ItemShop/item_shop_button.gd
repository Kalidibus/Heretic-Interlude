extends MarginContainer
var item: StringName
var price: int = 0
var item_shop_main_script: Node
var buysell: StringName 

func _on_unlock_button_pressed() -> void:
	var name = ItemDict.items_by_id.get(item).item_name
	
	if buysell == &"buy":
		if PlayerData.inventory.get(&"c0000", 0) > price:
			CharacterChanges.AddtoInventory(item, 1)
			Globals.system_message(name + " purchased!")
			CharacterChanges.RemovefromInventory(&"c0000", price)
			
			await item_shop_main_script.set_dregs()
			item_shop_main_script.fill_items(&"buy")
		else:
			Globals.system_message("Not enough Dregs.")
	if buysell == &"sell":
		if await Globals.system_message_choice("Sell " + name + " for " + str(price)+"?", "Yes", "Cancel") == "left":
			CharacterChanges.AddtoInventory(&"c0000", price)
			CharacterChanges.RemovefromInventory(item, 1)
			
			Globals.system_message(name + " sold for " + str(price) + " dregs.")
			await item_shop_main_script.set_dregs()
			item_shop_main_script.fill_items(&"sell")
	else:
		pass
