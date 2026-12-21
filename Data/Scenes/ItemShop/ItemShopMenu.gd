extends MarginContainer

@onready var container = %ItemContainer
@onready var type_option: OptionButton = %OptionButton
@onready var unlock_node = preload("res://Scenes/ItemShop/UnlockGUIBox.tscn")
@onready var item_node = preload("res://Scenes/ItemShop/ItemShopButton.tscn")
const BREATHING_SHADER = preload("res://Shaders/breathing.gdshader")
const CANT_AFFORD_COLOUR: Color = Color(0.596, 0.0, 0.0, 1.0)

func _ready() -> void:
#fill the blueprints
	fill_blueprints()
#fill option button
	type_option.clear()
	for type_name in ItemClass.subtype.keys():
		var type_id: int = ItemClass.subtype[type_name]
		var display_name :String = type_name.capitalize().replace("_", " ")
		type_option.add_item(display_name, type_id)
	#ShopKeeperAnimation()
	set_dregs()
	
	await get_tree().create_timer(0.2).timeout
	%CraftingButton.grab_focus()
	
func fill_items(buysell:StringName):
	var inventory: Dictionary
	
	for child in %BuySellContainer.get_children():
		child.queue_free()
		
	if buysell == &"buy":
		inventory = PlayerData.blacksmith_inventory
	if buysell == &"sell":
		inventory = PlayerData.inventory

	if not inventory.is_empty():
		for n: StringName in inventory:
			if ItemDict.items_by_id.get(n).can_be_sold == false: 
				pass
			else:
				var cost: int = 0 
				var node = item_node.instantiate()

				if buysell == &"buy":
					cost = ItemDict.items_by_id.get(n).purchase_price
				if buysell == &"sell":
					cost = ItemDict.items_by_id.get(n).sell_value

				node.get_node("%ItemName").text = ItemDict.items_by_id.get(n).item_name
				node.get_node("%Price").text = str(cost)
				node.get_node("%Description").text = str(ItemDict.items_by_id.get(n).description)
				
				#needed to allow button to know what items to buy
				node.item = n
				node.price = cost
				node.item_shop_main_script = self
				node.buysell = buysell
				node.purchased.connect(ReturnFocus)
				if buysell == &"buy" and ItemDict.items_by_id.get(n).purchase_price > PlayerData.inventory.get(&"c0000", 0):
					node.get_node("%Price").add_theme_color_override("font_color", CANT_AFFORD_COLOUR)
			
				%BuySellContainer.add_child(node)

	if %BuySellContainer.get_children().is_empty():
		var label = Label.new()
		label.text = "No Items Available."
		container.add_child(label)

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

	if container.get_children().is_empty(): #this makes it so repeatedly clicking the crafting button causes it to empty every other time. fix later.
		var label = Label.new()
		label.text = "No Blueprints Available."
		container.add_child(label)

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
	fill_items(&"buy")
	%ItemsList.visible = true
	%BluePrintList.visible = false

func _on_sell_button_pressed() -> void:
	fill_items(&"sell")
	%ItemsList.visible = true
	%BluePrintList.visible = false

func _on_crafting_button_pressed() -> void:
	fill_blueprints()
	%ItemsList.visible = false
	%BluePrintList.visible = true

func set_dregs():
	%PlayerDregsCount.text = str(PlayerData.inventory.get(&"c0000", 0))

func ShopKeeperAnimation():
	var material := ShaderMaterial.new()
	material.shader = BREATHING_SHADER
	material.set_shader_parameter("phase", randf_range(0.0, 5))
	$ShopKeeper.material = material

func ReturnFocus():
	%CraftingButton.grab_focus()
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://Scenes/Start.tscn")
