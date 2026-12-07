extends MarginContainer

func _ready():
	%Dungeon.grab_focus()

func _on_StartButton_pressed():
	if not PlayerData.party:
		Globals.system_message("Party has not yet been created")
		return
	else: 
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://Scenes/Battle Scenes/Combat.tscn")

func _on_OptionsButton_pressed():
	if not PlayerData.party:
		Globals.system_message("Party has not yet been created")
		return
	else: 
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_file("res://Scenes/Dungeon/World.tscn")

func _on_QuitButton_pressed():
	var choice = await Globals.system_message_choice("Do you wish to save your game before quitting?", "Yes", "No")
	if choice == "left":
		await SaveandLoad.save_file()
		await SaveandLoad.autosave()
		get_tree().quit()
	if choice == "right":
		await SaveandLoad.autosave()
		get_tree().quit()
		


func _on_save_button_pressed():
	SaveandLoad.save_file()

func _on_load_button_pressed():
	SaveandLoad.load_file()

func _on_hire_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Guild/CharacterCreate.tscn")

func _on_pause_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Other/PauseMenu/PauseMenu.tscn")

func _on_debug_pressed() -> void:
	for n in PlayerData.party:
		CharacterChanges.GainXP(n, 2000)


func _on_button_pressed() -> void:
	CharacterChanges.AddtoInventory(&"c0001", 50)
	CharacterChanges.AddtoInventory(&"c0002", 50)
	CharacterChanges.AddtoInventory(&"c0003", 50)
	CharacterChanges.AddtoInventory(&"c0004", 50)
	CharacterChanges.AddtoInventory(&"c0005", 50)
	CharacterChanges.AddtoInventory(&"i0001", 3)
	CharacterChanges.AddtoInventory(&"bp0001-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001a-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001b-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001c-dancer", 1)
	CharacterChanges.AddtoInventory(&"bp0001d-dancer", 1)
	print(PlayerData.inventory)

func _on_refractory_pressed() -> void:
	if PlayerData.party.is_empty():
		Globals.system_message("Create a Party first.")
	else:
		get_tree().change_scene_to_file("res://Scenes/ItemShop/ItemShopMenu.tscn")


func _on_button_2_pressed() -> void:
	CharacterChanges.AddtoInventory(&"c0000", 15)


func _on_inn_pressed() -> void:
	if PlayerData.party.is_empty():
		Globals.system_message("Create a Party first.")
	else:
		get_tree().change_scene_to_file("res://Scenes/InnShop/InnShopMenu.tscn")


func _on_button_3_pressed() -> void:
	var popup = load("res://Scenes/Global System/EndOfCombat.tscn")

	var message = popup.instantiate()
	message.load_party()
	add_child(message)
	message.focusOK()
	await Signal(message, "confirmation")
	remove_child(message)
