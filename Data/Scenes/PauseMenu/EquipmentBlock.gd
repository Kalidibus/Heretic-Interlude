extends MarginContainer

var node_item
var slot 
var matching_items: Array = []
var charid

signal equipment_changed
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func SetSkill(item, blank_slot : String = "BLANK"):
	if item == null:
		match blank_slot:
			&"WEP1":
				%item_slot.text = ItemClass.slot.find_key(ItemClass.slot.main_hand).capitalize().replace("_", " ")
			&"WEP2":
				%item_slot.text = ItemClass.slot.find_key(ItemClass.slot.off_hand).capitalize().replace("_", " ")
			&"HEAD":
				%item_slot.text = ItemClass.slot.find_key(ItemClass.slot.head).capitalize().replace("_", " ")
			&"BODY":
				%item_slot.text = ItemClass.slot.find_key(ItemClass.slot.body).capitalize().replace("_", " ")
			&"SHOES":
				%item_slot.text = ItemClass.slot.find_key(ItemClass.slot.footwear).capitalize().replace("_", " ")
			#_:
			#	%item_slot.text = "BLANK"
		%item_name.text = "None Equipped"
		%item_stats.text = " - "
		%item_rarity.text = " - "
		%item_description.text = " - "
	else:
		if item is Weapon:
			var itemfile = ItemDict.items_by_id.get(item.item_id)
			slot = itemfile.item_slot
			%item_slot.text = str(ItemClass.slot.find_key(itemfile.item_slot)).capitalize().replace("_", " ")
			%item_name.text = item.item_name
			%item_stats.text = format_stat_modifiers(item)
			%item_rarity.text = str(ItemClass.rarity.find_key(itemfile.item_rarity))
			%item_description.text = itemfile.description
			
		else:
			slot = item.item_slot
		
			%item_slot.text = str(ItemClass.slot.find_key(item.item_slot)).capitalize().replace("_", " ")
			%item_name.text = item.item_name
			%item_stats.text = format_stat_modifiers(item)
			%item_rarity.text = str(ItemClass.rarity.find_key(item.item_rarity))
			%item_description.text = item.description


func format_stat_modifiers(item) -> String:
	var parts: Array[String] = []
	var stats
	if item is Weapon:
		stats = ItemDict.ReturnWeaponStatDict(item)
	else: 
		stats = item.stat_modifiers
	if stats.is_empty(): return "None"
	
	for stat in stats:
		var stat_name := str(Entity.stat.find_key(stat))
		var value: int = stats[stat]
		var ysign := "+" if value >= 0 else ""

		parts.append("%s (%s%s)" % [stat_name, ysign, value])

	return " / ".join(parts)



func _on_eqp_button_pressed() -> void:
	var item_popup = %PopupMenu

	item_popup.clear()
	matching_items.clear()

	for item in PlayerData.inventory:
		var file
		if item is StringName:
			file = ItemDict.items_by_id.get(item)
			if file.item_slot != slot:
				continue
			var index := matching_items.size()
			matching_items.append(file)
			
			item_popup.add_item(file.item_name, index)
		if item is Weapon:
			file = item
			if slot != ItemClass.slot.main_hand:
				continue

			var index := matching_items.size()
			matching_items.append(file)

			item_popup.add_item(file.item_name, index)

	if matching_items.is_empty():
		item_popup.add_item("No other items to equip...", 0)
		item_popup.set_item_disabled(0, true)
		#return
	
	# Open the menu near the clicked EquipButton.
	item_popup.position = Vector2i(%EqpButton.global_position)
	item_popup.popup()


func _on_popup_menu_id_pressed(item_id: int) -> void:
	var item = matching_items[item_id]
	
	if item is Weapon:
		CharacterChanges.add_equipment(charid, item, "party")
	else:
		CharacterChanges.add_equipment(charid, item.item_id, "party")
	SetSkill(item)
	equipment_changed.emit()
