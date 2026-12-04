extends MarginContainer

func _ready() -> void:
	load_party()
	%ReturnButton.grab_focus()

func load_party():
	for n in %MenuContainer.get_children():
		n.queue_free()

	var menu = load("res://Scenes/PauseMenu/PartyMenu.tscn")
	if not PlayerData.party.is_empty():
		var inst_menu = menu.instantiate()
		inst_menu.get_node("%SkillsandEquip").visible = false
		%MenuContainer.add_child(inst_menu)

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")


func _on_rest_button_pressed() -> void:
	if await Globals.system_message_choice("Rest and recover the party?\nCost: " + str(PlayerData.current_inn_cost) +" "+ ItemDict.items_by_id.get(&"c0000").item_name, "Rest", "Cancel") == "left":
		if not PlayerData.inventory.has(&"c0000"):
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		elif not PlayerData.inventory[&"c0000"] >= PlayerData.current_inn_cost:
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		else:
			for char in PlayerData.party:
				PlayerData.party[char]["stats"][Entity.stat.HP] = PlayerData.party[char]["stats"][Entity.stat.MAXHP]
				PlayerData.party[char]["stats"][Entity.stat.MP] = PlayerData.party[char]["stats"][Entity.stat.MAXMP]
			CharacterChanges.RemovefromInventory(&"c0000", PlayerData.current_inn_cost)
			Globals.system_message("The party has been rested, and has recovered their strength to continue.")
			load_party() #change this to a nice animation for health refill at some point.
