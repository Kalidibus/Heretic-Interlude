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
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	get_tree().change_scene_to_file("res://Scenes/Global System/EndOfCombat.tscn")


func _on_button_4_pressed() -> void:
	var newcharid
	var user_entered_name = "Fortress"
	var user_selected_job = "0"
		
	
	#look at current roster. Look at the last Character ID created and add +1 for the new character. Checks for empty roster. 
	if PlayerData.roster.size() == 0:
		newcharid = 0
	else:
		newcharid = int(PlayerData.roster.keys()[-1]) + 1
	
	#main function to add the new character using the Character ID generated above.
	PlayerData.roster[str(newcharid)] = {
		"name" = str(user_entered_name),
		"char_id" = str(newcharid),
		"job_id" = str(user_selected_job),
		"job_name" = JobDict.JobName(user_selected_job),
		"level" = 1,
		"row" = Entity.row_line.FRONT,
		"xp" = 0,
		"totalxp" = 0,
		"xpneeded" = Globals.STARTING_XP_NEEDED,
		"gear_statmods" = {},
		"stats" = JobDict.Starting_Stats(user_selected_job),
		"known_skills" = [],
		"skill_levels" = {},
		"equipment" = {
		},
		"status" = {},
		"combatlabel" = null,
		"combatnode" = null
	}
	#give starting equipment
	CharacterChanges.add_equipment(newcharid, &"h0001", "roster")
	CharacterChanges.add_equipment(newcharid, &"b0001", "roster")
	CharacterChanges.add_equipment(newcharid, &"w0001", "roster")
	CharacterChanges.AddtoInventory(&"c0005", 1)
	var char_string = str(newcharid)
	#PlayerData.party[char_string["char_id"]] = PlayerData.roster[char_string["char_id"]]
	#PlayerData.party_order.append(char_string["char_id"])
	#
	#CharacterChanges.LearnSkill(PlayerData.party[char_string], &"s0002", 1)
