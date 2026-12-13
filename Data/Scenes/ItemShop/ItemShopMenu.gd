extends MarginContainer

@onready var container = %ItemContainer
@onready var type_option: OptionButton = %OptionButton
@onready var unlock_node = preload("res://Scenes/ItemShop/UnlockGUIBox.tscn")
@onready var item_node = preload("res://Scenes/ItemShop/ItemShopButton.tscn")

func _ready() -> void:
#fill the blueprints
	fill_blueprints()
#fill option button
	type_option.clear()
	for type_name in ItemClass.subtype.keys():
		var type_id: int = ItemClass.subtype[type_name]
		var display_name :String = type_name.capitalize().replace("_", " ")
		type_option.add_item(display_name, type_id)

func fill_items():
	for child in %BuySellContainer.get_children():
		child.queue_free()
	if not PlayerData.blacksmith_inventory.is_empty():
		for n: StringName in PlayerData.blacksmith_inventory:
			var node = item_node.instantiate()
			node.get_node("%ItemName").text = ItemDict.items_by_id.get(n).item_name
			node.get_node("%Price").text = str(ItemDict.items_by_id.get(n).purchase_price)
			node.get_node("%Description").text = str(ItemDict.items_by_id.get(n).description)
			#add variables to the node so unlock button can know what the item is. I tried connected it here, but don't think that will work.
			%BuySellContainer.add_child(node)


func fill_blueprints():
	for child in container.get_children():
		child.queue_free()
	if not PlayerData.inventory.is_empty():
		for n :StringName in PlayerData.inventory:
			var item: ItemClass = ItemDict.items_by_id.get(n)
			if item.item_type == ItemClass.type.blueprint:
				var node = unlock_node.instantiate()
				container.add_child(node)
				node.fill_blueprint_requirements(item)
				node.get_node("%UnlockButton").pressed.connect(_on_blueprint_button_pressed.bind(item))

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")
	
func _on_blueprint_button_pressed(item: ItemClass) -> void:
	# Check all ingredients first so we don't partially consume materials.
	for ingredient_id: StringName in item.requirements_to_build:
		var required_qty: int = item.requirements_to_build[ingredient_id]
		var owned_qty: int = PlayerData.GetInvItemQty(ingredient_id)

		if owned_qty < required_qty:
			Globals.system_message("Not enough " + str(ingredient_id) + ": need " + str(required_qty) + ", have " + str(owned_qty))
			return

	# All requirements are available; consume them.
	for ingredient_id: StringName in item.requirements_to_build:
		var required_qty: int = item.requirements_to_build[ingredient_id]
		CharacterChanges.RemovefromInventory(ingredient_id, required_qty)
	
	CharacterChanges.RemovefromInventory(item.item_id, 1)
	Globals.system_message(item.item_name.trim_prefix("[Concept] ") + " has been manifested!")
	
	if not item.class_unlocks.is_empty():
		await PlayerData.UnlockClass(item.class_unlocks)
	if not item.item_unlocks.is_empty():
		await CharacterChanges.AddtoInventory(item.item_unlocks, 1)

	fill_blueprints()


func _on_buy_button_pressed() -> void:
	fill_items()
	%ItemsList.visible = true
	%BluePrintList.visible = false


func _on_crafting_button_pressed() -> void:
	fill_blueprints()
	%ItemsList.visible = false
	%BluePrintList.visible = true
