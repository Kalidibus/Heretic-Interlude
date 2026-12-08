extends MarginContainer

func _ready() -> void:
	await load_party()
	%ReturnButton.grab_focus()

func InnCost():
	var costmod = 0
	for n in PlayerData.party:
		costmod += PlayerData.party[n]["level"]
		print(costmod)
	return  int(Globals.BASE_INN_COST * costmod)

func load_party():
	for n in %MenuContainer.get_children():
		n.queue_free()

	var menu = load("res://Scenes/PauseMenu/PartyMenu.tscn")

	var inst_menu = await menu.instantiate()
	inst_menu.get_node("%SkillsandEquip").visible = false
	%MenuContainer.add_child(inst_menu)

	await Signal(inst_menu, &"added")
	await inst_menu.hide_buttons()

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Start.tscn")


func _on_rest_button_pressed() -> void:
	var cost = InnCost()
	
	if await Globals.system_message_choice("Rest and recover the party?\nCost: " + str(cost) +" "+ ItemDict.items_by_id.get(&"c0000").item_name, "Rest", "Cancel") == "left":
		if not PlayerData.inventory.has(&"c0000"):
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		elif not PlayerData.inventory[&"c0000"] >= cost:
			Globals.system_message("Not enough " + ItemDict.items_by_id.get(&"c0000").item_name)
		else:
			for char in PlayerData.party:
				PlayerData.party[char]["stats"][Entity.stat.HP] = PlayerData.party[char]["stats"][Entity.stat.MAXHP]
				PlayerData.party[char]["stats"][Entity.stat.MP] = PlayerData.party[char]["stats"][Entity.stat.MAXMP]
			CharacterChanges.RemovefromInventory(&"c0000", cost)
			Globals.system_message("The party has been rested, and has recovered their strength to continue.")
			load_party() #change this to a nice animation for health refill at some point.
