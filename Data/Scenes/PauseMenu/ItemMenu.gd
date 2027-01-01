extends MarginContainer

var filternode
var label 
const ALL_WEAPONS_ID = 9999

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Set up for first opening
	await FillWeaponTypes()
	await ClearItems()
	await FillItems(ItemClass.subtype.consumable)
	#%Consumables.grab_focus()

func FillWeaponTypes():
	var dropdown = %WeaponDropdown
	dropdown.clear()
	var weapon_subtypes: Array[int] = []



	for item in PlayerData.inventory:
		if item is Weapon:
			if not weapon_subtypes.has(item.weapontype):
				weapon_subtypes.append(item.weapontype)

	weapon_subtypes.sort_custom(func(a: int, b: int) -> bool:
		var name_a := str(ItemClass.subtype.find_key(a))
		var name_b := str(ItemClass.subtype.find_key(b))
		return name_a < name_b
	)
	dropdown.add_item("All Weapons", ALL_WEAPONS_ID)
	for subtype_id in weapon_subtypes:
		var subtype_name := str(ItemClass.subtype.find_key(subtype_id))
		dropdown.add_item(subtype_name.capitalize().replace("_", " "), subtype_id)

	dropdown.disabled = weapon_subtypes.is_empty()
	
func ClearItems():
	var array = %Items.get_children()
	for n in array:
		%Items.remove_child(n)
		n.queue_free()
#	RemoveFilter()

	if label != null:
		label.queue_free()


func FillItems(subtype):
	var itemblock = load("res://Scenes/PauseMenu/ItemBlock.tscn")
	var count = 0
	
	for item in PlayerData.inventory:
		if item is Weapon:
			if item.weapontype == subtype:
				var n = ItemDict.items_by_id.get(item.item_id)
				%Items.add_child(itemblock.instantiate())
				%Items.get_child(count).get_node("%Name").text = item.item_name
				%Items.get_child(count).get_node("%Qty").text = str(PlayerData.GetInvItemQty(item))
				%Items.get_child(count).get_node("%Description").text = n.description
				count += 1
		else:
			var n = ItemDict.items_by_id.get(item)

			if n.item_subtype == subtype:
				%Items.add_child(itemblock.instantiate())
				%Items.get_child(count).get_node("%Name").text = n.item_name
				%Items.get_child(count).get_node("%Qty").text = str(PlayerData.GetInvItemQty(item))
				%Items.get_child(count).get_node("%Description").text = n.description
				count += 1
	if count == 0:
		label = Label.new()
		$VBoxContainer.add_child(label)
		label.text = "None"

func FillWeapons():
	var itemblock = load("res://Scenes/PauseMenu/ItemBlock.tscn")
	var count = 0
	
	for item in PlayerData.inventory:
		if item is Weapon:
			%Items.add_child(itemblock.instantiate())
			%Items.get_child(count).get_node("%Name").text = item.item_name
			%Items.get_child(count).get_node("%Qty").text = str(PlayerData.GetInvItemQty(item))
			%Items.get_child(count).get_node("%Description").text = ItemDict.items_by_id.get(item.item_id).description
			count += 1
	if count == 0:
		label = Label.new()
		$VBoxContainer.add_child(label)
		label.text = "None"

func _on_crafting_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.component)

func _on_head_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.head)

func _on_body_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.body)

func _on_gloves_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.gloves)

func _on_pants_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.footwear)

func _on_rings_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.ring)

func _on_necklaces_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.necklace)

func _on_hand_pressed() -> void:
	ClearItems()
	var dropdown = %WeaponDropdown
	var selected_id: int = dropdown.get_selected_id()
	
	if selected_id == ALL_WEAPONS_ID:
		FillWeapons()
	else:
		FillItems(selected_id)

func _on_augments_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.augments)

func _on_key_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.key)

func _on_items_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.consumable)


func _on_blueprints_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.subtype.blueprint)


func _on_other_pressed() -> void:
	ClearItems()
	FillItems(ItemClass.type.other)


func _on_weapon_dropdown_item_selected(index: int) -> void:
	var selected_id: int = %WeaponDropdown.get_item_id(index)
	ClearItems()
	
	if selected_id == ALL_WEAPONS_ID:
		FillWeapons()
	else:
		FillItems(selected_id)
